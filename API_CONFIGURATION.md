# KrishiSetu — External API & Edge Function Configuration

| API / Service | Purpose | Backend Proxy / Endpoint | Required Secret / Env Var | Status |
|---|---|---|---|---|
| **Google Gemini API** | Multilingual FarmAI RAG chatbot + 7/12 (Satbara) Vision OCR + Live Voice (`gemini-live-1`) ephemeral tokens | `supabase/functions/farm_ai_chat`, `supabase/functions/satbara_ocr`, `supabase/functions/gemini_live_token` | `GEMINI_API_KEY` (Supabase Secret) | Chat & OCR verified live; `gemini_live_token` ready in repo for Edge Function deploy |
| **OpenWeatherMap API** | Current weather & 6-day forecast | `supabase/functions/weather_api` | `OPENWEATHER_API_KEY` (Supabase Secret) | Verified live |
| **AGMARKNET (data.gov.in)** | Daily wholesale APMC mandi prices (`9ef84268-d588-465a-a308-a864a43d0070`) | `supabase/functions/get_market_prices` | `DATA_GOV_IN_API_KEY` (Supabase Secret) | Verified live (`2,000` AGMARKNET records synced) |
| **All-India Govt Schemes** | Nationwide Central & State agriculture welfare schemes + live OGD India resources | `supabase/functions/get_government_schemes` | Optional `MYSCHEME_API_KEY` (Supabase Secret); live `data.gov.in` OGD API requires no key | Verified All-India catalog + live `data.gov.in` OGD endpoint (`00006_all_india_government_schemes.sql`) |
| **KrishiSetu Disease AI** | MobileNetV2 9-class crop disease classification & risk engine | `ai-service/main.py` (`/health`, `/predict/disease`, `/predict/risk`) | `VITE_AI_SERVICE_URL` (Frontend), `ALLOWED_ORIGINS` (Backend CORS) | Verified locally & on Render |
| **Supabase Auth & DB** | JWT Auth, PostgreSQL CRUD, Row Level Security (10 private tables + 3 public catalog/cache tables) | Direct HTTPS client (`@supabase/supabase-js`) | `VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY` | Verified live |

## Security Rules
1. Never place `GEMINI_API_KEY`, `OPENWEATHER_API_KEY`, `DATA_GOV_IN_API_KEY`, or Supabase `service_role` keys in any `VITE_*` frontend variable or Git commit.
2. Sensitive 7/12 identity fields (`survey_gat_no`, `khata_no`, `owner_name`) are encrypted client-side via Web Crypto `AES-256-GCM` (`PBKDF2-SHA256`, 100,000 iterations) before persistence. Passphrases stay strictly client-side in user memory.
