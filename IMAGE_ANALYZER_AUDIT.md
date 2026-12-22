# Image Analyzer (Disease Detection) Audit & Fix Report

**Project:** KrishiSetu – AI-Powered Smart Farming Assistant  
**Supabase Project Ref:** `rbuunemjpktcggobyyit`  
**Audit & Verification Date:** 2026-12-18

---

## 1. Exact Root Cause of `"AI Service Unavailable"` / `"AI is not available"`

1. **Unconfigured / Unreachable Python Microservice:** `src/services/diseaseService.js` previously relied exclusively on `AI_API_BASE_URL = import.meta.env.VITE_AI_SERVICE_URL || 'http://localhost:8000'`.
2. **Missing `VITE_AI_SERVICE_URL` & Local Service Offline:** `.env.local` contained only `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` (no `VITE_AI_SERVICE_URL`), no FastAPI server was running on `http://localhost:8000`, and the local Python 3.10.11 environment lacked `fastapi`/`tensorflow`/`pillow` dependencies.
3. **No Cloud Fallback + Long Health Timeout:** Every upload failed `fetch('http://localhost:8000/predict/disease')` and returned the hard-coded fallback object `{ disease: "AI Service Unavailable", isRealAI: false }`, while `checkHealth()` waited up to `25s + 35s` before marking the UI `"AI Offline"`.

---

## 2. Implemented Dual-Layer Architecture (Strict Classification vs. Explanation Separation)

1. **Stage 1 — PlantVillage MobileNetV2 Classifier (Preserved & Reused):**
   - `ai-service/models/disease_model.h5` (`2.0.0-mobilenetv2`, `9.63 MB`, `94.90%` test accuracy across 9 PlantVillage classes) remains intact and is queried at `${AI_API_BASE_URL}/predict/disease` whenever `VITE_AI_SERVICE_URL` / local `ai-service` is running.
   - Model `disease` label and numeric `%` confidence are displayed **only** when returned by MobileNetV2 (`hasModelPrediction: true`).
2. **Stage 2 — Secure Gemini Vision Edge Function (`disease_analyze`):**
   - Created and deployed Supabase Edge Function `supabase/functions/disease_analyze/index.ts` (`version: 2`, `ACTIVE`, `verify_jwt: true`) using the existing server-side `GEMINI_API_KEY` secret (`Deno.env.get('GEMINI_API_KEY')`).
   - Enforces Supabase Auth JWT (`401` on unauthenticated calls), CORS (`OPTIONS 200`), MIME validation (`image/jpeg`, `image/png`, `image/webp`), and 6 MB payload guard (frontend also downscales >3.5 MB camera photos cleanly before encoding).
   - Uses Google Gemini `v1beta` `generateContent` with `responseMimeType: 'application/json'` and strict `responseSchema` (`gemini-3.5-flash-lite` primary + `gemini-3.1-flash-lite`, `gemini-flash-lite-latest`, `gemini-3.6-flash`, `gemini-3.8-flash` fallback).
   - **Zero Fabricated Predictions/Confidence:** Server strips any confidence fields and explicitly distinguishes MobileNetV2 classification from Gemini Vision visual observations, crop identification, causes, treatment, and preventive measures in **English (`en`), Marathi (`mr`), and Hindi (`hi`)**. When an image is blank, dark, blurry, or not a crop leaf, it flags `is_crop_leaf: false` / `is_image_clear: false` with a localized `clarity_warning`.
3. **Storage & RLS Audit:**
   - Verified Supabase Storage (`GET /storage/v1/bucket` returned `200 []` — images are analyzed directly via base64/FormData without broken bucket dependencies).
   - Verified `public.disease_detections` RLS (`INSERT` returned `201 OK` under authenticated farmer JWT).

---

## 3. Files Modified & Created

- **Created:**
  - `supabase/functions/disease_analyze/index.ts` — Authenticated Gemini Vision Edge Function (`version: 2` deployed on `rbuunemjpktcggobyyit`).
  - `src/services/diseaseErrorHelper.js` — Pure Node-testable error formatting and strict MobileNetV2 + Gemini Vision merge helper.
  - `tests/diseaseService.test.js` — 4 unit tests verifying strict separation, zero fabricated confidence, non-leaf/unclear handling, and error formatting.
  - `IMAGE_ANALYZER_AUDIT.md` — This report.
