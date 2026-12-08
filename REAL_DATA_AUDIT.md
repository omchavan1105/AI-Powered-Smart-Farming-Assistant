# Real Data Audit Report (Updated)

## 1. Weather Module — RESOLVED IN CODE (Requires Live Edge Function Secret)
- **File**: `src/services/weatherService.js`, `supabase/functions/weather_api/index.ts`
- **Status**: `DEMO_CURRENT_WEATHER` / `DEMO_FORECAST` removed. Service calls Supabase `weather_api` (OpenWeatherMap) and throws classified errors on failure; UI displays honest unavailable states. Requires `OPENWEATHER_API_KEY` deployed in Supabase Secrets.

## 2. Market / Mandi Prices — BASELINE FALLBACK REMAINS
- **File**: `src/services/marketService.js`
- **Status**: Queries Supabase `market_prices` table first (`isDemo: false`). If the table is empty or unreachable, falls back to 7 `BASELINE_MARKET_PRICES` clearly flagged `isDemo: true` and badged as Sample/Demo data in the UI. Live external mandi API (e.g., Agmarknet/data.gov.in) is not integrated yet.

## 3. Crop Intelligence — STATIC CATALOG
- **File**: `src/services/cropService.js`
- **Status**: Uses a curated agronomic crop specification catalog alongside user crop CRUD stored in Supabase `farmer_crops`.

## 4. Disease Detection — RESOLVED IN CODE
- **File**: `src/services/diseaseService.js`, `ai-service/prediction/disease_classifier.py`, `src/pages/DiseaseDetection.jsx`
- **Status**: Connects to FastAPI MobileNetV2 (`disease_model.h5`), enforces `CONFIDENCE_THRESHOLD = 0.60` (returns `is_uncertain: true` below 60%), preserves `rawClass` for treatment matching, and returns an honest `AI Service Unavailable` state (no fake diagnosis) when offline.

## 5. FarmAI Assistant — RESOLVED IN CODE (Requires `GEMINI_API_KEY` Secret)
- **File**: `src/services/aiService.js`, `supabase/functions/farm_ai_chat/index.ts`
- **Status**: Hardcoded mock `AGRI_KNOWLEDGE_BASE` removed. Calls `farm_ai_chat` Edge Function (Google Gemini `gemini-3.8-flash`) with farmer DB context and surfaces errors on failure. Requires `GEMINI_API_KEY` deployed in Supabase Secrets.

## 6. Yield & Profit Estimator — RULE-BASED ICAR BENCHMARKS
- **File**: `src/services/yieldService.js`, `src/pages/YieldPrediction.jsx`
- **Status**: Explicitly labeled as an `ICAR Benchmark Model` (rule-based crop acreage, benchmark yield, and production cost calculation) rather than an ML regression model.

## 7. Smart Recommendations & Alerts — CONTEXTUAL RULES
- **File**: `src/services/alertGenerator.js`, `src/pages/Alerts.jsx`, `src/services/actionPlanEngine.js`
- **Status**: Generates deterministic alerts from available weather, soil, disease, and market data, and discloses unavailable forecasts rather than fabricating synthetic weather numbers.

## 8. Security & Scope Boundaries
- **Status**: HTTPS/TLS + Supabase Auth JWT + PostgreSQL RLS (`00001_initial_schema.sql`, `00002_fix_rls_and_services.sql`). Application-layer AES-256-GCM encryption and 7/12 OCR / land valuation are not implemented.
