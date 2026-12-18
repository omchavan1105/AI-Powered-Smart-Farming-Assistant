import { supabase } from '../lib/supabase';
import { retrieveAgriKnowledge } from './ragService';
import { formatSafeChatError, extractInvokeErrorPayload } from './aiErrorHelper';

const DEMO_UNAVAILABLE_MSG = {
  en: 'Live FarmAI requires a signed-in Supabase account. You are currently in Quick Demo mode — please sign out and sign in with an email account to chat with FarmAI.',
  hi: 'लाइव FarmAI के लिए ईमेल खाते से लॉगिन आवश्यक है। आप अभी डेमो मोड में हैं — कृपया साइन आउट करके अपने ईमेल खाते से लॉग इन करें।',
  mr: 'लाइव्ह FarmAI वापरण्यासाठी ईमेल खात्याने लॉगिन आवश्यक आहे. तुम्ही सध्या डेमो मोडमध्ये आहात — कृपया साइन आउट करून ईमेल खात्याने लॉग इन करा.'
};

const CHAT_TIMEOUT_MS = 30000;

export { formatSafeChatError };

export const aiService = {
  sendMessage: async (message, context = {}) => {
    const { conversationId, farmerId, language = 'en' } = context;

    if (!message || !String(message).trim()) {
      throw new Error('Please enter a message before sending.');
    }

    if (farmerId === 'demo-farmer-001') {
      throw new Error(DEMO_UNAVAILABLE_MSG[language] || DEMO_UNAVAILABLE_MSG.en);
    }

    const { data: sessionData } = await supabase.auth.getSession();
    if (!sessionData?.session?.access_token) {
      throw new Error(DEMO_UNAVAILABLE_MSG[language] || DEMO_UNAVAILABLE_MSG.en);
    }

    const cleanMsg = String(message).trim();
    const retrieval = retrieveAgriKnowledge(cleanMsg, { topK: 3 });
    const retrievedContext = retrieval.chunks.length > 0
      ? retrieval.chunks.map(c => `[${c.id}] ${c.title} (Source: ${c.source}): ${language === 'mr' ? c.mr : c.en}`).join('\n')
      : '';

    let timeoutId = null;
    try {
      const invokePromise = supabase.functions.invoke('farm_ai_chat', {
        body: {
          message: cleanMsg,
          conversationId,
          language: language || 'en',
          retrievedContext,
          citations: retrieval.citations
        }
      });

      const timeoutPromise = new Promise((_, reject) => {
        timeoutId = setTimeout(() => reject(new Error('Request timed out')), CHAT_TIMEOUT_MS);
      });

      const { data, error } = await Promise.race([invokePromise, timeoutPromise]);

      if (error) {
        const parsedErr = await extractInvokeErrorPayload(error);
        console.error('FarmAI invocation error:', error, parsedErr);
        const detail = parsedErr?.error || error.message;
        const errCode = parsedErr?.code || '';
        throw new Error(formatSafeChatError(detail, errCode));
      }

      if (data && data.success === false) {
        throw new Error(formatSafeChatError(data.error, data.code));
      }

      if (!data?.response && !data?.content) {
        throw new Error('FarmAI returned an empty response. Please try again.');
      }

      return {
        role: data.role || 'assistant',
        content: data.response || data.content,
        conversationId: data.conversationId || conversationId,
        model: data.model || null,
        responseId: data.responseId || null,
        citations: data.citations || retrieval.citations || [],
        grounded: typeof data.grounded === 'boolean' ? data.grounded : retrieval.isGrounded,
        isOnlineAI: true
      };
    } catch (edgeErr) {
      console.error('Failed to fetch response from AI:', edgeErr);
      if (String(edgeErr?.message || '').toLowerCase().includes('timed out')) {
        throw new Error('FarmAI request timed out while waiting for Google Gemini. Please try again.');
      }
      throw edgeErr;
    } finally {
      if (timeoutId) clearTimeout(timeoutId);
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
      console.error('Error fetching history:', err);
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
      console.error('Error fetching conversations:', err);
      return [];
    }
  }
};
