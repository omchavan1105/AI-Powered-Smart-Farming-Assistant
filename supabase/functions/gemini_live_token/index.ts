import { serve } from "https://deno.land/std@0.168.0/http/server.ts"
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS',
}

const GEMINI_LIVE_MODEL = 'gemini-live-1'
const GEMINI_API_BASE = 'https://generativelanguage.googleapis.com/v1beta'
const TOKEN_TTL_MS = 30 * 60 * 1000 // 30 minutes max active token lifetime
const FETCH_TIMEOUT_MS = 20000

function jsonResponse(payload: Record<string, unknown>, status = 200) {
  return new Response(JSON.stringify(payload), {
    headers: { ...corsHeaders, 'Content-Type': 'application/json' },
    status,
  })
}

async function fetchGeminiWithTimeout(
  url: string,
  geminiApiKey: string,
  bodyPayload: Record<string, unknown>
) {
  const controller = new AbortController()
  const timeoutHandle = setTimeout(() => controller.abort(), FETCH_TIMEOUT_MS)
  try {
    const res = await fetch(url, {
      method: 'POST',
      headers: {
        'x-goog-api-key': geminiApiKey,
        'Content-Type': 'application/json',
      },
      signal: controller.signal,
      body: JSON.stringify(bodyPayload),
    })
    const parsed = await res.json().catch(() => null)
    return { res, parsed }
  } finally {
    clearTimeout(timeoutHandle)
  }
}

function classifyGeminiHttpError(status: number, parsed: any, fallbackMessage: string) {
  const errMsg = parsed?.error?.message || `${fallbackMessage} (HTTP ${status})`
  const errStatusText = String(parsed?.error?.status || '').toUpperCase()

  if (
    status === 401 ||
    status === 403 ||
    /api[_\s]?key|permission_denied|unauthenticated/i.test(errMsg)
  ) {
    return { code: 'INVALID_GEMINI_KEY', status: 502, message: errMsg }
  }
  if (
    status === 429 ||
    errStatusText === 'RESOURCE_EXHAUSTED' ||
    /quota|rate\s?limit|too many requests/i.test(errMsg)
  ) {
    return { code: 'GEMINI_RATE_LIMITED', status: 429, message: errMsg }
  }
  return { code: 'GEMINI_LIVE_TOKEN_ERROR', status: status >= 400 ? status : 502, message: errMsg }
}

