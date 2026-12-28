import { serve } from "https://deno.land/std@0.168.0/http/server.ts"
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
}

const SERVER_FALLBACK_KB = [
  { id: 'KB-DIS-01', kw: ['early blight', 'alternaria', 'target', 'लवकर करपा', 'करपा'], text: '[KB-DIS-01 ICAR-IIHR/MPKV]: Alternaria solani causes dark brown target-board concentric rings on older lower leaves. Remove infected lower leaves, use drip irrigation, avoid overhead spray, consult KVK before fungicide use.' },
  { id: 'KB-DIS-02', kw: ['late blight', 'phytophthora', 'white mold', 'उशिरा करपा', 'पांढरी बुरशी'], text: '[KB-DIS-02 ICAR-CPRI]: Phytophthora infestans thrives in cool humid >80% RH weather with water-soaked lesions and morning white underside mold. Avoid wet-field handling, improve drainage, seek KVK fungicide advice.' },
  { id: 'KB-SOIL-01', kw: ['ph', 'acidic', 'alkaline', 'lime', 'gypsum', 'माती', 'सामू'], text: '[KB-SOIL-01 ICAR-IISS]: Optimal soil pH is 6.0-7.5. Below 5.5 use agricultural lime per buffer pH; above 8.2 use gypsum + FYM + drainage.' },
  { id: 'KB-IRR-01', kw: ['drip', 'irrigation', 'waterlogging', 'ठिबक', 'सिंचन', 'पाणी'], text: '[KB-IRR-01 ICAR-NCID]: Drip irrigation saves 40-60% water and lowers foliar blight; avoid standing water >24 hours and skip irrigation when heavy rain is forecast.' },
  { id: 'KB-FERT-01', kw: ['npk', 'urea', 'dap', 'fertilizer', 'खत', 'युरिया'], text: '[KB-FERT-01 ICAR]: Apply full P/K as basal dose and split Urea N in 2-3 stages based on Soil Health Card; excess nitrogen attracts pests/blight.' },
  { id: 'KB-WTH-01', kw: ['wind', 'spray', 'rain', 'फवारणी', 'वारा', 'पाऊस'], text: '[KB-WTH-01 IMD GKMS]: Avoid spraying when wind >15-20 km/h or rain is expected within 4-6 hours; spray calm early morning or evening.' }
];

function jsonResponse(payload: Record<string, unknown>, status = 200) {
  return new Response(JSON.stringify(payload), {
    headers: { ...corsHeaders, 'Content-Type': 'application/json' },
    status,
  })
}

function buildGeminiContents(history: any[], currentUserMessage: string) {
  const contents: Array<{ role: 'user' | 'model'; parts: Array<{ text: string }> }> = []

  for (const msg of history || []) {
    const text = typeof msg?.content === 'string' ? msg.content.trim() : ''
    if (!text) continue
    const role: 'user' | 'model' = msg.role === 'user' ? 'user' : 'model'

    // Gemini expects alternating roles; merge if consecutive same-role entries exist
    const last = contents[contents.length - 1]
    if (last && last.role === role) {
      last.parts.push({ text })
    } else if (contents.length === 0 && role === 'model') {
      // Skip orphaned leading model message
      continue
    } else {
      contents.push({ role, parts: [{ text }] })
    }
  }

  const last = contents[contents.length - 1]
  if (last && last.role === 'user') {
    last.parts.push({ text: currentUserMessage })
  } else {
    contents.push({ role: 'user', parts: [{ text: currentUserMessage }] })
  }

  return contents
}

