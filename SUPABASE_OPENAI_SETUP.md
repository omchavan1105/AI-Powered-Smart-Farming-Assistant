# FarmAI & Satbara OCR: Supabase Gemini API Configuration & Deployment

> Replaces the earlier OpenAI setup guide. Both `farm_ai_chat` and `satbara_ocr` now use the official Google **Gemini API** (`v1beta` `models.generateContent`) authenticated via server-side Supabase Edge Function Secrets.

## 1. Required Frontend Environment Variables
Your React frontend must ONLY configure public client variables in `.env` (and production Vercel Environment Variables):
- `VITE_SUPABASE_URL`
- `VITE_SUPABASE_ANON_KEY`
- `VITE_AI_SERVICE_URL`

**SECURITY RULE:** Do NOT configure `VITE_GEMINI_API_KEY`, `VITE_OPENWEATHER_API_KEY`, or any `service_role` key in frontend code or `.env`. All AI/weather secrets stay strictly inside Supabase Edge Function Secrets.

## 2. Required Supabase Secret Name
In **Supabase Dashboard → Project Settings → Edge Functions → Secrets**, configure:
- `GEMINI_API_KEY` (already verified active on project `rbuunemjpktcggobyyit`)
- `OPENWEATHER_API_KEY` (already verified active on project `rbuunemjpktcggobyyit`)

If you ever rotate the Gemini key via CLI:
```bash
npx supabase secrets set GEMINI_API_KEY="PASTE_YOUR_GEMINI_KEY_HERE"
```

## 3. Verified Supported Gemini Models Used
Both [`supabase/functions/farm_ai_chat/index.ts`](supabase/functions/farm_ai_chat/index.ts) and [`supabase/functions/satbara_ocr/index.ts`](supabase/functions/satbara_ocr/index.ts) call:
- Endpoint: `https://generativelanguage.googleapis.com/v1beta/models/{model}:generateContent`
- Header: `x-goog-api-key: <GEMINI_API_KEY>`
- Ordered model fallback list: `gemini-3.5-flash-lite` → `gemini-3.1-flash-lite` → `gemini-flash-lite-latest` → `gemini-3.6-flash` → `gemini-3.8-flash` (verified live on `gemini-3.5-flash-lite`).

## 4. Deployment Commands
```bash
npx supabase link --project-ref rbuunemjpktcggobyyit
npx supabase db push
npx supabase functions deploy farm_ai_chat
npx supabase functions deploy satbara_ocr
npx supabase functions deploy weather_api
```

## 5. How to Verify FarmAI & OCR
1. Sign in with an authenticated Supabase email account (Quick Demo users intentionally block cloud Gemini calls with a prompt to sign in).
2. Open **FarmAI** and test:
   - *English:* "What crops are suitable for my farm?"
   - *Marathi:* "टोमॅटो पिकावरील करपा रोगावर प्राथमिक उपाय सांगा."
3. Open **7/12 & Land Valuation** (`/land-records`), upload a clear 7/12 extract image/PDF (under 6 MB), and verify extracted fields before saving with AES-256-GCM encryption.
