# FarmAI: Supabase OpenAI Configuration & Deployment

## 1. Required Frontend Environment Variables
Your React frontend should ONLY configure the public Supabase variables. Ensure these exist in your `.env.local` (and your production Vercel/Netlify environment):
- `VITE_SUPABASE_URL`
- `VITE_SUPABASE_ANON_KEY`

**SECURITY RULE:** Do NOT configure `VITE_OPENAI_API_KEY`, `NEXT_PUBLIC_OPENAI_API_KEY`, or put your OpenAI key in `.env.local`. It must remain fully secure on the backend.

## 2. Required Supabase Secret Name
You must configure your OpenAI API key in your Supabase project's Edge Function Secrets.
The required exact secret name is:
`OPENAI_API_KEY`

## 3. Configure the Secret
Run this exact command in your terminal to securely upload the API key to your Supabase project. Replace the placeholder with your actual OpenAI key.
```bash
npx supabase secrets set OPENAI_API_KEY="PASTE_YOUR_OPENAI_KEY_HERE"
```

## 4. Deployment Commands
Once the secret is set, deploy the `farm_ai_chat` Edge Function to your remote project (`rbuunemjpktcggobyyit`) by running:
```bash
npx supabase link --project-ref rbuunemjpktcggobyyit
npx supabase functions deploy farm_ai_chat
```

## 5. How to Verify the Edge Function
1. Log into your Supabase Dashboard at `https://supabase.com/dashboard/project/rbuunemjpktcggobyyit`.
2. Go to **Edge Functions**.
3. Verify that `farm_ai_chat` is listed as Active.
4. Verify that `OPENAI_API_KEY` is listed under Edge Function Secrets.

## 6. How to Test FarmAI
1. Start your local dev server: `npm run dev`
2. Open the dev server url (e.g. `http://localhost:5174/`) and ensure you are logged in as an authenticated user (the Edge Function requires a valid JWT session).
3. Navigate to **FarmAI**.
4. Test the AI by sending any of these contextual prompts:
   - *English:* "What crops are suitable for my farm?"
   - *Marathi:* "माझ्या शेतासाठी सध्या कोणते पीक योग्य आहे?"
   - *Hindi:* "मेरे खेत के लिए कौन सी फसल उपयुक्त है?"
5. The response must come directly from OpenAI, uniquely tailored to your saved farm profile. If there is a configuration error, the chat window will now print the exact server error returned by the Edge Function instead of hiding it.
