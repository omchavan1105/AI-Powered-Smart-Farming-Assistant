# Crop Disease AI Model Evaluation Report — KrishiSetu (`v2.0.0-mobilenetv2`)
**AI-Powered Smart Farming Assistant**

**Author:** Om (AI / ML Engineer — Member 3)  
**Model Version:** `2.0.0-mobilenetv2` (`ai-service/models/disease_model.h5`, 9.63 MB)  
**Previous Backup:** `ai-service/models/disease_model_v1_backup.h5` (23.63 MB local backup, gitignored)  
**Evaluation Date:** 2026-12-17  
**Status:** Verified on Cleaned, Deduplicated 70/15/15 Splits (Independent Held-Out Test Set: 1,668 Images)

---

## 1. Dataset Cleaning & Stratified Split (`ai-service/datasets/clean_split_manifest.json`)

* **Source Dataset:** PlantVillage Benchmark Dataset (`https://github.com/spMohanty/PlantVillage-Dataset`, CC0)
* **Raw Images Audited:** 11,133 images across 9 canonical classes
* **Data Cleaning Results:**
  * **Corrupt / unreadable images skipped:** `0`
  * **Cross-class label conflicts:** `0`
  * **Exact SHA-256 duplicates excluded:** `14` (preventing train/val/test data leakage)
  * **Unique verified images retained:** **11,119**
* **Reproducible Stratified Split (`seed=42`):**
  * **Training:** 7,783 images (70%)
  * **Validation (EarlyStopping & Checkpoint selection only):** 1,668 images (15%)
  * **Independent Held-Out Test (never seen during training/tuning):** **1,668 images (15%)**

### Verified Unique Class Counts (11,119 Images)
| Index | Class Name | Host Crop | Disease Type | Clean Images | Class Weight (Capped at 4.0) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **0** | Tomato___Early_Blight | Tomato | Fungal (*Alternaria solani*) | 1,000 | 1.24 |
| **1** | Tomato___Late_Blight | Tomato | Oomycete (*Phytophthora infestans*) | 1,901 | 0.65 |
| **2** | Tomato___Bacterial_Spot | Tomato | Bacterial (*Xanthomonas campestris*) | 2,127 | 0.58 |
| **3** | Tomato___Healthy | Tomato | None | 1,585 | 0.78 |
| **4** | Potato___Early_Blight | Potato | Fungal (*Alternaria solani*) | 1,000 | 1.24 |
| **5** | Potato___Late_Blight | Potato | Oomycete (*Phytophthora infestans*) | 1,000 | 1.24 |
| **6** | Potato___Healthy | Potato | None | 152 | 4.00 |
| **7** | Corn___Common_Rust | Corn (Maize) | Fungal (*Puccinia sorghi*) | 1,192 | 1.04 |
| **8** | Corn___Healthy | Corn (Maize) | None | 1,162 | 1.06 |

---

## 2. Improvements Over `v1` Checkpoint

1. **Fixed Train–Serve Preprocessing Skew:** `v1` trained on `[0, 1]` pixels while `image_processor.py` served ImageNet mean/std inputs. `v2` uses consistent `mobilenet_v2.preprocess_input` (`[-1.0, 1.0]`) in both training ([`train.py`](train.py)) and FastAPI inference ([`architecture.py`](models/architecture.py)).
2. **Balanced Class Weights & Label Smoothing (`0.05`):** Addresses the 14:1 class imbalance (`Potato___Healthy` 152 vs. `Tomato___Bacterial_Spot` 2,127) and avoids extreme 100% overconfidence spikes.
3. **BatchNorm-Safe Controlled Fine-Tuning:** 6 head-warmup epochs (`lr=1e-3`) followed by controlled fine-tuning of the top 35 MobileNetV2 layers (`lr=5e-5`, `ReduceLROnPlateau`, BatchNorm layers kept frozen). Best checkpoint saved at Phase 2 Epoch 2 (`val_accuracy=94.90%`).
4. **Unknown / Non-Leaf Image Guards:** [`assess_image_quality`](preprocessing/image_processor.py) and margin thresholding (`CONFIDENCE_THRESHOLD = 0.60`, `MARGIN_THRESHOLD = 0.15` in [`disease_classifier.py`](prediction/disease_classifier.py)) reject pitch-dark, blown-out, flat/untextured, and ambiguous inputs as `"Uncertain / Inconclusive"`.

