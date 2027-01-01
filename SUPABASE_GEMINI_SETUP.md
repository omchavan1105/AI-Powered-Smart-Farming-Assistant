# FarmAI & Satbara OCR: Supabase Gemini API Configuration & Deployment

Both `farm_ai_chat` and `satbara_ocr` use the official **Google Gemini API** (`v1beta` `models.generateContent`) authenticated strictly via server-side Supabase Edge Function Secrets.

## 1. Required Frontend Environment Variables
Your React frontend must ONLY configure public client variables in `.env` (and production Vercel Environment Variables):
- `VITE_SUPABASE_URL`
- `VITE_SUPABASE_ANON_KEY`
- `VITE_AI_SERVICE_URL`

**SECURITY RULE:** Never configure `VITE_GEMINI_API_KEY`, `VITE_OPENWEATHER_API_KEY`, `VITE_DATA_GOV_IN_API_KEY`, or any `service_role` key in frontend code or `.env`. All third-party API secrets live inside Supabase Edge Function Secrets.

## 2. Required Supabase Edge Function Secrets
In **Supabase Dashboard → Project Settings → Edge Functions → Secrets**, configure:
- `GEMINI_API_KEY` (verified active on project `rbuunemjpktcggobyyit`)
- `OPENWEATHER_API_KEY` (verified active on project `rbuunemjpktcggobyyit`)
- `DATA_GOV_IN_API_KEY` (required for live AGMARKNET mandi arrivals via `get_market_prices`; obtain free from `https://data.gov.in`)
- `MYSCHEME_API_KEY` (optional for live `api.myscheme.gov.in` All-India citizen scheme search via `get_government_schemes`; works cleanly alongside public live `data.gov.in` OGD catalog & verified All-India DB baseline)

```bash
npx supabase secrets set GEMINI_API_KEY="PASTE_YOUR_GEMINI_KEY_HERE"
npx supabase secrets set DATA_GOV_IN_API_KEY="PASTE_YOUR_DATA_GOV_IN_KEY_HERE"
```

## 3. Verified Supported Gemini Models Used
Both [`supabase/functions/farm_ai_chat/index.ts`](supabase/functions/farm_ai_chat/index.ts) and [`supabase/functions/satbara_ocr/index.ts`](supabase/functions/satbara_ocr/index.ts) call:
- Endpoint: `https://generativelanguage.googleapis.com/v1beta/models/{model}:generateContent`
- Header: `x-goog-api-key: <GEMINI_API_KEY>`
- Fallback order: `gemini-3.5-flash-lite` → `gemini-3.1-flash-lite` → `gemini-flash-lite-latest` → `gemini-3.6-flash` → `gemini-3.8-flash` (verified live on `gemini-3.5-flash-lite` & `gemini-3.1-flash-lite`).

## 4. Deployment Commands
```bash
npx supabase link --project-ref rbuunemjpktcggobyyit
npx supabase db push
npx supabase functions deploy farm_ai_chat
npx supabase functions deploy gemini_live_token
npx supabase functions deploy satbara_ocr
npx supabase functions deploy weather_api
npx supabase functions deploy get_market_prices
npx supabase functions deploy get_government_schemes
npx supabase functions deploy disease_analyze
```
