# Real Data Audit Report (Verified)

**Audit Date:** 2026-12-17  
**Policy:** Every module explicitly distinguishes Live API data, Stored Database snapshots, Farmer-entered records, Rule-based calculations, AI inference, Sample/Benchmark baselines, and Unavailable states.

---

## 1. Weather Module — LIVE API VERIFIED
- **Files:** `src/services/weatherService.js`, `src/pages/Weather.jsx`, `supabase/functions/weather_api/index.ts`
- **Status:** Verified live against OpenWeatherMap via `weather_api` Edge Function (`OPENWEATHER_API_KEY` configured in Supabase Secrets).
- **Verified Behaviors:** Current weather (`Pune, IN`), 6-day forecast, and invalid-city `400 city not found` classification tested live. Shows `Live Weather (OpenWeather)` badge and city search bar on load, or honest error/retry UI if unreachable.

## 2. Market / Mandi Prices — LIVE AGMARKNET API READY + CACHED DB TRANSPARENCY
- **Files:** `supabase/functions/mandi_prices/index.ts`, `src/services/marketService.js`, `src/services/marketAnalytics.js`, `src/pages/MarketPrices.jsx`
- **Status:** Implemented `mandi_prices` Supabase Edge Function calling official Government of India AGMARKNET (`api.data.gov.in/resource/9ef84268-d588-465a-a308-a864a43d0070`) with Crop, State, District, Market, and Date filters (`DATA_GOV_IN_API_KEY` secret). Falls back cleanly to cached Supabase `market_prices` rows (`2026-08-11`) labeled **`Cached Historical DB (Supabase)`** when `DATA_GOV_IN_API_KEY` is not yet configured/deployed, or **`Data Currently Unavailable`** when unreachable. Never invents market prices.

## 3. Crop Disease Detection — IMPROVED `v2.1.0-mobilenetv2` & AI CROP DETECTIVE
- **Files:** `src/services/diseaseService.js`, `src/services/cropDetectiveEngine.js`, `src/components/CropDetectivePanel.jsx`, `src/pages/DiseaseDetection.jsx`, `ai-service/main.py`, `ai-service/models/architecture.py`, `ai-service/preprocessing/image_processor.py`, `ai-service/prediction/disease_classifier.py`, `ai-service/models/disease_model.h5`
- **Status:** Upgraded to `v2.1.0-mobilenetv2` (`9.63 MB`) trained on 11,119 deduplicated PlantVillage images (70/15/15 split; 14 duplicates removed) with targeted train-only oversampling on weak classes. Independent held-out test accuracy (`1,668` unseen images): **`97.48%`**, weighted F1: **`97.47%`**, macro F1: **`96.86%`**, `Potato___Healthy` recall: **`100.00%`** (up from `56.52%`), `Tomato___Early_Blight` recall: **`86.67%`** (up from `52.50%` in v1 / `75.33%` in v2).
- **Truthfulness & Safety Guards:** Fixed train–serve `[-1, 1]` preprocessing skew, added visual blank/dark/flat image rejection + margin/confidence thresholds (`<60%` confidence or `<15%` margin returns `Uncertain / Inconclusive`), added `model_version`, added cold-start retry + `Waking AI Service...` status, and integrated **AI Crop Detective**.

## 4. FarmAI Assistant — GEMINI API + AGRI KNOWLEDGE RAG VERIFIED
- **Files:** `src/data/agriKnowledgeBase.js`, `src/services/ragService.js`, `src/services/aiService.js`, `src/pages/FarmAI.jsx`, `supabase/functions/farm_ai_chat/index.ts`
- **Status:** Added 21 curated English/Marathi agricultural documents (ICAR, MPKV Rahuri, CPRI, NCIPM, IMD, CIBRC), bilingual retrieval (`100.0%` Recall@3, `87.96%` Recall@1 across 108 reviewed EN/MR evaluation questions), citation chips in UI, and live Gemini verification (`gemini-3.5-flash-lite` / `gemini-3.1-flash-lite`). Requires redeploying updated `farm_ai_chat/index.ts` on Supabase for server-side prompt injection.

## 5. 7/12 (Satbara) OCR & Land Valuation — IMPLEMENTED & VERIFIED
- **Files:** `src/services/landService.js`, `src/services/landValuationEngine.js`, `src/pages/LandRecords.jsx`, `supabase/functions/satbara_ocr/index.ts`, `supabase/migrations/00003_land_records.sql`
- **Status:** Table `public.land_records` + RLS and Edge Function `satbara_ocr` are deployed and verified on Supabase (`gemini-3.5-flash-lite`). Verified live against real Marathi 7/12 extraction (`सांगोला`, `निनामपूर`, `6.11 Ha`) and non-7/12 leaf rejection.
- **Valuation Guard:** Uses farmer-entered ₹/Acre local Ready Reckoner rates when supplied; otherwise displays an approximate regional benchmark explicitly disclosing that official IGR Ready Reckoner rates are unavailable.

## 6. AES-256-GCM Application Security & Supabase RLS — VERIFIED
- **Files:** `src/services/securityService.js`, `src/pages/Settings.jsx`, `supabase/migrations/00001_initial_schema.sql`, `00002_fix_rls_and_services.sql`, `00003_land_records.sql`
- **Status:**
  - Client-side Web Crypto `AES-256-GCM` (256-bit key, PBKDF2-SHA256 with `100,000` iterations + random `16`-byte salt, `12`-byte CSPRNG IV, `128`-bit GCM auth tag) verified by Node tests for encryption, decryption, wrong-passphrase rejection, and ciphertext tamper rejection.
  - Key Management Scope: Passphrases remain strictly client-side in user memory (never stored on server or `localStorage`); forgetting the passphrase makes encrypted PII unrecoverable.
  - Supabase RLS verified across isolated two-user tests (`Farmer A` vs `Farmer B`) on `farmer_profiles`, `farmer_crops`, and `land_records`.

## 7. Crop Intelligence, Soil, Schemes & Yield Estimation
- **Soil Analysis & Crop Intelligence (`src/services/soilService.js`, `cropService.js`):** Farmer test values persisted in Supabase `soil_records` and `farmer_crops`; ICAR benchmark scoring and curated crop catalogs.
- **Yield & Profit Estimator (`src/services/yieldService.js`):** Explicitly documented as a rule-based ICAR benchmark estimator, not an ML regression model.
- **Government Schemes (`src/services/schemeService.js`):** Curated Indian central/state agricultural schemes with official `.gov.in` portal references.
