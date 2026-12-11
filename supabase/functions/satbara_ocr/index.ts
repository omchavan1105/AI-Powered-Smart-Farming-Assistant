import { serve } from "https://deno.land/std@0.168.0/http/server.ts"
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
}

const ALLOWED_MIME_TYPES = new Set([
  'image/jpeg',
  'image/jpg',
  'image/png',
  'image/webp',
  'application/pdf'
]);

serve(async (req) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  try {
    const supabaseClient = createClient(
      Deno.env.get('SUPABASE_URL') ?? '',
      Deno.env.get('SUPABASE_ANON_KEY') ?? '',
      { global: { headers: { Authorization: req.headers.get('Authorization')! } } }
    )

    const { data: { user }, error: authError } = await supabaseClient.auth.getUser()
    if (authError || !user) {
      return new Response(JSON.stringify({ success: false, error: "Unauthorized access" }), {
        headers: { ...corsHeaders, 'Content-Type': 'application/json' },
        status: 401,
      })
    }

    const { imageBase64, mimeType, language } = await req.json()
    if (!imageBase64 || !mimeType) {
      throw new Error("Document base64 data and mimeType are required.");
    }

    if (!ALLOWED_MIME_TYPES.has(String(mimeType).toLowerCase())) {
      throw new Error("Unsupported file type. Upload JPG, PNG, WEBP, or PDF.");
    }

    // ~6MB decoded size guard
    if (String(imageBase64).length > 8_500_000) {
      throw new Error("File is too large for OCR. Please upload a file under 6MB.");
    }

    const geminiApiKey = Deno.env.get('GEMINI_API_KEY');
    if (!geminiApiKey) {
      throw new Error("GEMINI_API_KEY is not configured in Supabase Edge Function Secrets.");
    }

    const prompt = `You are a specialist OCR parser for Indian Maharashtra 7/12 (Satbara Utara / सातबारा उतारा) land revenue extracts written in Marathi (Devanagari) or English.
Carefully read the uploaded document image/PDF and extract ONLY values that are genuinely visible and readable.
CRITICAL RULES:
1. NEVER guess, invent, or hallucinate survey numbers, owner names, khata numbers, or hectare areas.
2. If a field is blurred, cut off, or not present, return null for that field.
3. If this document is NOT a 7/12 (Satbara) land extract (e.g., blank page, random photo, leaf photo), set is_valid_7_12 to false and explain in notes.
4. Convert Devanagari numerals (०१२३४५६७८९) to standard Western digits (0-9) for numeric area fields.
5. Target explanation language for notes: ${language || 'en'}.

Return ONLY raw valid JSON matching this exact schema (no markdown fences):
{
  "is_valid_7_12": boolean,
  "district": string | null,
  "taluka": string | null,
  "village": string | null,
  "survey_gat_no": string | null,
  "khata_no": string | null,
  "owner_name": string | null,
  "cultivable_area_ha": number | null,
  "pot_kharab_ha": number | null,
  "land_type": "Irrigated (Bagayat)" | "Dryland (Jirayat)" | "Horticultural / Orchard" | null,
  "crops_listed": string | null,
  "confidence_pct": number,
  "notes": string
}`;

    const geminiModels = [
      'gemini-3.5-flash-lite',
      'gemini-3.1-flash-lite',
      'gemini-flash-lite-latest',
      'gemini-3.6-flash',
      'gemini-3.8-flash'
    ];

    let aiData: any = null;
    let usedModel = '';
    const attemptErrors: string[] = [];

    for (const geminiModel of geminiModels) {
      const geminiResponse = await fetch(
        `https://generativelanguage.googleapis.com/v1beta/models/${geminiModel}:generateContent`,
        {
          method: 'POST',
          headers: {
            'x-goog-api-key': geminiApiKey,
            'Content-Type': 'application/json',
          },
          body: JSON.stringify({
            contents: [
              {
                role: 'user',
                parts: [
                  { text: prompt },
                  {
                    inlineData: {
                      mimeType,
                      data: imageBase64
                    }
                  }
                ]
              }
            ],
            generationConfig: {
              maxOutputTokens: 1200,
              responseMimeType: 'application/json'
            }
          }),
        }
      );

      aiData = await geminiResponse.json();
      if (geminiResponse.ok && !aiData.error) {
        usedModel = geminiModel;
        break;
      }

      const errMsg = aiData?.error?.message || `Gemini OCR error (${geminiResponse.status})`;
      attemptErrors.push(`[${geminiModel}] ${errMsg}`);
      const isTransient = geminiResponse.status === 429 || geminiResponse.status === 404 || geminiResponse.status >= 500 || /high demand|unavailable|overloaded/i.test(errMsg);
      if (!isTransient) {
        throw new Error(`[${geminiModel}] ${errMsg}`);
      }
      aiData = null;
    }

    if (!aiData) {
      throw new Error(attemptErrors.join(' | '));
    }

    const rawText = aiData?.candidates?.[0]?.content?.parts
      ?.map((p: any) => p.text)
      .filter(Boolean)
      .join('')
      ?.trim();

    if (!rawText) {
      throw new Error("OCR returned an empty response.");
    }

    const cleanedJson = rawText.replace(/^```json\s*/i, '').replace(/```$/i, '').trim();
    const parsed = JSON.parse(cleanedJson);

    return new Response(
      JSON.stringify({ success: true, extracted: parsed, model: usedModel }),
      { headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
    )
  } catch (error) {
    console.error("satbara_ocr error:", error);
    return new Response(
      JSON.stringify({ success: false, error: error.message || "OCR processing failed" }),
      { headers: { ...corsHeaders, 'Content-Type': 'application/json' }, status: 200 }
    )
  }
})
