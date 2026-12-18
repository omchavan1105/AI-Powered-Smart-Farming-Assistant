/**
 * Pure error-formatting helpers for FarmAI (Node-testable without browser/Vite env).
 */

export function formatSafeChatError(rawError, code = '') {
  const msg = String(rawError || '').trim();
  const lower = msg.toLowerCase();
  const upperCode = String(code || '').toUpperCase();

  if (upperCode === 'MESSAGE_REQUIRED' || lower.includes('message is required')) {
    return 'Please enter a message before sending.';
  }
  if (upperCode === 'UNAUTHORIZED' || lower.includes('unauthorized') || lower.includes('invalid jwt') || lower.includes('jwt expired')) {
    return 'Your login session is invalid or expired. Please sign out and sign in again to use FarmAI.';
  }
  if (upperCode === 'MISSING_GEMINI_KEY' || lower.includes('gemini_api_key is not configured')) {
    return 'FarmAI server configuration error: GEMINI_API_KEY is not configured in Supabase Edge Function Secrets.';
  }
  if (upperCode === 'INVALID_GEMINI_KEY' || lower.includes('api key not valid') || lower.includes('api_key_invalid') || lower.includes('permission_denied')) {
    return 'FarmAI Gemini authentication failed: the configured GEMINI_API_KEY appears invalid or lacks permission.';
  }
  if (upperCode === 'GEMINI_RATE_LIMITED' || upperCode === 'GEMINI_QUOTA_EXCEEDED' || lower.includes('resource_exhausted') || lower.includes('quota') || lower.includes('429')) {
    return 'FarmAI Gemini quota or rate limit reached. Please wait a moment and try again.';
  }
  if (upperCode === 'GEMINI_TIMEOUT' || lower.includes('timeout') || lower.includes('timed out')) {
    return 'FarmAI request timed out while waiting for Google Gemini. Please try again.';
  }
  if (upperCode === 'GEMINI_NETWORK_ERROR') {
    return 'Unable to connect to Google Gemini from the FarmAI backend. Please try again shortly.';
  }
  if (msg) {
    return `FarmAI error: ${msg}`;
  }
  return 'FarmAI could not complete the request. Please check your connection and try again.';
}

export async function extractInvokeErrorPayload(error) {
  if (!error) return null;
  if (error.context && typeof error.context.json === 'function') {
    try {
      return await error.context.json();
    } catch {
      return null;
    }
  }
  return null;
}
