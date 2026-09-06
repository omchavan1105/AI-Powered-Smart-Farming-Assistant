# FarmAI: OpenWeather API Configuration & Deployment

## 1. Required Frontend Environment Variables
Your React frontend should ONLY configure the public Supabase variables. Ensure these exist in your `.env.local` (and your production Vercel/Netlify environment):
- `VITE_SUPABASE_URL`
- `VITE_SUPABASE_ANON_KEY`

**SECURITY RULE:** Do NOT configure `VITE_OPENWEATHER_API_KEY`, `NEXT_PUBLIC_OPENWEATHER_API_KEY`, or put your OpenWeather key in `.env.local`. It must remain fully secure on the backend.

## 2. Required Supabase Secret Name
You must configure your OpenWeather API key in your Supabase project's Edge Function Secrets.
The required exact secret name is:
`OPENWEATHER_API_KEY`

## 3. Configure the Secret
Run this exact command in your terminal to securely upload the API key to your Supabase project. Replace the placeholder with your actual OpenWeather API key.
```bash
npx supabase secrets set OPENWEATHER_API_KEY="PASTE_YOUR_OPENWEATHER_KEY_HERE"
```

## 4. Deployment Commands
Once the secret is set, deploy the `weather_api` Edge Function to your remote project (`rbuunemjpktcggobyyit`) by running:
```bash
npx supabase link --project-ref rbuunemjpktcggobyyit
npx supabase functions deploy weather_api
```

## 5. How to Verify the Edge Function
1. Log into your Supabase Dashboard at `https://supabase.com/dashboard/project/rbuunemjpktcggobyyit`.
2. Go to **Edge Functions**.
3. Verify that `weather_api` is listed as Active.
4. Verify that `OPENWEATHER_API_KEY` is listed under Edge Function Secrets.

## 6. How to Test the Weather Page
1. Start your local dev server: `npm run dev`
2. Open the dev server url (e.g. `http://localhost:5174/`).
3. Navigate to **Weather**.
4. The browser will prompt you for location permission.
   - **If you accept:** It will fetch live data based on your exact coordinates.
   - **If you deny:** It will fetch live data based on your Profile's district/village.
   - **If that fails or you want to see another location:** You can type a city name into the Search box if an error is shown.
5. All data shown (sunrise, sunset, pressure, clouds, temp, icons) will now come from the OpenWeather API securely. No keys will be visible in the network tab.