- **Modified:**
  - `src/services/diseaseService.js` — Fast localhost health check, >3.5 MB image resizing, MobileNetV2 + `disease_analyze` Edge Function orchestration, honest error propagation, and RLS persistence (`confidence_score: null` when MobileNetV2 was offline).
  - `src/pages/DiseaseDetection.jsx` — Displays accurate AI status (`MobileNetV2 + Gemini Vision` / `Gemini Vision Ready` / `Sign in for Cloud Vision`), separates Model Classification from Gemini Vision Observation, displays causes/symptoms/treatment/prevention & unclear-image warnings, and shows specific error messages.
  - `src/locales/en.js`, `src/locales/hi.js`, `src/locales/mr.js` — Added localized keys (`disease.causes`, `disease.visualObservation`, `disease.classifierOfflineNote`, `disease.cropIdentified`, `disease.unclearWarningTitle`).
- **Untouched Working Integrations:** `farm_ai_chat` (`v21`), `satbara_ocr` (`v1`), `weather_api` (`v11`), and `ai-service/` trained MobileNetV2 code/weights were not broken or modified.

---

## 4. Models Used

- **Disease Classifier (when `ai-service` / `VITE_AI_SERVICE_URL` is running):** `v2.0.0-mobilenetv2` (`ai-service/models/disease_model.h5`).
- **Image Understanding & Multilingual Explanation (`disease_analyze`):** Google Gemini Vision (`gemini-3.5-flash-lite` & `gemini-3.1-flash-lite` verified live via `GEMINI_API_KEY`).

---

## 5. Actual Test Results

### Live Edge Function Tests (`https://rbuunemjpktcggobyyit.supabase.co/functions/v1/disease_analyze`)
- **CORS (`OPTIONS`):** `HTTP 200` (`access-control-allow-origin: *`).
- **Auth (`POST` with anon key only):** `HTTP 401 UNAUTHORIZED`.
- **Real PlantVillage Tomato Early Blight (`0012b9d2-2130-4a06-a834-b1f3af34f57e___RS_Erly.B 8389.JPG`, English, MobileNetV2 offline):** `HTTP 200` (`model: gemini-3.5-flash-lite`), `is_crop_leaf: true`, `is_image_clear: true`, `identified_crop: Tomato`, `has_fabricated_confidence: false`, identified dark necrotic lesions & target-like rings, `Alternaria solani` causes, and safe management.
- **Real PlantVillage Corn Common Rust (`RS_Rust 1563.JPG`, Marathi `mr`, MobileNetV2 offline):** `HTTP 200` (`model: gemini-3.1-flash-lite`), `is_crop_leaf: true`, `identified_crop: मका`, `has_fabricated_confidence: false`, returned Marathi symptoms, `पक्सिनिया` cause, and treatment guidance.
- **Real PlantVillage Tomato Early Blight (Hindi `hi`, with MobileNetV2 classifier payload `88.5%`):** `HTTP 200` (`model: gemini-3.5-flash-lite`), `identified_crop: टमाटर`, `has_fabricated_confidence: false`, returned Hindi explanation matching `Early Blight`.
- **Blank/Non-Leaf PNG Guard:** `HTTP 200` (`model: gemini-3.5-flash-lite`), `is_crop_leaf: false`, `is_image_clear: false`, `identified_crop: null`, returned explicit `clarity_warning`.
- **Unsupported MIME (`application/pdf`):** `HTTP 400 UNSUPPORTED_FORMAT`.
- **Non-Breaking Check (`weather_api`):** `HTTP 200`.

### Unit Tests & Production Build
- `npm run test`: **28/28 tests passing** (`0` failed).
- `npm run build`: **Passed cleanly** (Vite + PWA production bundle generated).

---

## 6. Secrets & Deployment Status

- **Missing Secrets:** **None** — `GEMINI_API_KEY` is already configured and verified active on `rbuunemjpktcggobyyit`.
- **Edge Function Deployment:** `disease_analyze` (`version: 2`) is already deployed and `ACTIVE` on `rbuunemjpktcggobyyit`.
- **Optional Future Step (for 9-class MobileNetV2 CNN numeric confidence in production):** Deploy `ai-service/` (Docker on Hugging Face Spaces or Render) and set `VITE_AI_SERVICE_URL` in `.env.local` / Vercel Environment Variables, or run `uvicorn main:app --host 0.0.0.0 --port 8000` locally with `ai-service/requirements.txt` installed. Until then, authenticated users automatically receive live Gemini Vision leaf analysis without `"AI Service Unavailable"`.