serve(async (req) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  try {
    let body: any
    try {
      body = await req.json()
    } catch {
      return jsonResponse({ success: false, code: 'INVALID_JSON', error: 'Invalid JSON request body.' }, 400)
    }

    const { message, conversationId, language, retrievedContext, citations } = body || {}
    const cleanMessage = typeof message === 'string' ? message.trim() : ''

    if (!cleanMessage) {
      return jsonResponse({ success: false, code: 'MESSAGE_REQUIRED', error: 'Message is required.' }, 400)
    }

    const authHeader = req.headers.get('Authorization')
    if (!authHeader) {
      return jsonResponse(
        { success: false, code: 'UNAUTHORIZED', error: 'Authorization header is required. Please sign in.' },
        401
      )
    }

    // 1. Initialize Supabase Client using caller's Auth Context (enforces RLS)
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

    const farmerId = user.id

    // 2. Ensure conversation exists and belongs to the authenticated farmer
    let activeConversationId: string | null = typeof conversationId === 'string' && conversationId.trim()
      ? conversationId.trim()
      : null

    if (activeConversationId) {
      const { data: existingConv } = await supabaseClient
        .from('ai_conversations')
        .select('id')
        .eq('id', activeConversationId)
        .eq('farmer_id', farmerId)
        .maybeSingle()

      if (!existingConv) {
        activeConversationId = null
      }
    }

    if (!activeConversationId) {
      const title = cleanMessage.length > 48 ? `${cleanMessage.slice(0, 48)}...` : cleanMessage
      const { data: createdConv, error: convError } = await supabaseClient
        .from('ai_conversations')
        .insert({ farmer_id: farmerId, title })
        .select('id')
        .single()

      if (convError || !createdConv?.id) {
        throw new Error(`Failed to create conversation: ${convError?.message || 'Database error'}`)
      }
      activeConversationId = createdConv.id
    }

    // 3. Fetch Farmer Profile, Active Crops, Soil Test & Conversation History in parallel
    const [profileRes, cropsRes, soilRes, historyRes, syncStatusRes, marketHistoryRes] = await Promise.all([
      supabaseClient.from('farmer_profiles').select('*').eq('id', farmerId).maybeSingle(),
      supabaseClient.from('farmer_crops').select('*').eq('farmer_id', farmerId).eq('status', 'active'),
      supabaseClient.from('soil_records').select('*').eq('farmer_id', farmerId).order('tested_at', { ascending: false }).limit(1).maybeSingle(),
      supabaseClient.from('ai_messages').select('role, content').eq('conversation_id', activeConversationId).order('created_at', { ascending: true }).limit(20),
      supabaseClient.from('market_sync_status').select('status, last_successful_at, latest_arrival_date, source').eq('id', 'agmarknet_daily').maybeSingle(),
      supabaseClient.from('market_price_history').select('state, district, market, commodity, variety, grade, arrival_date, min_price, max_price, modal_price, price_unit, source').order('arrival_date', { ascending: false }).limit(150)
    ])

    const profile = profileRes.data
    const crops = cropsRes.data || []
    const soil = soilRes.data
    const history = historyRes.data || []
    const marketSyncStatus = syncStatusRes.data
    const rawMarketRows = marketHistoryRes.data || []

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

    // Build verified AGMARKNET market summary for Market / Mandi / Bajarbhav queries
    const lowerMessage = cleanMessage.toLowerCase()
    const farmerStateLower = String(profile?.state || '').trim().toLowerCase()
    const farmerDistrictLower = String(profile?.district || '').trim().toLowerCase()
    const activeCropNames = crops.map((c: any) => String(c.crop_name || '').trim().toLowerCase()).filter(Boolean)

    let marketKnowledgeSection = ''
    if (rawMarketRows.length === 0) {
      marketKnowledgeSection = `\nVERIFIED AGMARKNET MARKET RECORDS:\nNo verified mandi records are currently stored in the database (sync status: ${marketSyncStatus?.status || 'never_synced'}). If the user asks about mandi/market prices, clearly state that current verified AGMARKNET market data is unavailable right now and never invent prices.\n`
    } else {
      // Prioritize rows matching query terms, farmer state/district, or active crops
      const scoredRows = rawMarketRows.map((row: any) => {
        const com = String(row.commodity || '').toLowerCase()
        const mkt = String(row.market || '').toLowerCase()
        const dist = String(row.district || '').toLowerCase()
        const st = String(row.state || '').toLowerCase()
        let score = 0
        if (com && lowerMessage.includes(com)) score += 10
        if (mkt && lowerMessage.includes(mkt)) score += 8
        if (dist && lowerMessage.includes(dist)) score += 6
        if (activeCropNames.some((c) => com.includes(c) || c.includes(com))) score += 5
        if (farmerDistrictLower && dist === farmerDistrictLower) score += 4
        if (farmerStateLower && st === farmerStateLower) score += 2
        return { row, score }
      })

      scoredRows.sort((a: any, b: any) => {
        if (b.score !== a.score) return b.score - a.score
        return String(b.row.arrival_date).localeCompare(String(a.row.arrival_date))
      })

      // Group top relevant series to include genuine historical deltas when available
      const seriesMap = new Map<string, any[]>()
      for (const { row } of scoredRows) {
        const key = `${row.commodity}||${row.variety}||${row.market}||${row.price_unit}`
        if (!seriesMap.has(key)) {
          if (seriesMap.size >= 18) continue
          seriesMap.set(key, [])
        }
        seriesMap.get(key)!.push(row)
      }

      const marketLines: string[] = []
      for (const rowsForSeries of seriesMap.values()) {
        rowsForSeries.sort((a, b) => String(b.arrival_date).localeCompare(String(a.arrival_date)))
        const latest = rowsForSeries[0]
        const prev = rowsForSeries.find((r) => r.arrival_date !== latest.arrival_date) || null
        let trendNote = 'single recorded date (no prior arrival history yet)'
        if (prev && Number(prev.modal_price) > 0) {
          const delta = Number(latest.modal_price) - Number(prev.modal_price)
          const pct = Math.round((delta / Number(prev.modal_price)) * 1000) / 10
          trendNote = `prior ${prev.arrival_date}: ₹${prev.modal_price} (${delta >= 0 ? '+' : ''}₹${delta}, ${pct >= 0 ? '+' : ''}${pct}%)`
        }
        marketLines.push(
          `- ${latest.commodity} (${latest.variety}) @ ${latest.market}, ${latest.district}, ${latest.state} | Date: ${latest.arrival_date} | Modal: ₹${latest.modal_price} (${latest.price_unit}), Min-Max: ₹${latest.min_price}-₹${latest.max_price} | History: ${trendNote}`
        )
      }

      marketKnowledgeSection = `\nVERIFIED AGMARKNET MARKET RECORDS (Source: ${marketSyncStatus?.source || 'AGMARKNET / data.gov.in'}, Latest Stored Date: ${marketSyncStatus?.latest_arrival_date || rawMarketRows[0].arrival_date}):\n${marketLines.join('\n')}\n`
    }

    const languageNameMap: Record<string, string> = {
      en: 'English',
      hi: 'Hindi (हिंदी)',
      mr: 'Marathi (मराठी)'
    }
    const targetLanguage = languageNameMap[String(language || 'en').toLowerCase()] || language || 'English'

    let resolvedKnowledge = retrievedContext && String(retrievedContext).trim() ? String(retrievedContext).trim() : '';
    const autoServerCitations: any[] = [];
    if (!resolvedKnowledge) {
      const qLow = String(message).toLowerCase();
      const matched = SERVER_FALLBACK_KB.filter(k => k.kw.some(w => qLow.includes(w))).slice(0, 3);
      if (matched.length > 0) {
        resolvedKnowledge = matched.map(m => m.text).join('\n');
        matched.forEach(m => autoServerCitations.push({ id: m.id, title: m.id, source: 'Server ICAR/IMD KB' }));
      }
    }

    const knowledgeSection = resolvedKnowledge
      ? `\nREFERENCE AGRICULTURAL NOTES (Use and cite matching [KB-...] IDs when relevant to the user's agricultural question):\n${resolvedKnowledge}\n`
      : ''

    // 4. Verify GEMINI_API_KEY & call Official Google Gemini v1beta generateContent API
    const geminiApiKey = Deno.env.get('GEMINI_API_KEY')?.trim()
    if (!geminiApiKey) {
      return jsonResponse(
        {
          success: false,
          code: 'MISSING_GEMINI_KEY',
          error: 'GEMINI_API_KEY is not configured in Supabase Edge Function Secrets.'
        },
        503
      )
    }

    const configuredModel = Deno.env.get('GEMINI_MODEL')?.trim()
    const geminiModels = configuredModel
      ? [configuredModel]
      : [
          'gemini-3.5-flash-lite',
          'gemini-3.1-flash-lite',
          'gemini-flash-lite-latest',
          'gemini-3.6-flash',
          'gemini-3.8-flash'
        ]

    const systemPrompt = `You are FarmAI, a helpful, knowledgeable, and natural conversational AI assistant inside KrishiSetu for Indian farmers.

CORE CAPABILITIES & BEHAVIOR:
1. Language: Respond in ${targetLanguage} by default. If the user writes clearly in Marathi, Hindi, or English, reply naturally in that language.
2. Scope: Answer BOTH agriculture-related questions (crops, seeds, soil, irrigation, pests, diseases, planning, post-harvest) AND general questions (everyday topics, explanations, calculations, general knowledge, weather concepts, government procedures, conversational follow-ups) thoroughly, clearly, and naturally.
3. Conversation & Follow-ups: Maintain full continuity with the prior conversation history. Answer follow-up questions directly using earlier context without repeating everything from scratch.
4. Farmer Context: Use the authenticated farmer's saved profile below when relevant to the question (e.g., crop choice, sowing timing, soil, irrigation, or nearby mandis in their state/district). Do not force farm details into unrelated general questions.
5. Honesty, Market Prices & Safety: Never fabricate live weather readings, live mandi prices, or unverified chemical pesticide dosages. For market/mandi price questions, use ONLY the VERIFIED AGMARKNET MARKET RECORDS block below: always mention the exact Arrival Date, Market/District, Variety, Modal/Min/Max price and unit (₹/Quintal), compare mandis and explain trends only when comparable historical records exist, and explicitly tell the farmer when data for their crop, mandi, or today's date is unavailable. For high-risk chemical sprays or critical crop emergencies, advise verifying exact label dosage with the local Krishi Vigyan Kendra (KVK) or agriculture officer and prioritizing pollinator safety.

Authenticated Farmer Context:
${contextString}
${marketKnowledgeSection}${knowledgeSection}`

    const contents = buildGeminiContents(history, cleanMessage)

    let aiData: any = null
    let usedModel = ''
    let lastStatus = 502
    let lastCode = 'GEMINI_API_ERROR'
    const attemptErrors: string[] = []

    for (const geminiModel of geminiModels) {
      const controller = new AbortController()
      const timeoutHandle = setTimeout(() => controller.abort(), 20000)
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
              systemInstruction: {
                parts: [{ text: systemPrompt }]
              },
              contents,
              generationConfig: {
                maxOutputTokens: 1500,
                temperature: 0.7,
              },
            }),
          }
        )

        const parsed = await geminiResponse.json().catch(() => null)

        if (geminiResponse.ok && parsed && !parsed.error) {
          aiData = parsed
          usedModel = geminiModel
          break
        }

        const errMsg = parsed?.error?.message || `Gemini API error (HTTP ${geminiResponse.status})`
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

        if (geminiResponse.status === 429 || errStatusText === 'RESOURCE_EXHAUSTED') {
          lastCode = 'GEMINI_RATE_LIMITED'
        } else {
          lastCode = 'GEMINI_API_ERROR'
        }

        if (!isTransient) {
          break
        }
        aiData = null
      } catch (fetchErr: any) {
        if (fetchErr?.name === 'AbortError') {
          lastStatus = 504
          lastCode = 'GEMINI_TIMEOUT'
          attemptErrors.push(`[${geminiModel}] Gemini request timed out after 20s.`)
        } else {
          lastStatus = 502
          lastCode = 'GEMINI_NETWORK_ERROR'
          attemptErrors.push(`[${geminiModel}] ${fetchErr?.message || 'Failed to reach Gemini API.'}`)
        }
        aiData = null
      } finally {
        clearTimeout(timeoutHandle)
      }
    }

    if (!aiData) {
      return jsonResponse(
        {
          success: false,
          code: lastCode,
          error: attemptErrors.join(' | ') || 'Gemini API did not return a valid response.'
        },
        lastStatus >= 400 ? lastStatus : 502
      )
    }

    const aiReply = aiData?.candidates?.[0]?.content?.parts
      ?.map((p: any) => p.text)
      .filter(Boolean)
      .join('')
      ?.trim()

    if (!aiReply) {
      const finishReason = aiData?.candidates?.[0]?.finishReason || 'UNKNOWN'
      return jsonResponse(
        {
          success: false,
          code: 'EMPTY_AI_RESPONSE',
          error: `Gemini API returned an empty response (finishReason: ${finishReason}).`
        },
        502
      )
    }

    // 5. Persist conversation messages under farmer's RLS
    const { error: userMsgErr } = await supabaseClient.from('ai_messages').insert({
      conversation_id: activeConversationId,
      role: 'user',
      content: cleanMessage
    })
    if (userMsgErr) {
      console.error('Failed to persist user message:', userMsgErr)
    }

    const { error: aiMsgErr } = await supabaseClient.from('ai_messages').insert({
      conversation_id: activeConversationId,
      role: 'assistant',
      content: aiReply
    })
    if (aiMsgErr) {
      console.error('Failed to persist assistant message:', aiMsgErr)
    }

    const safeCitations = Array.isArray(citations) && citations.length > 0 ? citations.slice(0, 3) : autoServerCitations
    const grounded = Boolean(resolvedKnowledge && safeCitations.length > 0)

    return jsonResponse({
      success: true,
      role: 'assistant',
      response: aiReply,
      conversationId: activeConversationId,
      model: usedModel,
      grounded,
      citations: safeCitations
    })
  } catch (error: any) {
    console.error('Error in farm_ai_chat:', error)
    return jsonResponse(
      {
        success: false,
        code: 'INTERNAL_ERROR',
        error: error?.message || 'An internal error occurred in farm_ai_chat.'
      },
      500
    )
  }
})
