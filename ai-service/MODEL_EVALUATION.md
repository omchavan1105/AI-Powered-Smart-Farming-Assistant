# Crop Disease AI Model Evaluation Report — KrishiSetu (`v2.1.0-mobilenetv2`)
**AI-Powered Smart Farming Assistant**

**Author:** Om (AI / ML Engineer — Member 3)  
**Model Version:** `2.1.0-mobilenetv2` (`ai-service/models/disease_model.h5`, 9.63 MB)  
**Preserved Checkpoints (Local Backups, gitignored):**
- `ai-service/models/disease_model_v1_backup.h5` (23.63 MB)
- `ai-service/models/disease_model_v2_backup.h5` (9.63 MB)  
**Evaluation Date:** 2026-12-22  
**Status:** Verified on Cleaned, Deduplicated 70/15/15 Splits (Independent Held-Out Test Set: 1,668 Images)

---

## 1. Dataset Cleaning & Stratified Split (`ai-service/datasets/clean_split_manifest.json`)

* **Source Dataset:** PlantVillage Benchmark Dataset (`https://github.com/spMohanty/PlantVillage-Dataset`, CC0)
* **Raw Images Audited:** 11,133 images across 9 canonical classes
* **Data Cleaning Results:** `0` corrupt files, `0` cross-class label conflicts, `14` exact SHA-256 duplicates excluded → **11,119 unique images**.
* **Reproducible Stratified Split (`seed=42`):**
  * **Training:** 7,783 unique images (70%) → targeted train-only oversampling (`8,428` training passes for weak classes `Potato___Healthy` & `Tomato___Early_Blight`, **zero** leakage into val/test)
  * **Validation:** 1,668 images (15%)
  * **Independent Held-Out Test (never seen during training/tuning):** **1,668 images (15%)**

---

## 2. Progressive Model Comparison (`v1` → `v2.0.0` → `v2.1.0`)

| Metric | `v1` (2-way Val) | `v2.0.0` (1,668 Test) | `v2.1.0` (1,668 Test) | Total Gain (`v1`→`v2.1.0`) |
|---|---|---|---|---|
| **Accuracy** | 94.02% | 94.90% | **97.48%** | **+3.46%** |
| **Weighted Precision** | 94.89% | 95.09% | **97.54%** | **+2.65%** |
| **Weighted Recall** | 94.02% | 94.90% | **97.48%** | **+3.46%** |
| **Weighted F1-Score** | 93.60% | 94.77% | **97.47%** | **+3.87%** |
| **Macro Avg F1-Score** | 90.92% | 92.54% | **96.86%** | **+5.94%** |
| **`Tomato___Early_Blight` Recall** | 52.50% | 75.33% | **86.67%** | **+34.17%** |
| **`Potato___Healthy` Recall** | 96.67% (`prec 56.86%`) | 56.52% (`prec 100%`) | **100.00%** (`prec 85.19%`) | **Balanced 92.00% F1** |
| **Artifact Size (`.h5`)** | 23.63 MB | 9.63 MB | **9.63 MB** | **-59.2%** |

### Held-Out Test Classification Report (`v2.1.0-mobilenetv2`, 1,668 Images)
```text
                         precision    recall  f1-score   support

  Tomato___Early_Blight     0.9630    0.8667    0.9123       150
   Tomato___Late_Blight     0.9262    0.9684    0.9468       285
Tomato___Bacterial_Spot     0.9783    0.9906    0.9844       319
       Tomato___Healthy     0.9958    1.0000    0.9979       238
  Potato___Early_Blight     1.0000    1.0000    1.0000       150
   Potato___Late_Blight     0.9790    0.9333    0.9556       150
       Potato___Healthy     0.8519    1.0000    0.9200        23
     Corn___Common_Rust     1.0000    1.0000    1.0000       179
         Corn___Healthy     1.0000    1.0000    1.0000       174

               accuracy                         0.9748      1668
              macro avg     0.9660    0.9732    0.9686      1668
           weighted avg     0.9754    0.9748    0.9747      1668
```

### Confusion Matrix (9 x 9, Held-Out Test Set)
```text
[[130,  14,   4,   1,   0,   1,   0,   0,   0],
 [  4, 276,   3,   0,   0,   2,   0,   0,   0],
 [  1,   2, 316,   0,   0,   0,   0,   0,   0],
 [  0,   0,   0, 238,   0,   0,   0,   0,   0],
 [  0,   0,   0,   0, 150,   0,   0,   0,   0],
 [  0,   6,   0,   0,   0, 140,   4,   0,   0],
 [  0,   0,   0,   0,   0,   0,  23,   0,   0],
 [  0,   0,   0,   0,   0,   0,   0, 179,   0],
 [  0,   0,   0,   0,   0,   0,   0,   0, 174]]
```

---

## 3. Calibration, Unknown-Image & Operational Safety
* **Unknown / Blank / Dark Rejection:** [`assess_image_quality`](preprocessing/image_processor.py) rejects pitch-dark (`mean < 18`), overexposed (`mean > 245`), or untextured (`std < 3`) images as `"Uncertain / Inconclusive"`.
* **Confidence & Margin Gates:** Requires softmax top-1 `>= 0.60` (`CONFIDENCE_THRESHOLD`) AND top-1 minus top-2 margin `>= 0.15` (`MARGIN_THRESHOLD`) before emitting a disease diagnosis or advisory.
* **Known Limitations:** `Potato___Healthy` test support is small (`23` images); `Tomato___Early_Blight` vs. `Tomato___Late_Blight` shares subtle dark lesion visual features (`14/150` confused), which is cross-checked by the interactive **AI Crop Detective** symptom + weather module.
