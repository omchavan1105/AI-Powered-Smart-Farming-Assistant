# FarmAI, Satbara OCR & Weather: Supabase Gemini & OpenWeather Configuration

- `farm_ai_chat` uses the **Google Gemini API** (`v1beta` `models.generateContent`) authenticated via `GEMINI_API_KEY` in Supabase Edge Function Secrets.
- `satbara_ocr` uses **Google Gemini Vision** (`GEMINI_API_KEY`) for 7/12 (Satbara) document extraction.
- `weather_api` uses **OpenWeatherMap** (`OPENWEATHER_API_KEY`) for live current weather and 5-day forecast.

## 1. Required Frontend Environment Variables
Your React frontend must ONLY configure public client variables in `.env.local` (and Vercel Environment Variables):
- `VITE_SUPABASE_URL`
- `VITE_SUPABASE_ANON_KEY`
- `VITE_AI_SERVICE_URL`

**SECURITY RULE:** Never put `GEMINI_API_KEY`, `OPENWEATHER_API_KEY`, or `service_role` keys in `.env.local` or any `VITE_*` variable.

## 2. Required Supabase Edge Function Secrets
Verified active on project `rbuunemjpktcggobyyit`:
- `GEMINI_API_KEY` (used by `farm_ai_chat` and `satbara_ocr`)
- `OPENWEATHER_API_KEY` (used by `weather_api`)
- Optional `GEMINI_MODEL` override (defaults to `gemini-3.5-flash-lite` with fallback to `gemini-3.1-flash-lite`, `gemini-flash-lite-latest`, `gemini-3.6-flash`, `gemini-3.8-flash`)

If you ever rotate keys:
```bash
npx supabase secrets set GEMINI_API_KEY="YOUR_GEMINI_API_KEY" --project-ref rbuunemjpktcggobyyit
```

## 3. Deployment Commands
```bash
npx supabase functions deploy farm_ai_chat --project-ref rbuunemjpktcggobyyit --use-api
```

## 4. Verification Checklist
1. Sign in with an authenticated Supabase email account (Quick Demo mode intentionally blocks cloud Gemini calls).
2. Open **FarmAI** and test:
   - *English:* Agricultural & general questions + follow-up questions.
   - *Marathi:* "टोमॅटो पिकावरील करपा रोगावर उपाय सांगा."
   - *Hindi:* "गेहूं की बुवाई के लिए सही समय क्या है?"
3. Verify conversation persistence across page reload (`ai_conversations` and `ai_messages`).
