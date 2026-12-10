import { supabase } from '../lib/supabase';

const DEMO_UNAVAILABLE_MSG = {
  en: 'Live FarmAI requires a signed-in Supabase account. You are currently in Quick Demo mode — please sign out and sign in with an email account to chat with FarmAI.',
  hi: 'लाइव FarmAI के लिए ईमेल खाते से लॉगिन आवश्यक है। आप अभी डेमो मोड में हैं — कृपया साइन आउट करके अपने ईमेल खाते से लॉग इन करें।',
  mr: 'लाइव्ह FarmAI वापरण्यासाठी ईमेल खात्याने लॉगिन आवश्यक आहे. तुम्ही सध्या डेमो मोडमध्ये आहात — कृपया साइन आउट करून ईमेल खात्याने लॉग इन करा.'
};

export const aiService = {
  sendMessage: async (message, context = {}) => {
    const { conversationId, farmerId, language = 'en' } = context;

    if (farmerId === 'demo-farmer-001') {
      throw new Error(DEMO_UNAVAILABLE_MSG[language] || DEMO_UNAVAILABLE_MSG.en);
    }

    const { data: sessionData } = await supabase.auth.getSession();
    if (!sessionData?.session?.access_token) {
      throw new Error(DEMO_UNAVAILABLE_MSG[language] || DEMO_UNAVAILABLE_MSG.en);
    }

    try {
      const { data, error } = await supabase.functions.invoke('farm_ai_chat', {
        body: { 
          message, 
          conversationId, 
          language: language || 'en'
        }
      });

      if (error) {
        console.error("FarmAI invocation error:", error);
        throw new Error('Unable to reach FarmAI right now. Please try again in a moment.');
      }

      if (data && data.success === false) {
        throw new Error('FarmAI is temporarily busy. Please try again in a moment.');
      }

      return {
        role: data.role || 'assistant',
        content: data.response || data.content,
        conversationId: data.conversationId || conversationId,
        isOnlineAI: true
      };
    } catch (edgeErr) {
      console.error("Failed to fetch response from AI:", edgeErr);
      throw edgeErr;
    }
  },

  getConversationHistory: async (conversationId) => {
    if (!conversationId) return [];
    try {
      const { data, error } = await supabase
        .from('ai_messages')
        .select('*')
        .eq('conversation_id', conversationId)
        .order('created_at', { ascending: true });
        
      if (error) throw error;
      return data || [];
    } catch (err) {
      console.error("Error fetching history:", err);
      return [];
    }
  },
  
  getRecentConversations: async (farmerId) => {
    if (!farmerId || farmerId === 'demo-farmer-001') return [];
    try {
      const { data, error } = await supabase
        .from('ai_conversations')
        .select('*')
        .eq('farmer_id', farmerId)
        .order('created_at', { ascending: false })
        .limit(10);
        
      if (error) throw error;
      return data || [];
    } catch (err) {
      console.error("Error fetching conversations:", err);
      return [];
    }
  }
};
