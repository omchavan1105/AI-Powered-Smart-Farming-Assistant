# Real Data Audit Report (Verified)

**Audit Date:** 2026-12-13  
**Policy:** Every module explicitly distinguishes Live API data, Stored Database snapshots, Farmer-entered records, Rule-based calculations, AI inference, Sample/Benchmark baselines, and Unavailable states.

---

## 1. Weather Module — LIVE API VERIFIED
- **Files:** `src/services/weatherService.js`, `src/pages/Weather.jsx`, `supabase/functions/weather_api/index.ts`
- **Status:** Verified live against OpenWeatherMap via `weather_api` Edge Function (`OPENWEATHER_API_KEY` configured in Supabase Secrets).
- **Verified Behaviors:** Current weather (`Pune, IN`), 6-day forecast, and invalid-city `400 city not found` classification tested live. Shows `Live Weather (OpenWeather)` badge and city search bar on load, or honest error/retry UI if unreachable.

## 2. Market / Mandi Prices — STORED DATABASE SNAPSHOT + EXPLICIT BOUNDARIES
- **Files:** `src/services/marketService.js`, `src/services/marketAnalytics.js`, `src/pages/MarketPrices.jsx`
- **Status:** Queries Supabase `market_prices` table (currently contains 4 APMC rows recorded on `2026-08-11`).
- **Truthfulness Guard:** Previously displayed `"Live Mandi Rates"` for DB snapshot rows. Now explicitly labeled **`Database Snapshot (Supabase)`** with a clear banner stating that no external live Agmarknet/data.gov.in API feed is connected, displays recorded date, source, and `₹/Quintal` unit, and displays `"Data Currently Unavailable"` on the Market page if DB/API returns no records. Deterministic Sell/Hold calculations use zero randomness.

## 3. Crop Disease Detection — REAL MOBILENETV2 MODEL VERIFIED
- **Files:** `src/services/diseaseService.js`, `src/pages/DiseaseDetection.jsx`, `ai-service/main.py`, `ai-service/prediction/disease_classifier.py`, `ai-service/models/disease_model.h5`
- **Status:** Real TensorFlow MobileNetV2 model (`23.63 MB`) trained on 11,133 PlantVillage images (`94.02%` validation accuracy on 2,224 held-out images; reconciled with `ai-service/MODEL_EVALUATION.md` and `ai-service/training_results.json`).
- **Truthfulness Guard:** Enforces `CONFIDENCE_THRESHOLD = 0.60` (`Uncertain / Inconclusive` below 60%) and returns honest `AI Service Unavailable` (no fake `Early Blight` fallback) when offline or unreachable. `ai-service/models/saved_model.joblib` is only a fallback if TensorFlow is unavailable.

## 4. FarmAI Chatbot — LIVE GEMINI API VERIFIED
- **Files:** `src/services/aiService.js`, `src/pages/FarmAI.jsx`, `supabase/functions/farm_ai_chat/index.ts`
- **Status:** Verified live via authenticated Supabase session calling `farm_ai_chat` with `GEMINI_API_KEY` stored in Supabase Secrets (`gemini-3.5-flash-lite` primary model on `generativelanguage.googleapis.com/v1beta/models/...:generateContent`).
- **Verified Languages & Error Handling:** Verified contextual farmer-profile responses in English and Marathi, empty-message rejection, conversation/message persistence, and sanitized error messages for missing keys, quotas, timeouts, and Demo-mode isolation.

## 5. 7/12 (Satbara) OCR & Land Valuation — IMPLEMENTED & VERIFIED
- **Files:** `src/services/landService.js`, `src/services/landValuationEngine.js`, `src/pages/LandRecords.jsx`, `supabase/functions/satbara_ocr/index.ts`, `supabase/migrations/00003_land_records.sql`
- **Status:** Table `public.land_records` + RLS and Edge Function `satbara_ocr` are deployed and verified on Supabase. Verified that `satbara_ocr` rejects invalid MIME types and returns `is_valid_7_12: false` with `null` fields on non-7/12 images instead of hallucinating.
- **Valuation Guard:** Uses farmer-entered ₹/Acre local Ready Reckoner rates when supplied; otherwise displays an approximate regional benchmark explicitly disclosing that official IGR Ready Reckoner rates are unavailable.

## 6. AES-256-GCM Application Security & Supabase RLS — VERIFIED
- **Files:** `src/services/securityService.js`, `src/pages/Settings.jsx`, `supabase/migrations/00001_initial_schema.sql`, `00002_fix_rls_and_services.sql`, `00003_land_records.sql`
- **Status:**
  - Client-side Web Crypto `AES-256-GCM` (256-bit key, PBKDF2-SHA256 with `100,000` iterations + random `16`-byte salt, `12`-byte CSPRNG IV, `128`-bit GCM auth tag) verified by Node tests for encryption, decryption, wrong-passphrase rejection, and ciphertext tamper rejection.
  - Key Management Scope: Passphrases remain strictly client-side in user memory (never stored on server or `localStorage`); forgetting the passphrase permanently prevents decrypting stored ciphertext.
  - Supabase RLS verified across isolated two-user tests (`Farmer A` vs `Farmer B`) on `farmer_profiles`, `farmer_crops`, and `land_records`.

## 7. Crop Intelligence, Soil, Schemes & Yield Estimation
- **Soil Analysis & Crop Intelligence (`src/services/soilService.js`, `cropService.js`):** Farmer test values persisted in Supabase `soil_records` and `farmer_crops`; ICAR benchmark scoring and curated crop catalogs.
- **Yield & Profit Estimator (`src/services/yieldService.js`):** Explicitly documented as a rule-based ICAR benchmark estimator, not an ML regression model.
- **Government Schemes (`src/services/schemeService.js`):** Curated Indian central/state agricultural schemes with official `.gov.in` portal references.
