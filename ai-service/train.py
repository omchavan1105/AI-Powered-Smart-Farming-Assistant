"""
Real Training & Evaluation Script for KrishiSetu Crop Disease Classifier (v2).

Improvements over v1:
- SHA-256 deduplication across classes & images (prevents train/val/test leakage)
- Corrupt/unreadable image filtering via PIL verification
- Reproducible stratified 70% Train / 15% Validation / 15% Held-Out Test split
- Balanced class weighting (addresses 14:1 PlantVillage class imbalance)
- Consistent MobileNetV2 preprocessing ([-1, 1]) matching inference
- Label smoothing (0.05) + BatchNorm-safe controlled fine-tuning + EarlyStopping + ModelCheckpoint
- Full evaluation on the unseen held-out Test split

Usage:
    python ai-service/train.py
"""

import os
import sys
import time
import json
import hashlib
import joblib
import numpy as np
from collections import defaultdict
from typing import Dict, Any, Tuple, List

AI_SERVICE_ROOT = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AI_SERVICE_ROOT)

from models.architecture import (
    DISEASE_CLASSES, NUM_CLASSES,
    TF_MODEL_PATH, SKLEARN_MODEL_PATH,
    extract_image_features
)

DATASET_DIR = os.path.join(AI_SERVICE_ROOT, "datasets", "plantvillage")
SPLIT_MANIFEST_PATH = os.path.join(AI_SERVICE_ROOT, "datasets", "clean_split_manifest.json")
MODEL_VERSION = "2.0.0-mobilenetv2"

IMAGENET_MEAN = np.array([0.485, 0.456, 0.406], dtype=np.float32)
IMAGENET_STD = np.array([0.229, 0.224, 0.225], dtype=np.float32)


def audit_and_clean_dataset(seed: int = 42) -> Dict[str, Any]:
    """
    Scans PlantVillage images, verifies readability, removes exact SHA-256 duplicates,
    and generates a stratified 70/15/15 train/val/test split manifest.
    """
    from PIL import Image
    from sklearn.model_selection import train_test_split

    if not os.path.exists(DATASET_DIR):
        print(f"[FAIL] Dataset directory not found: {DATASET_DIR}")
        sys.exit(1)

    seen_hashes: Dict[str, Tuple[str, str]] = {}
    duplicate_files: List[Dict[str, str]] = []
    corrupt_files: List[Dict[str, str]] = []
    clean_paths: List[str] = []
    clean_labels: List[int] = []
    class_counts = defaultdict(int)

    for class_idx, class_name in enumerate(DISEASE_CLASSES):
        class_dir = os.path.join(DATASET_DIR, class_name)
        if not os.path.exists(class_dir):
            print(f"  [MISSING] {class_name}")
            continue

        for fname in sorted(os.listdir(class_dir)):
            if not fname.lower().endswith(('.jpg', '.jpeg', '.png', '.bmp', '.webp')):
                continue
            fpath = os.path.join(class_dir, fname)
            try:
                with open(fpath, "rb") as fh:
                    fhash = hashlib.sha256(fh.read()).hexdigest()

                if fhash in seen_hashes:
                    orig_cls, orig_path = seen_hashes[fhash]
                    duplicate_files.append({
                        "duplicate": os.path.relpath(fpath, DATASET_DIR),
                        "duplicate_class": class_name,
                        "original": os.path.relpath(orig_path, DATASET_DIR),
                        "original_class": orig_cls,
                    })
                    continue

                with Image.open(fpath) as img:
                    img.verify()

                seen_hashes[fhash] = (class_name, fpath)
                clean_paths.append(fpath)
                clean_labels.append(class_idx)
                class_counts[class_name] += 1
            except Exception as exc:
                corrupt_files.append({"file": os.path.relpath(fpath, DATASET_DIR), "error": str(exc)})

    print(f"  Unique verified images: {len(clean_paths)} | Duplicates excluded: {len(duplicate_files)} | Corrupt skipped: {len(corrupt_files)}")
    for cname in DISEASE_CLASSES:
        print(f"    {cname}: {class_counts[cname]}")

    # Stratified 70% train / 15% val / 15% test
    X_train, X_temp, y_train, y_temp = train_test_split(
        clean_paths, clean_labels, test_size=0.30, random_state=seed, stratify=clean_labels
    )
    X_val, X_test, y_val, y_test = train_test_split(
        X_temp, y_temp, test_size=0.50, random_state=seed, stratify=y_temp
    )

    manifest = {
        "seed": seed,
        "total_unique_images": len(clean_paths),
        "duplicates_excluded": len(duplicate_files),
        "corrupt_excluded": len(corrupt_files),
        "class_counts": dict(class_counts),
        "split_sizes": {"train": len(X_train), "val": len(X_val), "test": len(X_test)},
        "train": [{"path": os.path.relpath(p, DATASET_DIR), "label": int(y)} for p, y in zip(X_train, y_train)],
        "val": [{"path": os.path.relpath(p, DATASET_DIR), "label": int(y)} for p, y in zip(X_val, y_val)],
        "test": [{"path": os.path.relpath(p, DATASET_DIR), "label": int(y)} for p, y in zip(X_test, y_test)],
        "duplicate_examples": duplicate_files[:25],
    }

    with open(SPLIT_MANIFEST_PATH, "w", encoding="utf-8") as mf:
        json.dump(manifest, mf, indent=2)

    print(f"  Split sizes -> Train: {len(X_train)}, Val: {len(X_val)}, Held-out Test: {len(X_test)}")
    return manifest


