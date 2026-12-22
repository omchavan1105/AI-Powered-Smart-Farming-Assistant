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

serve(async (req) => {
  // Handle CORS preflight requests
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  try {
    const { message, conversationId, language, retrievedContext, citations } = await req.json()

    if (!message || !String(message).trim()) {
      throw new Error("Message is required");
    }

    // 1. Initialize Supabase Client using Auth Context
    const supabaseClient = createClient(
      Deno.env.get('SUPABASE_URL') ?? '',
      Deno.env.get('SUPABASE_ANON_KEY') ?? '',
      { global: { headers: { Authorization: req.headers.get('Authorization')! } } }
    )

    // Verify user securely
    const { data: { user }, error: authError } = await supabaseClient.auth.getUser()
    
    if (authError || !user) {
      return new Response(JSON.stringify({ success: false, error: "Unauthorized access" }), {
        headers: { ...corsHeaders, 'Content-Type': 'application/json' },
        status: 401,
      })
    }

    const farmerId = user.id;

    let activeConversationId = conversationId;

    // Ensure conversation exists in DB
    if (!activeConversationId) {
      const { data, error } = await supabaseClient
        .from('ai_conversations')
        .insert({ farmer_id: farmerId, title: message.substring(0, 30) + '...' })
        .select()
        .single();
        
      if (error) {
        throw new Error("Failed to create conversation");
      }
      activeConversationId = data.id;
    }

    // 2. Fetch Farmer Context
    let contextString = "Context unavailable.";
    
    const [profileRes, cropsRes, soilRes, historyRes] = await Promise.all([
      supabaseClient.from('farmer_profiles').select('*').eq('id', farmerId).single(),
      supabaseClient.from('farmer_crops').select('*').eq('farmer_id', farmerId).eq('status', 'active'),
      supabaseClient.from('soil_records').select('*').eq('farmer_id', farmerId).order('tested_at', { ascending: false }).limit(1).single(),
      supabaseClient.from('ai_messages').select('*').eq('conversation_id', activeConversationId).order('created_at', { ascending: true }).limit(20)
    ]);

    const profile = profileRes.data;
    const crops = cropsRes.data;
    const soil = soilRes.data;
    const history = historyRes.data || [];

    if (profile) {
      contextString = `Farmer Location: ${profile.village || 'Unknown'}, ${profile.district || 'Unknown'}, ${profile.state || 'Unknown'}. Farm size: ${profile.farm_size_acres || 'Unknown'} acres. Soil type: ${profile.soil_type || 'Unknown'}. Irrigation: ${profile.irrigation_type || 'Unknown'}.`;
      
      if (crops && crops.length > 0) {
        contextString += ` Active crops: ${crops.map((c: any) => c.crop_name).join(', ')}.`;
      }
      
      if (soil) {
        contextString += ` Latest soil test: pH ${soil.ph_level}, N: ${soil.nitrogen}, P: ${soil.phosphorus}, K: ${soil.potassium}.`;
      }
    }

    // Prepare message history (Gemini uses 'user' and 'model' roles)
    const formattedHistory = history.map((msg: any) => ({
      role: msg.role === 'user' ? 'user' : 'model',
      parts: [{ text: msg.content }]
    }));

    const languageNameMap: Record<string, string> = {
      en: 'English',
      hi: 'Hindi (हिंदी)',
      mr: 'Marathi (मराठी)'
    };
    const targetLanguage = languageNameMap[(language || 'en').toLowerCase()] || language || 'English';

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
      ? `\nVERIFIED AGRICULTURAL KNOWLEDGE (Retrieved Sources):\n${resolvedKnowledge}\n`
      : `\nVERIFIED AGRICULTURAL KNOWLEDGE: No exact knowledge-base document matched this specific query. Stay conservative, clearly state any uncertainty, and advise verification with a local KVK / agricultural officer.\n`;

    // 3. Prepare Gemini API Request
    const systemPrompt = `You are FarmAI, an expert agricultural assistant for farmers in India.
Your goal is to provide accurate, practical farming advice grounded strictly in retrieved knowledge and farmer context.
Crucially, you MUST respond in the following language: ${targetLanguage}.

GROUNDING & UNCERTAINTY RULES:
1. Prioritize facts from the VERIFIED AGRICULTURAL KNOWLEDGE section below and reference the matching citation ID (e.g. [KB-DIS-01]) when applicable.
2. Distinguish verified guidance from general tips or uncertainty. If information is outside verified knowledge or missing from Farmer Context, clearly say you are uncertain and recommend consulting the local Krishi Vigyan Kendra (KVK) or agricultural officer.
3. NEVER invent live weather, live mandi prices, statistics, government scheme amounts, or unverified chemical dosages.
4. Always prioritize farmer & pollinator safety before suggesting crop protection sprays.

Current Farmer Context:
${contextString}
${knowledgeSection}`;

    const geminiApiKey = Deno.env.get('GEMINI_API_KEY');
    if (!geminiApiKey) {
      throw new Error("GEMINI_API_KEY is not configured in Supabase Edge Function Secrets.");
    }

    const geminiModels = [
      'gemini-3.5-flash-lite',
      'gemini-3.1-flash-lite',
      'gemini-flash-lite-latest',
      'gemini-3.6-flash',
      'gemini-3.8-flash'
    ];
    const contents = [
      ...formattedHistory,
      { role: 'user', parts: [{ text: String(message).trim() }] }
    ];

    let aiData: any = null;
    let usedModel = '';
    const attemptErrors: string[] = [];

    for (const geminiModel of geminiModels) {
      const controller = new AbortController();
      const timeoutHandle = setTimeout(() => controller.abort(), 15000);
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
              },
            }),
          }
        );

        aiData = await geminiResponse.json();

        if (geminiResponse.ok && !aiData.error) {
          usedModel = geminiModel;
          break;
        }

        const errMsg = aiData?.error?.message || `Gemini API error (${geminiResponse.status})`;
        attemptErrors.push(`[${geminiModel}] ${errMsg}`);
        const isTransient = geminiResponse.status === 429 || geminiResponse.status === 404 || geminiResponse.status >= 500 || /high demand|unavailable|overloaded/i.test(errMsg);
        if (!isTransient) {
          throw new Error(`[${geminiModel}] ${errMsg}`);
        }
        aiData = null;
      } catch (fetchErr: any) {
        if (fetchErr?.name === 'AbortError') {
          attemptErrors.push(`[${geminiModel}] Gemini request timeout (15s)`);
          aiData = null;
        } else {
          throw fetchErr;
        }
      } finally {
        clearTimeout(timeoutHandle);
      }
    }

    if (!aiData) {
      throw new Error(attemptErrors.join(' | '));
    }

    const aiReply = aiData?.candidates?.[0]?.content?.parts
      ?.map((p: any) => p.text)
      .filter(Boolean)
      .join('')
      ?.trim();

    if (!aiReply) {
      throw new Error("Gemini API returned an empty response.");
    }

    // 4. Save to Database (ai_messages)
    // Save User Message
    await supabaseClient.from('ai_messages').insert({
      conversation_id: activeConversationId,
      role: 'user',
      content: message
    });

    // Save AI Message
    await supabaseClient.from('ai_messages').insert({
      conversation_id: activeConversationId,
      role: 'assistant',
      content: aiReply
    });

    const safeCitations = Array.isArray(citations) && citations.length > 0 ? citations.slice(0, 3) : autoServerCitations;
    const grounded = Boolean(resolvedKnowledge && safeCitations.length > 0);

    return new Response(
      JSON.stringify({
        success: true,
        role: 'assistant',
        response: aiReply,
        conversationId: activeConversationId,
        model: usedModel,
        grounded,
        citations: safeCitations
      }),
      { headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
    )
  } catch (error) {
    console.error("Error in farm_ai_chat:", error);
    return new Response(JSON.stringify({ success: false, error: error.message || "An internal error occurred" }), {
      headers: { ...corsHeaders, 'Content-Type': 'application/json' },
      status: 200, // Return 200 with success:false so client can handle it gracefully instead of crashing on network error
    })
  }
})
