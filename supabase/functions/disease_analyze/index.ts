import { serve } from "https://deno.land/std@0.168.0/http/server.ts"
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS',
}

const ALLOWED_MIME_TYPES = new Set([
  'image/jpeg',
  'image/jpg',
  'image/png',
  'image/webp',
])

function jsonResponse(payload: Record<string, unknown>, status = 200) {
  return new Response(JSON.stringify(payload), {
    headers: { ...corsHeaders, 'Content-Type': 'application/json' },
    status,
  })
}

function parseVisionJson(rawText: string): any | null {
  if (!rawText) return null
  const stripped = rawText
    .replace(/^```json\s*/i, '')
    .replace(/^```\s*/i, '')
    .replace(/```\s*$/i, '')
    .trim()

  try {
    return JSON.parse(stripped)
  } catch {
    const start = stripped.indexOf('{')
    const end = stripped.lastIndexOf('}')
    if (start !== -1 && end > start) {
      try {
        return JSON.parse(stripped.slice(start, end + 1))
      } catch {
        return null
      }
    }
    return null
  }
}

const VISION_RESPONSE_SCHEMA = {
  type: 'OBJECT',
  properties: {
    is_crop_leaf: { type: 'BOOLEAN' },
    is_image_clear: { type: 'BOOLEAN' },
    identified_crop: { type: 'STRING', nullable: true },
    visual_observations: { type: 'ARRAY', items: { type: 'STRING' } },
    likely_condition: { type: 'STRING' },
    causes: { type: 'STRING' },
    treatment_measures: { type: 'STRING' },
    preventive_measures: { type: 'STRING' },
    clarity_warning: { type: 'STRING', nullable: true },
  },
  required: [
    'is_crop_leaf',
    'is_image_clear',
    'visual_observations',
    'likely_condition',
    'causes',
    'treatment_measures',
    'preventive_measures',
  ],
}

serve(async (req) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  try {
    const authHeader = req.headers.get('Authorization')
    if (!authHeader) {
      return jsonResponse(
        { success: false, code: 'UNAUTHORIZED', error: 'Authorization required. Please sign in with your email account.' },
        401
      )
    }

    const supabaseClient = createClient(
      Deno.env.get('SUPABASE_URL') ?? '',
      Deno.env.get('SUPABASE_ANON_KEY') ?? '',
      { global: { headers: { Authorization: authHeader } } }
    )

    const { data: { user }, error: authError } = await supabaseClient.auth.getUser()
    if (authError || !user) {
      return jsonResponse(
        { success: false, code: 'UNAUTHORIZED', error: 'Unauthorized access. Please sign in with a valid account.' },
        401
      )
    }

    let body: any
    try {
      body = await req.json()
    } catch {
      return jsonResponse({ success: false, code: 'INVALID_JSON', error: 'Invalid JSON payload.' }, 400)
    }

    const { imageBase64, mimeType, language, modelPrediction } = body || {}

    if (!imageBase64 || !mimeType) {
      return jsonResponse(
        { success: false, code: 'MISSING_IMAGE', error: 'Image base64 data and mimeType are required.' },
        400
      )
    }

    const cleanMime = String(mimeType).toLowerCase() === 'image/jpg' ? 'image/jpeg' : String(mimeType).toLowerCase()
    if (!ALLOWED_MIME_TYPES.has(cleanMime)) {
      return jsonResponse(
        { success: false, code: 'UNSUPPORTED_FORMAT', error: 'Unsupported image format. Please upload JPG, PNG, or WEBP.' },
        400
      )
    }

    // ~6MB decoded size guard
    if (String(imageBase64).length > 8_500_000) {
      return jsonResponse(
        { success: false, code: 'FILE_TOO_LARGE', error: 'Image file is too large. Please upload an image under 6MB.' },
        400
      )
    }

    const geminiApiKey = Deno.env.get('GEMINI_API_KEY')?.trim()
    if (!geminiApiKey) {
      return jsonResponse(
        { success: false, code: 'MISSING_GEMINI_KEY', error: 'GEMINI_API_KEY is not configured in Supabase Edge Function Secrets.' },
        503
      )
    }

    const langMap: Record<string, string> = {
      en: 'English',
      hi: 'Hindi (हिंदी)',
      mr: 'Marathi (मराठी)',
    }
    const targetLanguage = langMap[String(language || 'en').toLowerCase()] || 'English'

    const hasClassifierPrediction = Boolean(
      modelPrediction &&
      typeof modelPrediction.disease === 'string' &&
      modelPrediction.disease.trim()
    )

    const classifierContext = hasClassifierPrediction
      ? `Separate PlantVillage MobileNetV2 classifier output (already computed — do NOT alter or invent any confidence score):
- Crop: ${modelPrediction.crop || 'Unknown'}
- Predicted Label: ${modelPrediction.disease}
- Model Confidence: ${modelPrediction.confidence}%
- Is Uncertain (<60% or low margin): ${Boolean(modelPrediction.isUncertain)}`
      : `Separate PlantVillage MobileNetV2 classifier was offline for this scan, so NO model classification or numeric confidence score exists.`

    const prompt = `You are an agricultural plant pathology vision assistant for KrishiSetu.
Inspect the uploaded photograph carefully and write all explanatory text strictly in: ${targetLanguage}.

${classifierContext}

STRICT TRUTHFULNESS & SEPARATION RULES:
1. NEVER invent, guess, or output any numeric confidence percentage or probability score.
2. First check whether the photo actually shows a plant/crop leaf and whether it is clear enough to inspect.
   - If it is NOT a crop leaf (e.g., blank screen, object, person, soil only, random scenery), set "is_crop_leaf": false, "is_image_clear": false, "identified_crop": null, and explain clearly in "clarity_warning".
   - If it IS a leaf but is too blurry, dark, overexposed, or distant to inspect symptoms reliably, set "is_image_clear": false and explain clearly in "clarity_warning".
3. Identify the crop ONLY if visibly recognizable from leaf morphology; otherwise set "identified_crop": null.
4. Describe ONLY genuinely visible symptoms seen in the image (spot color, rings, yellowing, lesions, powdery/cottony growth, curling, or healthy green appearance).
5. If MobileNetV2 provided a prediction above: explain the visible symptoms, biological/environmental causes, practical IPM treatment, and prevention for that condition — and explicitly mention in "clarity_warning" if the image appears visually inconsistent with that label or if MobileNetV2 marked it uncertain.
6. If MobileNetV2 was offline: describe the likely visual syndrome/condition carefully in "likely_condition" (e.g., "Visual signs resemble Early Blight / fungal leaf spot — unconfirmed by classifier"), and NEVER claim laboratory certainty or invent a confidence score.
7. Never invent unverified chemical pesticide dosages; recommend checking CIBRC label dosages and consulting the local Krishi Vigyan Kendra (KVK) before spraying, prioritizing pollinator safety.

Return ONLY valid JSON matching this exact schema (no markdown code fences):
{
  "is_crop_leaf": boolean,
  "is_image_clear": boolean,
  "identified_crop": string | null,
  "visual_observations": string[],
  "likely_condition": string,
  "causes": string,
  "treatment_measures": string,
  "preventive_measures": string,
  "clarity_warning": string | null
}`

    const configuredModel = Deno.env.get('GEMINI_MODEL')?.trim()
    const geminiModels = configuredModel
      ? [configuredModel]
      : [
          'gemini-3.5-flash-lite',
          'gemini-3.1-flash-lite',
          'gemini-flash-lite-latest',
          'gemini-3.6-flash',
          'gemini-3.8-flash',
        ]

    let aiData: any = null
    let parsedAnalysis: any = null
    let usedModel = ''
    let lastStatus = 502
    let lastCode = 'GEMINI_API_ERROR'
    const attemptErrors: string[] = []

    for (const geminiModel of geminiModels) {
      const controller = new AbortController()
      const timeoutHandle = setTimeout(() => controller.abort(), 25000)
      try {
        const geminiResponse = await fetch(
          `https://generativelanguage.googleapis.com/v1beta/models/${geminiModel}:generateContent`,
          {
            method: 'POST',
            headers: {
              'x-goog-api-key': geminiApiKey,
              'Content-Type': 'application/json',
            },
            signal: controller.signal,
            body: JSON.stringify({
              contents: [
                {
                  role: 'user',
                  parts: [
                    { text: prompt },
                    {
                      inlineData: {
                        mimeType: cleanMime,
                        data: imageBase64,
                      },
                    },
                  ],
                },
              ],
              generationConfig: {
                maxOutputTokens: 2400,
                temperature: 0.2,
                responseMimeType: 'application/json',
                responseSchema: VISION_RESPONSE_SCHEMA,
              },
            }),
          }
        )

        const parsed = await geminiResponse.json().catch(() => null)
        if (geminiResponse.ok && parsed && !parsed.error) {
          const candidateText = parsed?.candidates?.[0]?.content?.parts
            ?.map((p: any) => p.text)
            .filter(Boolean)
            .join('')
            ?.trim()

          const candidateJson = parseVisionJson(candidateText || '')
          if (candidateJson) {
            aiData = parsed
            parsedAnalysis = candidateJson
            usedModel = geminiModel
            break
          }

          lastStatus = 502
          lastCode = 'INVALID_VISION_JSON'
          attemptErrors.push(`[${geminiModel}] Malformed or empty JSON output`)
          aiData = null
          continue
        }

        const errMsg = parsed?.error?.message || `Gemini Vision error (HTTP ${geminiResponse.status})`
        const errStatusText = String(parsed?.error?.status || '').toUpperCase()
        lastStatus = geminiResponse.status
        attemptErrors.push(`[${geminiModel}] ${errMsg}`)

        if (
          geminiResponse.status === 401 ||
          geminiResponse.status === 403 ||
          /api[_\s]?key|permission_denied|unauthenticated/i.test(errMsg)
        ) {
          lastCode = 'INVALID_GEMINI_KEY'
          break
        }

        const isTransient =
          geminiResponse.status === 429 ||
          geminiResponse.status === 404 ||
          geminiResponse.status >= 500 ||
          errStatusText === 'RESOURCE_EXHAUSTED' ||
          /high demand|unavailable|overloaded|quota/i.test(errMsg)

        lastCode = geminiResponse.status === 429 || errStatusText === 'RESOURCE_EXHAUSTED'
          ? 'GEMINI_RATE_LIMITED'
          : 'GEMINI_API_ERROR'

        if (!isTransient) break
        aiData = null
      } catch (fetchErr: any) {
        if (fetchErr?.name === 'AbortError') {
          lastStatus = 504
          lastCode = 'GEMINI_TIMEOUT'
          attemptErrors.push(`[${geminiModel}] Gemini Vision request timed out.`)
        } else {
          lastStatus = 502
          lastCode = 'GEMINI_NETWORK_ERROR'
          attemptErrors.push(`[${geminiModel}] ${fetchErr?.message || 'Failed to reach Gemini Vision API.'}`)
        }
        aiData = null
      } finally {
        clearTimeout(timeoutHandle)
      }
    }

    if (!aiData || !parsedAnalysis) {
      return jsonResponse(
        {
          success: false,
          code: lastCode,
          error: attemptErrors.join(' | ') || 'Gemini Vision did not return a valid response.',
        },
        lastStatus >= 400 ? lastStatus : 502
      )
    }

    const analysis = parsedAnalysis

    // Ensure Gemini never injects any numeric confidence score
    delete analysis.confidence
    delete analysis.confidence_score
    delete analysis.probability

    return jsonResponse({
      success: true,
      analysis,
      model: usedModel,
    })
  } catch (error: any) {
    console.error('disease_analyze error:', error)
    return jsonResponse(
      { success: false, code: 'INTERNAL_ERROR', error: error?.message || 'Image analysis failed.' },
      500
    )
  }
})
