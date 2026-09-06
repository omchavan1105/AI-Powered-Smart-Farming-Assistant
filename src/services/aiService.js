import { supabase } from '../lib/supabase';

export const aiService = {
  sendMessage: async (message, context) => {
    let { conversationId, farmerId, language } = context;

    try {
      const { data, error } = await supabase.functions.invoke('farm_ai_chat', {
        body: { 
          message, 
          conversationId, 
          language: language || 'en'
        }
      });

      if (error) {
        console.error("Edge function error:", error);
        throw error;
      }

      if (data && data.success === false) {
        throw new Error(data.error || "AI service failed to respond.");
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
    if (!farmerId) return [];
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