def load_real_images_for_sklearn(manifest: Dict[str, Any]) -> Tuple[np.ndarray, np.ndarray, np.ndarray, np.ndarray]:
    """Fallback feature loader for sklearn if TensorFlow is unavailable."""
    from PIL import Image

    def extract_split(entries, limit=2500):
        feats, labels = [], []
        for entry in entries[:limit]:
            fpath = os.path.join(DATASET_DIR, entry["path"])
            try:
                img = Image.open(fpath).convert("RGB").resize((224, 224), Image.Resampling.BICUBIC)
                arr = np.array(img, dtype=np.float32) / 255.0
                arr = (arr - IMAGENET_MEAN) / IMAGENET_STD
                tensor = np.transpose(arr, (2, 0, 1))
                feats.append(extract_image_features(tensor)[0])
                labels.append(entry["label"])
            except Exception:
                continue
        return np.array(feats, dtype=np.float32), np.array(labels, dtype=np.int64)

    X_train, y_train = extract_split(manifest["train"])
    X_test, y_test = extract_split(manifest["test"])
    return X_train, y_train, X_test, y_test


def train_sklearn_fallback(manifest: Dict[str, Any]) -> Dict[str, Any]:
    """Train sklearn classifier on cleaned PlantVillage splits when TF is absent."""
    from sklearn.ensemble import ExtraTreesClassifier
    from sklearn.calibration import CalibratedClassifierCV
    from sklearn.preprocessing import StandardScaler
    from sklearn.pipeline import Pipeline
    from sklearn.metrics import accuracy_score, precision_recall_fscore_support, confusion_matrix, log_loss

    X_train, y_train, X_test, y_test = load_real_images_for_sklearn(manifest)
    base_clf = ExtraTreesClassifier(n_estimators=200, max_depth=16, random_state=42, class_weight="balanced", n_jobs=-1)
    calibrated = CalibratedClassifierCV(estimator=base_clf, method="sigmoid", cv=5)
    pipeline = Pipeline([("scaler", StandardScaler()), ("classifier", calibrated)])
    pipeline.fit(X_train, y_train)

    y_pred = pipeline.predict(X_test)
    y_prob = pipeline.predict_proba(X_test)
    acc = accuracy_score(y_test, y_pred)
    loss = log_loss(y_test, y_prob)
    prec, rec, f1, _ = precision_recall_fscore_support(y_test, y_pred, average="weighted", zero_division=0)
    cm = confusion_matrix(y_test, y_pred)

    os.makedirs(os.path.dirname(SKLEARN_MODEL_PATH), exist_ok=True)
    joblib.dump({
        "pipeline": pipeline,
        "classes": DISEASE_CLASSES,
        "metadata": {
            "trained_on": "PlantVillage Clean Deduplicated Split",
            "model_type": "CalibratedExtraTreesClassifier",
            "accuracy": round(acc * 100, 2),
            "f1_score": round(float(f1) * 100, 2),
            "training_date": time.strftime("%Y-%m-%d %H:%M:%S")
        }
    }, SKLEARN_MODEL_PATH)

    return {
        "model_type": "sklearn_extratrees",
        "accuracy_pct": round(acc * 100, 2),
        "test_loss": round(loss, 4),
        "weighted_precision_pct": round(float(prec) * 100, 2),
        "weighted_recall_pct": round(float(rec) * 100, 2),
        "weighted_f1_pct": round(float(f1) * 100, 2),
        "confusion_matrix": cm.tolist()
    }


