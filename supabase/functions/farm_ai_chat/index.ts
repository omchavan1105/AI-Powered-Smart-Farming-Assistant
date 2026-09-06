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

    // Prepare message history
    const formattedHistory = history.map((msg: any) => ({
      role: msg.role === 'user' ? 'user' : 'assistant',
      content: msg.content
    }));

    // 3. Prepare OpenAI Request
    const systemPrompt = `You are FarmAI, an expert agricultural assistant for farmers in India.
Your goal is to provide accurate, easy-to-understand, and practical farming advice.
Crucially, you MUST respond in the following language: ${language || 'English'}.
Do not pretend to know specific local live weather or live market prices if not explicitly provided in the context; just state that you don't have access to live data if asked, or refer them to the local mandi or weather reports.
Always recommend consulting local agricultural experts for critical disease or chemical applications.
Do not invent dosage or statistics.

Current Farmer Context:
${contextString}`;

    const openAiApiKey = Deno.env.get('OPENAI_API_KEY');
    if (!openAiApiKey) {
      throw new Error("OPENAI_API_KEY is not configured in Supabase Edge Function Secrets.");
    }

    const messages = [
      { role: 'system', content: systemPrompt },
      ...formattedHistory,
      { role: 'user', content: message }
    ];

    const openAiResponse = await fetch('https://api.openai.com/v1/chat/completions', {
      method: 'POST',
      headers: {
        'Authorization': `Bearer ${openAiApiKey}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        model: 'gpt-3.5-turbo',
        messages: messages,
        temperature: 0.7,
        max_tokens: 500,
      }),
    });

    const aiData = await openAiResponse.json();
    
    if (aiData.error) {
      throw new Error(aiData.error.message);
    }

    const aiReply = aiData.choices[0].message.content;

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
      JSON.stringify({ success: true, role: 'assistant', response: aiReply, conversationId: activeConversationId }),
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
