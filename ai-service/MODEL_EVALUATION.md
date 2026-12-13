# Crop Disease AI Model Evaluation Report — KrishiSetu
**AI-Powered Smart Farming Assistant**

**Author:** Om (AI / ML Engineer — Member 3)  
**Project:** KrishiSetu — AI-Powered Smart Farming Assistant  
**Evaluation Verified Date:** 2026-12-13  
**Model Artifact:** `ai-service/models/disease_model.h5` (23.63 MB, MobileNetV2 Transfer Learning)  
**Status:** Verified directly against the current `disease_model.h5` artifact and local PlantVillage dataset

---

## 1. Dataset Documentation

* **Dataset Name:** PlantVillage Crop Disease Benchmark Dataset
* **Source:** Hughes, D., & Salathé, M. (2015). *An open access repository of images on plant health to enable the development of mobile disease diagnostics.* arXiv:1511.08060.
* **Total Real Images Verified on Disk:** **11,133 authentic leaf photographs** (`ai-service/datasets/plantvillage/`)
* **Train / Validation Split (`validation_split=0.2, seed=42`):** **8,909** Training / **2,224** Held-out Validation Samples

### Verified Dataset Counts by Class (9 Classes)
| Index | Class Name | Host Crop | Disease Type | Verified Images |
| :--- | :--- | :--- | :--- | :--- |
| **0** | Tomato___Early_Blight | Tomato | Fungal (*Alternaria solani*) | 1,000 |
| **1** | Tomato___Late_Blight | Tomato | Oomycete (*Phytophthora infestans*) | 1,909 |
| **2** | Tomato___Bacterial_Spot | Tomato | Bacterial (*Xanthomonas campestris*) | 2,127 |
| **3** | Tomato___Healthy | Tomato | None | 1,591 |
| **4** | Potato___Early_Blight | Potato | Fungal (*Alternaria solani*) | 1,000 |
| **5** | Potato___Late_Blight | Potato | Oomycete (*Phytophthora infestans*) | 1,000 |
| **6** | Potato___Healthy | Potato | None | 152 |
| **7** | Corn___Common_Rust | Corn (Maize) | Fungal (*Puccinia sorghi*) | 1,192 |
| **8** | Corn___Healthy | Corn (Maize) | None | 1,162 |

---

## 2. Model Architecture & Training Methodology

* **Base Backbone:** MobileNetV2 (`include_top=False`, ImageNet weights, input `224x224x3`).
* **Classification Head:** `GlobalAveragePooling2D -> Dropout(0.3) -> Dense(128, relu) -> Dropout(0.2) -> Dense(9, softmax)`.
* **Two-Phase Training (`ai-service/train.py`):**
  1. **Phase 1 (Feature Extraction):** Frozen base layers, Adam (`lr=1e-3`), 5 epochs.
  2. **Phase 2 (Fine-Tuning):** Top 30 MobileNetV2 layers unfrozen, Adam (`lr=1e-4`), 5 epochs.
* **Production Fallback:** `ai-service/models/saved_model.joblib` (28-feature Calibrated ExtraTrees pipeline) is only used if TensorFlow cannot be imported.

---

## 3. Reconciled Evaluation Metrics (Current `disease_model.h5` on 2,224 Held-Out Images)

Re-evaluating the committed `ai-service/models/disease_model.h5` directly on all **2,224** held-out validation images (`ImageDataGenerator(..., validation_split=0.2, seed=42)`) reconciles the earlier `MODEL_EVALUATION.md` (`95.14%`) and `training_results.json` (`1080` total images / `94.02%`) discrepancy:

| Metric | Verified Measured Value | Status |
| :--- | :--- | :--- |
| **Validation Accuracy** | **94.02%** (2,091 / 2,224) | Verified |
| **Validation Loss** | **0.2500** | Verified |
| **Weighted Precision** | **94.89%** | Verified |
| **Weighted Recall** | **94.02%** | Verified |
| **Weighted F1-Score** | **93.60%** | Verified |
| **Macro Avg Precision / Recall / F1** | **92.29% / 92.51% / 90.92%** | Verified |

### Per-Class Classification Report (2,224 Validation Images)
```text
                         precision    recall  f1-score   support

  Tomato___Early_Blight     0.9906    0.5250    0.6863       200
   Tomato___Late_Blight     0.9236    0.9843    0.9530       381
Tomato___Bacterial_Spot     0.8615    0.9953    0.9236       425
       Tomato___Healthy     0.9725    1.0000    0.9860       318
  Potato___Early_Blight     0.9949    0.9800    0.9874       200
   Potato___Late_Blight     0.9943    0.8750    0.9309       200
       Potato___Healthy     0.5686    0.9667    0.7160        30
     Corn___Common_Rust     1.0000    1.0000    1.0000       238
         Corn___Healthy     1.0000    1.0000    1.0000       232

               accuracy                         0.9402      2224
              macro avg     0.9229    0.9251    0.9092      2224
           weighted avg     0.9489    0.9402    0.9360      2224
```

### Verified 9 x 9 Confusion Matrix
```text
[[105,  25,  62,   7,   1,   0,   0,   0,   0],
 [  1, 375,   3,   2,   0,   0,   0,   0,   0],
 [  0,   2, 423,   0,   0,   0,   0,   0,   0],
 [  0,   0,   0, 318,   0,   0,   0,   0,   0],
 [  0,   1,   1,   0, 196,   1,   1,   0,   0],
 [  0,   2,   2,   0,   0, 175,  21,   0,   0],
 [  0,   1,   0,   0,   0,   0,  29,   0,   0],
 [  0,   0,   0,   0,   0,   0,   0, 238,   0],
 [  0,   0,   0,   0,   0,   0,   0,   0, 232]]
```

---

## 4. Known Model Limitations & Confidence Threshold

* **Confidence Threshold:** Predictions below **60.0%** (`CONFIDENCE_THRESHOLD = 0.60` in `ai-service/prediction/disease_classifier.py`) return `"Uncertain / Inconclusive"` (`is_uncertain: true`) instead of issuing a chemical treatment recommendation.
* **Observed Class Weakness:** On the current checkpoint, `Tomato___Early_Blight` has `0.5250` recall (some samples confused with `Tomato___Bacterial_Spot` and `Tomato___Late_Blight`), and `Potato___Healthy` has small validation support (`30` images, `0.5686` precision).
* **Domain Scope:** Trained on 9 PlantVillage classes (`Tomato`, `Potato`, `Corn`); crops outside these classes or field photos with heavy background clutter may trigger inconclusive results.