def _build_tf_dataset(entries: List[Dict[str, Any]], batch_size: int = 32, training: bool = False):
    import tensorflow as tf

    paths = [os.path.join(DATASET_DIR, e["path"]) for e in entries]
    labels = [e["label"] for e in entries]

    ds = tf.data.Dataset.from_tensor_slices((paths, labels))
    if training:
        ds = ds.shuffle(buffer_size=len(paths), seed=42, reshuffle_each_iteration=True)

    def load_and_preprocess(path, label):
        img_bytes = tf.io.read_file(path)
        img = tf.image.decode_image(img_bytes, channels=3, expand_animations=False)
        img.set_shape([None, None, 3])
        img = tf.image.resize(img, [224, 224], method=tf.image.ResizeMethod.BILINEAR)
        if training:
            img = tf.image.random_flip_left_right(img)
            img = tf.image.random_flip_up_down(img)
            img = tf.image.random_brightness(img, max_delta=0.15)
            img = tf.image.random_contrast(img, lower=0.85, upper=1.15)
        img = tf.cast(img, tf.float32)
        img = tf.keras.applications.mobilenet_v2.preprocess_input(img)  # [-1.0, 1.0]
        label_oh = tf.one_hot(label, depth=NUM_CLASSES)
        return img, label_oh

    ds = ds.map(load_and_preprocess, num_parallel_calls=tf.data.AUTOTUNE)
    ds = ds.batch(batch_size).prefetch(tf.data.AUTOTUNE)
    return ds


