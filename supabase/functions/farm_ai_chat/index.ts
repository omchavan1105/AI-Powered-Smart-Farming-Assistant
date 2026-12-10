import { serve } from "https://deno.land/std@0.168.0/http/server.ts"
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
}

serve(async (req) => {
  // Handle CORS preflight requests
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  try {
    const { message, conversationId, language } = await req.json()

    if (!message) {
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

    // 3. Prepare Gemini API Request
    const systemPrompt = `You are FarmAI, an expert agricultural assistant for farmers in India.
Your goal is to provide accurate, easy-to-understand, and practical farming advice.
Crucially, you MUST respond in the following language: ${targetLanguage}.
Do not pretend to know specific local live weather or live market prices if not explicitly provided in the context; just state that you don't have access to live data if asked, or refer them to the local mandi or weather reports.
Always recommend consulting local agricultural experts for critical disease or chemical applications.
Do not invent dosage or statistics.

Current Farmer Context:
${contextString}`;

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
      { role: 'user', parts: [{ text: message }] }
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

    return new Response(
      JSON.stringify({ success: true, role: 'assistant', response: aiReply, conversationId: activeConversationId, model: usedModel }),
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