serve(async (req) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  try {
    let body: Record<string, unknown> = {}
    try {
      body = (await req.json()) || {}
    } catch {
      body = {}
    }

    const authHeader = req.headers.get('Authorization')
    if (!authHeader) {
      return jsonResponse(
        { success: false, code: 'UNAUTHORIZED', error: 'Authorization header is required. Please sign in.' },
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

    const geminiApiKey = Deno.env.get('GEMINI_API_KEY')?.trim()
    if (!geminiApiKey) {
      return jsonResponse(
        {
          success: false,
          code: 'MISSING_GEMINI_KEY',
          error: 'GEMINI_API_KEY is not configured in Supabase Edge Function Secrets.',
        },
        503
      )
    }

    const farmerId = user.id
    const requestedConvId = typeof body?.conversationId === 'string' && body.conversationId.trim()
      ? body.conversationId.trim()
      : null
    const appLanguage = String(body?.language || 'en').toLowerCase()
    const transportMode = body?.transportMode === 'bidi_websocket' ? 'bidi_websocket' : 'live_interactions'

    // Validate ownership if an existing conversationId is passed
    let activeConversationId: string | null = null
    if (requestedConvId) {
      const { data: existingConv } = await supabaseClient
        .from('ai_conversations')
        .select('id')
        .eq('id', requestedConvId)
        .eq('farmer_id', farmerId)
        .maybeSingle()

      if (existingConv?.id) {
        activeConversationId = existingConv.id
      }
    }

    // Fetch farmer profile, active crops, soil test, market records, and recent turns in parallel
    const [profileRes, cropsRes, soilRes, marketSyncRes, marketRowsRes, historyRes] = await Promise.all([
      supabaseClient.from('farmer_profiles').select('*').eq('id', farmerId).maybeSingle(),
      supabaseClient.from('farmer_crops').select('*').eq('farmer_id', farmerId).eq('status', 'active'),
      supabaseClient.from('soil_records').select('*').eq('farmer_id', farmerId).order('tested_at', { ascending: false }).limit(1).maybeSingle(),
      supabaseClient.from('market_sync_status').select('status, latest_arrival_date, source').eq('id', 'agmarknet_daily').maybeSingle(),
      supabaseClient.from('market_price_history').select('state, district, market, commodity, variety, arrival_date, min_price, max_price, modal_price, price_unit').order('arrival_date', { ascending: false }).limit(60),
      activeConversationId
        ? supabaseClient.from('ai_messages').select('role, content').eq('conversation_id', activeConversationId).order('created_at', { ascending: true }).limit(8)
        : Promise.resolve({ data: [] }),
    ])

    const profile = profileRes.data
    const crops = cropsRes.data || []
    const soil = soilRes.data
    const marketSync = marketSyncRes.data
    const marketRows = marketRowsRes.data || []
    const recentHistory = (historyRes as any)?.data || []

    const contextParts: string[] = []
    if (profile) {
      const loc = [profile.village, profile.district, profile.state].filter(Boolean).join(', ')
      if (loc) contextParts.push(`Location: ${loc}`)
      if (profile.farm_size_acres != null) contextParts.push(`Farm size: ${profile.farm_size_acres} acres`)
      if (profile.soil_type) contextParts.push(`Soil type: ${profile.soil_type}`)
      if (profile.irrigation_type) contextParts.push(`Irrigation: ${profile.irrigation_type}`)
    }
    if (crops.length > 0) {
      contextParts.push(`Active crops: ${crops.map((c: any) => `${c.crop_name}${c.season ? ` (${c.season})` : ''}`).join(', ')}`)
    }
    if (soil) {
      contextParts.push(`Latest soil test: pH ${soil.ph_level}, N: ${soil.nitrogen}, P: ${soil.phosphorus}, K: ${soil.potassium}, Moisture: ${soil.moisture_level}%`)
    }
    const contextString = contextParts.length > 0
      ? contextParts.join(' | ')
      : 'No saved farm profile details yet.'

    const farmerStateLow = String(profile?.state || '').trim().toLowerCase()
    const farmerDistrictLow = String(profile?.district || '').trim().toLowerCase()
    const activeCropLow = crops.map((c: any) => String(c.crop_name || '').trim().toLowerCase()).filter(Boolean)

    let marketSnippet = 'No stored verified AGMARKNET market arrivals currently available in the database.'
    if (marketRows.length > 0) {
      const ranked = [...marketRows].sort((a: any, b: any) => {
        const aScore =
          (activeCropLow.some((c) => String(a.commodity || '').toLowerCase().includes(c)) ? 5 : 0) +
          (farmerDistrictLow && String(a.district || '').toLowerCase() === farmerDistrictLow ? 4 : 0) +
          (farmerStateLow && String(a.state || '').toLowerCase() === farmerStateLow ? 2 : 0)
        const bScore =
          (activeCropLow.some((c) => String(b.commodity || '').toLowerCase().includes(c)) ? 5 : 0) +
          (farmerDistrictLow && String(b.district || '').toLowerCase() === farmerDistrictLow ? 4 : 0) +
          (farmerStateLow && String(b.state || '').toLowerCase() === farmerStateLow ? 2 : 0)
        if (bScore !== aScore) return bScore - aScore
        return String(b.arrival_date).localeCompare(String(a.arrival_date))
      })

      marketSnippet = ranked
        .slice(0, 8)
        .map(
          (r: any) =>
            `${r.commodity} (${r.variety}) at ${r.market}, ${r.district}, ${r.state} on ${r.arrival_date}: Modal ₹${r.modal_price} ${r.price_unit} (Min ₹${r.min_price} - Max ₹${r.max_price})`
        )
        .join('; ')
    }

    const recentContextText = recentHistory.length > 0
      ? `\nRECENT TEXT CHAT SUMMARY:\n${recentHistory
          .map((m: any) => `${m.role === 'user' ? 'Farmer' : 'FarmAI'}: ${String(m.content || '').slice(0, 220)}`)
          .join('\n')}`
      : ''

    const bcp47FallbackMap: Record<string, string> = {
      hi: 'hi-IN',
      mr: 'mr-IN',
      en: 'en-IN',
    }
    const defaultBcp47 = bcp47FallbackMap[appLanguage] || 'en-IN'
    const defaultLanguageLabel =
      appLanguage === 'mr' ? 'Marathi (मराठी)' : appLanguage === 'hi' ? 'Hindi (हिंदी)' : 'English'

    const voiceSystemPrompt = `You are FarmAI Live inside KrishiSetu, a warm, knowledgeable real-time voice agricultural copilot for Indian farmers.

LANGUAGE & VOICE RULES:
1. Automatic Language Detection: Always listen closely and respond naturally in the SAME language or dialect the farmer speaks — including Hindi (हिंदी), Marathi (मराठी), English, Hinglish, Marathi-English, Gujarati, Punjabi, Tamil, Telugu, Kannada, or Bengali. Only fall back to ${defaultLanguageLabel} for your opening greeting or when the spoken language is unclear.
2. Natural Spoken Style: Speak clearly in concise, everyday conversational sentences (typically 2 to 4 crisp sentences per turn unless asked for step-by-step guidance). Never read markdown symbols like asterisks, hashtags, bullet syntax, or long URLs out loud.
3. Natural Interruption Awareness: If the farmer interrupts mid-sentence, stop repeating prior points and answer their new question immediately.
4. Honest Grounding & Safety: Never invent live weather measurements, unseen lab values, or unverified chemical pesticide dosages. For mandi/market prices, cite ONLY the verified AGMARKNET records below with exact market name, modal price, unit, and arrival date, or honestly say verified current price data is not stored yet. For chemical sprays or acute crop emergencies, advise confirming exact dosage with the nearest Krishi Vigyan Kendra (KVK) or agricultural officer.

AUTHENTICATED FARMER CONTEXT:
${contextString}

VERIFIED AGMARKNET MARKET RECORDS (${marketSync?.source || 'AGMARKNET / data.gov.in'}, Latest: ${marketSync?.latest_arrival_date || 'N/A'}):
${marketSnippet}${recentContextText}`

    const expiresAtIso = new Date(Date.now() + TOKEN_TTL_MS).toISOString()

    if (transportMode === 'bidi_websocket') {
      const bidiPayload = {
        uses: 1,
        expireTime: expiresAtIso,
        newSessionExpireTime: new Date(Date.now() + 2 * 60 * 1000).toISOString(),
        bidiGenerateContentSetup: {
          model: `models/${GEMINI_LIVE_MODEL}`,
          generationConfig: {
            responseModalities: ['AUDIO'],
            speechConfig: {
              voiceConfig: {
                prebuiltVoiceConfig: {
                  voiceName: 'Fola',
                },
              },
            },
          },
          systemInstruction: {
            parts: [{ text: voiceSystemPrompt }],
          },
          inputAudioTranscription: {},
          outputAudioTranscription: {},
        },
      }

      const { res, parsed } = await fetchGeminiWithTimeout(
        `${GEMINI_API_BASE}/auth_tokens`,
        geminiApiKey,
        bidiPayload
      )

      if (!res.ok || !parsed?.name) {
        const info = classifyGeminiHttpError(res.status, parsed, 'Failed to mint Bidi ephemeral token')
        return jsonResponse({ success: false, code: info.code, error: info.message }, info.status)
      }

      const tokenName = String(parsed.name)
      return jsonResponse({
        success: true,
        mode: 'bidi_websocket',
        apiVersion: 'v1beta',
        model: GEMINI_LIVE_MODEL,
        authToken: tokenName,
        wsUrl: `wss://generativelanguage.googleapis.com/ws/google.ai.generativelanguage.v1beta.GenerativeService.BidiGenerateContentConstrained?access_token=${encodeURIComponent(tokenName)}`,
        expiresAt: parsed.expireTime || expiresAtIso,
        conversationId: activeConversationId,
        contextSummary: contextString,
      })
    }

    // Primary path: Official v1beta Live Interactions API (`gemini-live-1`, store: false) + interaction-scoped auth_token
    const interactionPayloadPrimary = {
      model: GEMINI_LIVE_MODEL,
      store: false,
      system_instruction: voiceSystemPrompt,
      tools: [{ type: 'google_search' }],
      generation_config: {
        thinking_level: 'minimal',
        speech_config: [{ voice: 'Fola' }],
      },
    }

    let createRes = await fetchGeminiWithTimeout(
      `${GEMINI_API_BASE}/interactions`,
      geminiApiKey,
      interactionPayloadPrimary
    )

    // Retry cleanly without google_search / omitted speech language if an account or schema variant rejects optional fields
    if (!createRes.res.ok && createRes.res.status === 400) {
      createRes = await fetchGeminiWithTimeout(
        `${GEMINI_API_BASE}/interactions`,
        geminiApiKey,
        {
          model: GEMINI_LIVE_MODEL,
          store: false,
          system_instruction: voiceSystemPrompt,
          generation_config: {
            thinking_level: 'minimal',
            speech_config: [{ voice: 'Fola', language: defaultBcp47 }],
          },
        }
      )
    }

    if (!createRes.res.ok || !createRes.parsed?.id) {
      const info = classifyGeminiHttpError(
        createRes.res.status,
        createRes.parsed,
        'Failed to create Gemini Live interaction'
      )
      return jsonResponse({ success: false, code: info.code, error: info.message }, info.status)
    }

    const interactionId = String(createRes.parsed.id)
    const tokenRes = await fetchGeminiWithTimeout(
      `${GEMINI_API_BASE}/interactions/${encodeURIComponent(interactionId)}/auth_tokens`,
      geminiApiKey,
      { expire_time: expiresAtIso }
    )

    if (!tokenRes.res.ok || !tokenRes.parsed?.auth_token) {
      const info = classifyGeminiHttpError(
        tokenRes.res.status,
        tokenRes.parsed,
        'Failed to mint interaction ephemeral auth token'
      )
      return jsonResponse({ success: false, code: info.code, error: info.message }, info.status)
    }

    return jsonResponse({
      success: true,
      mode: 'live_interactions',
      apiVersion: 'v1beta',
      model: GEMINI_LIVE_MODEL,
      interactionId,
      authToken: String(tokenRes.parsed.auth_token),
      expiresAt: tokenRes.parsed.expires_at || expiresAtIso,
      conversationId: activeConversationId,
      contextSummary: contextString,
    })
  } catch (error: any) {
    if (error?.name === 'AbortError') {
      return jsonResponse(
        {
          success: false,
          code: 'GEMINI_TIMEOUT',
          error: 'Timed out while provisioning Gemini Live voice session.',
        },
        504
      )
    }
    console.error('Error in gemini_live_token:', error)
    return jsonResponse(
      {
        success: false,
        code: 'INTERNAL_ERROR',
        error: error?.message || 'Internal error provisioning Gemini Live voice session.',
      },
      500
    )
  }
})