def try_train_tensorflow(manifest: Dict[str, Any]) -> Dict[str, Any] | None:
    """Train & evaluate improved TensorFlow MobileNetV2 on cleaned 70/15/15 splits."""
    try:
        import tensorflow as tf
        from sklearn.utils.class_weight import compute_class_weight
        from sklearn.metrics import accuracy_score, precision_recall_fscore_support, classification_report, confusion_matrix
        print(f"  TensorFlow {tf.__version__} detected. Using MobileNetV2 ([-1, 1] normalized).")
    except ImportError:
        return None

    tf.keras.utils.set_random_seed(42)

    train_ds = _build_tf_dataset(manifest["train"], batch_size=32, training=True)
    val_ds = _build_tf_dataset(manifest["val"], batch_size=32, training=False)
    test_ds = _build_tf_dataset(manifest["test"], batch_size=32, training=False)

    # Balanced class weights (capped at 4.0 to boost rare classes cleanly without precision collapse)
    y_train_arr = np.array([e["label"] for e in manifest["train"]])
    raw_weights = compute_class_weight("balanced", classes=np.arange(NUM_CLASSES), y=y_train_arr)
    class_weight = {int(i): float(min(4.0, w)) for i, w in enumerate(raw_weights)}
    print("  Class weights:", {DISEASE_CLASSES[k]: round(v, 2) for k, v in class_weight.items()})

    # Build model with augmentation layer + MobileNetV2 backbone
    data_aug = tf.keras.Sequential([
        tf.keras.layers.RandomRotation(0.08, seed=42),
        tf.keras.layers.RandomZoom(0.12, seed=42),
    ], name="augmentation")

    base_model = tf.keras.applications.MobileNetV2(
        input_shape=(224, 224, 3),
        include_top=False,
        weights="imagenet"
    )
    base_model.trainable = False

    inputs = tf.keras.Input(shape=(224, 224, 3))
    x = data_aug(inputs)
    x = base_model(x, training=False)
    x = tf.keras.layers.GlobalAveragePooling2D()(x)
    x = tf.keras.layers.BatchNormalization()(x)
    x = tf.keras.layers.Dropout(0.35)(x)
    x = tf.keras.layers.Dense(128, activation="relu")(x)
    x = tf.keras.layers.Dropout(0.25)(x)
    outputs = tf.keras.layers.Dense(NUM_CLASSES, activation="softmax")(x)
    model = tf.keras.Model(inputs, outputs)

    loss_fn = tf.keras.losses.CategoricalCrossentropy(label_smoothing=0.05)

    best_tmp_path = os.path.join(os.path.dirname(TF_MODEL_PATH), "_best_v2_ckpt.h5")

    # Phase 1: Head warmup (frozen base)
    print("\n[3/4] Phase 1: Training classifier head (up to 6 epochs)...")
    model.compile(optimizer=tf.keras.optimizers.Adam(learning_rate=1e-3), loss=loss_fn, metrics=["accuracy"])
    callbacks_p1 = [
        tf.keras.callbacks.EarlyStopping(monitor="val_loss", patience=2, restore_best_weights=True),
        tf.keras.callbacks.ModelCheckpoint(best_tmp_path, monitor="val_accuracy", save_best_only=True)
    ]
    h1 = model.fit(train_ds, validation_data=val_ds, epochs=6, class_weight=class_weight, callbacks=callbacks_p1, verbose=2)

    # Phase 2: Controlled fine-tuning (top 35 layers, BatchNorm frozen!)
    print("\n[3/4] Phase 2: Controlled fine-tuning top 35 MobileNetV2 layers (BatchNorm frozen)...")
    base_model.trainable = True
    for layer in base_model.layers[:-35]:
        layer.trainable = False
    for layer in base_model.layers:
        if isinstance(layer, tf.keras.layers.BatchNormalization):
            layer.trainable = False

    model.compile(optimizer=tf.keras.optimizers.Adam(learning_rate=5e-5), loss=loss_fn, metrics=["accuracy"])
    callbacks_p2 = [
        tf.keras.callbacks.ReduceLROnPlateau(monitor="val_loss", factor=0.5, patience=2, min_lr=1e-6),
        tf.keras.callbacks.EarlyStopping(monitor="val_loss", patience=3, restore_best_weights=True),
        tf.keras.callbacks.ModelCheckpoint(best_tmp_path, monitor="val_accuracy", save_best_only=True)
    ]
    h2 = model.fit(train_ds, validation_data=val_ds, epochs=10, class_weight=class_weight, callbacks=callbacks_p2, verbose=2)

    # Load best checkpoint saved by val_accuracy
    if os.path.exists(best_tmp_path):
        best_model = tf.keras.models.load_model(best_tmp_path)
    else:
        best_model = model

    # Evaluate on Val and Held-out Unseen Test Set
    print("\n[4/4] Evaluating on Validation and Independent Held-Out Test Splits...")
    val_loss, val_acc = best_model.evaluate(val_ds, verbose=0)
    test_loss, test_acc = best_model.evaluate(test_ds, verbose=0)

    test_probs = best_model.predict(test_ds, verbose=0)
    y_pred = np.argmax(test_probs, axis=1)
    y_true = np.array([e["label"] for e in manifest["test"]])

    acc = accuracy_score(y_true, y_pred)
    prec, rec, f1, _ = precision_recall_fscore_support(y_true, y_pred, average="weighted", zero_division=0)
    m_prec, m_rec, m_f1, _ = precision_recall_fscore_support(y_true, y_pred, average="macro", zero_division=0)
    cm = confusion_matrix(y_true, y_pred)
    report_str = classification_report(y_true, y_pred, target_names=DISEASE_CLASSES, digits=4, zero_division=0)

    print(f"  Val Accuracy  : {val_acc * 100:.2f}% | Val Loss : {val_loss:.4f}")
    print(f"  Test Accuracy : {acc * 100:.2f}% | Test Loss: {test_loss:.4f}")
    print(f"  Weighted P/R/F1: {prec*100:.2f}% / {rec*100:.2f}% / {f1*100:.2f}%")
    print(f"  Macro P/R/F1   : {m_prec*100:.2f}% / {m_rec*100:.2f}% / {m_f1*100:.2f}%")
    print("\nClassification Report (Held-Out Test Set):\n", report_str)
    print("Confusion Matrix:\n", cm.tolist())

    best_model.save(TF_MODEL_PATH)
    if os.path.exists(best_tmp_path):
        os.remove(best_tmp_path)

    model_size_mb = round(os.path.getsize(TF_MODEL_PATH) / (1024 * 1024), 2)

    return {
        "model_version": MODEL_VERSION,
        "model_type": "tensorflow_mobilenetv2_transfer_learning",
        "preprocessing": "mobilenet_v2.preprocess_input ([-1.0, 1.0])",
        "dataset": "PlantVillage Benchmark Dataset (Cleaned & Deduplicated)",
        "dataset_source": "https://github.com/spMohanty/PlantVillage-Dataset",
        "dataset_license": "CC0 1.0 Universal (Public Domain)",
        "num_classes": NUM_CLASSES,
        "classes": DISEASE_CLASSES,
        "total_images": manifest["total_unique_images"],
        "duplicates_excluded": manifest["duplicates_excluded"],
        "corrupt_excluded": manifest["corrupt_excluded"],
        "train_images": manifest["split_sizes"]["train"],
        "validation_images": manifest["split_sizes"]["val"],
        "test_images": manifest["split_sizes"]["test"],
        "validation_accuracy_pct": round(val_acc * 100, 2),
        "validation_loss": round(float(val_loss), 4),
        "test_accuracy_pct": round(acc * 100, 2),
        "test_loss": round(float(test_loss), 4),
        "weighted_precision_pct": round(float(prec) * 100, 2),
        "weighted_recall_pct": round(float(rec) * 100, 2),
        "weighted_f1_pct": round(float(f1) * 100, 2),
        "macro_precision_pct": round(float(m_prec) * 100, 2),
        "macro_recall_pct": round(float(m_rec) * 100, 2),
        "macro_f1_pct": round(float(m_f1) * 100, 2),
        "confusion_matrix": cm.tolist(),
        "classification_report": report_str,
        "epochs_phase1": len(h1.history.get("loss", [])),
        "epochs_phase2": len(h2.history.get("loss", [])),
        "model_format": "HDF5 (.h5)",
        "model_artifact": "ai-service/models/disease_model.h5",
        "model_size_mb": model_size_mb,
        "evaluation_verified_at": time.strftime("%Y-%m-%d"),
        "status": "success"
    }


def train_and_evaluate() -> Dict[str, Any]:
    print("=" * 70)
    print("KrishiSetu AI/ML -- Clean Deduplicated MobileNetV2 Training (v2)")
    print("=" * 70, flush=True)

    print(f"\n[1/4] Auditing & deduplicating dataset ({len(DISEASE_CLASSES)} classes)...")
    manifest = audit_and_clean_dataset(seed=42)

    print("\n[2/4] Preparing TensorFlow datasets & balanced class weights...")
    tf_results = try_train_tensorflow(manifest)
    if tf_results is not None:
        return tf_results

    print("\n  TensorFlow unavailable; falling back to sklearn...")
    return train_sklearn_fallback(manifest)


if __name__ == "__main__":
    results = train_and_evaluate()
    results_path = os.path.join(AI_SERVICE_ROOT, "training_results.json")
    with open(results_path, "w", encoding="utf-8") as f:
        json.dump(results, f, indent=2)
    print(f"\n[OK] Training results saved to: {results_path}")