---

## 3. Baseline (`v1`) vs. Improved (`v2`) Evaluation Comparison

| Metric | `v1` (2,224 2-way Val) | `v2` (1,668 Unseen Held-Out Test) | Delta |
| :--- | :--- | :--- | :--- |
| **Accuracy** | 94.02% | **94.90%** | **+0.88%** |
| **Weighted Precision** | 94.89% | **95.09%** | **+0.20%** |
| **Weighted Recall** | 94.02% | **94.90%** | **+0.88%** |
| **Weighted F1-Score** | 93.60% | **94.77%** | **+1.17%** |
| **Macro Avg F1-Score** | 90.92% | **92.54%** | **+1.62%** |
| **`Tomato___Early_Blight` Recall** | 52.50% | **75.33%** | **+22.83%** |
| **`Potato___Healthy` Precision** | 56.86% | **100.00%** | **+43.14%** |
| **Model Size (`.h5`)** | 23.63 MB | **9.63 MB** | **-59.2%** |

### Held-Out Test Classification Report (`v2.0.0-mobilenetv2`, 1,668 Images)
```text
                         precision    recall  f1-score   support

  Tomato___Early_Blight     0.9496    0.7533    0.8401       150
   Tomato___Late_Blight     0.8799    0.9509    0.9140       285
Tomato___Bacterial_Spot     0.9228    0.9749    0.9482       319
       Tomato___Healthy     0.9915    0.9790    0.9852       238
  Potato___Early_Blight     1.0000    0.9733    0.9865       150
   Potato___Late_Blight     0.9172    0.9600    0.9381       150
       Potato___Healthy     1.0000    0.5652    0.7222        23
     Corn___Common_Rust     1.0000    0.9944    0.9972       179
         Corn___Healthy     0.9943    1.0000    0.9971       174

               accuracy                         0.9490      1668
              macro avg     0.9617    0.9057    0.9254      1668
           weighted avg     0.9509    0.9490    0.9477      1668
```

### Confusion Matrix (9 x 9, Held-Out Test Set)
```text
[[113,  20,  16,   0,   0,   1,   0,   0,   0],
 [  3, 271,   8,   2,   0,   1,   0,   0,   0],
 [  3,   5, 311,   0,   0,   0,   0,   0,   0],
 [  0,   4,   0, 233,   0,   1,   0,   0,   0],
 [  0,   1,   1,   0, 146,   2,   0,   0,   0],
 [  0,   6,   0,   0,   0, 144,   0,   0,   0],
 [  0,   1,   1,   0,   0,   8,  13,   0,   0],
 [  0,   0,   0,   0,   0,   0,   0, 178,   1],
 [  0,   0,   0,   0,   0,   0,   0,   0, 174]]
```

---

## 4. Known Limitations
* `Potato___Healthy` has only 23 test images (`152` total) and shows `56.52%` recall (8 samples misclassified as `Potato___Late_Blight`).
* `Tomato___Early_Blight` recall improved from `52.50%` to `75.33%`, though visual overlap with `Tomato___Late_Blight` remains the main confusion pair — which is why **AI Crop Detective** cross-checks farmer symptoms (`leaf underside mold`, `concentric target rings`, `spread speed`) and weather before advising action.
* Scope covers 9 PlantVillage classes (`Tomato`, `Potato`, `Corn`); unknown crops or noisy backgrounds trigger `Uncertain / Inconclusive` safety guidance.
