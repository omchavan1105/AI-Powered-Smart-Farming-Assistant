import test from 'node:test';
import assert from 'node:assert/strict';
import { formatSafeChatError } from '../src/services/aiErrorHelper.js';

test('formatSafeChatError returns specific actionable Gemini & Auth messages instead of generic errors', () => {
  assert.match(
    formatSafeChatError('GEMINI_API_KEY is not configured in Supabase Edge Function Secrets.', 'MISSING_GEMINI_KEY'),
    /GEMINI_API_KEY is not configured/i
  );
  assert.match(
    formatSafeChatError('API key not valid', 'INVALID_GEMINI_KEY'),
    /Gemini authentication failed/i
  );
  assert.match(
    formatSafeChatError('Quota exceeded / RESOURCE_EXHAUSTED', 'GEMINI_RATE_LIMITED'),
    /Gemini quota or rate limit/i
  );
  assert.match(
    formatSafeChatError('Request timed out', 'GEMINI_TIMEOUT'),
    /Google Gemini/i
  );
  assert.match(
    formatSafeChatError('Unauthorized access', 'UNAUTHORIZED'),
    /session is invalid or expired/i
  );
  assert.match(
    formatSafeChatError('Model xyz not found', 'GEMINI_API_ERROR'),
    /Model xyz not found/i
  );
});
