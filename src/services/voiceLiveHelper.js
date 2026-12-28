/**
 * Pure, framework-free helpers for Gemini Live voice-to-voice sessions.
 * Covers Live Interactions (`output.transcript.*`, `output.interrupted`),
 * BidiGenerateContent (`serverContent`), 16k/24k PCM conversion, and error formatting.
 */

export function createInitialTranscriptState() {
  return {
    entries: {}, // keyed by transcript/turn id
    order: [],
    activeUserId: null,
    activeModelId: null,
    turnCounter: 0,
    savedIds: new Set(),
  };
}

function ensureTranscriptEntry(state, id, role) {
  if (!state.entries[id]) {
    state.entries[id] = {
      id,
      role,
      text: '',
      interim: '',
      isFinal: false,
      interrupted: false,
      saved: false,
      createdAt: Date.now(),
    };
    state.order.push(id);
  }
  return state.entries[id];
}

function markPreviousOpenFinal(state, role, excludeId) {
  for (const id of state.order) {
    if (id === excludeId) continue;
    const entry = state.entries[id];
    if (entry && entry.role === role && !entry.isFinal) {
      if (!entry.text && entry.interim) {
        entry.text = entry.interim;
      }
      entry.interim = '';
      if (entry.text.trim()) {
        entry.isFinal = true;
      }
    }
  }
}

/**
 * Applies a Live Interactions ServerEvent or BidiGenerateContentServerMessage
 * to the mutable transcript state and returns an ordered snapshot + flags.
 */
export function applyLiveEventToTranscripts(state, event) {
  if (!event || typeof event !== 'object') {
    return { interrupted: false, flushAudio: false, turnCompleted: false };
  }

  let interrupted = false;
  let flushAudio = false;
  let turnCompleted = false;

  const evType = event.event_type;

  // 1. Official Live Interactions transcript events
  if (evType === 'output.transcript.start') {
    const trId = event.transcript_id || `tr_${++state.turnCounter}`;
    const role = event.source === 'user' ? 'user' : 'assistant';
    markPreviousOpenFinal(state, role, trId);
    ensureTranscriptEntry(state, trId, role);
    if (role === 'user') state.activeUserId = trId;
    else state.activeModelId = trId;
  } else if (evType === 'output.transcript.delta') {
    const trId = event.transcript_id || state.activeModelId || `tr_${++state.turnCounter}`;
    const role = state.entries[trId]?.role || (state.activeUserId === trId ? 'user' : 'assistant');
    const entry = ensureTranscriptEntry(state, trId, role);
    const deltaText = typeof event.text === 'string' ? event.text : '';
    if (event.transcription_type === 'interim') {
      entry.interim = deltaText;
    } else {
      entry.text += deltaText;
      entry.interim = '';
    }
  } else if (evType === 'output.transcript.stop') {
    const trId = event.transcript_id;
    if (trId && state.entries[trId]) {
      const entry = state.entries[trId];
      if (!entry.text && entry.interim) {
        entry.text = entry.interim;
      }
      entry.interim = '';
      entry.isFinal = Boolean(entry.text.trim());
    }
    turnCompleted = true;
  } else if (evType === 'output.interrupted') {
    interrupted = true;
    flushAudio = true;
    if (state.activeModelId && state.entries[state.activeModelId]) {
      const modelEntry = state.entries[state.activeModelId];
      if (!modelEntry.text && modelEntry.interim) {
        modelEntry.text = modelEntry.interim;
      }
      modelEntry.interim = '';
      modelEntry.interrupted = true;
      modelEntry.isFinal = Boolean(modelEntry.text.trim());
    }
  } else if (evType === 'interaction.status_update') {
    if (event.status === 'idle' || event.status === 'completed') {
      markPreviousOpenFinal(state, 'user', null);
      markPreviousOpenFinal(state, 'assistant', null);
      turnCompleted = true;
    }
  } else if (evType === 'step.delta' && event.delta?.type === 'text' && typeof event.delta?.text === 'string') {
    // Only record text step deltas if no transcript entry exists for the current active model turn
    const activeModel = state.activeModelId ? state.entries[state.activeModelId] : null;
    if (!activeModel || activeModel.isFinal) {
      const id = `step_${event.index ?? ++state.turnCounter}`;
      const entry = ensureTranscriptEntry(state, id, 'assistant');
      entry.text += event.delta.text;
      state.activeModelId = id;
    }
  } else if (evType === 'step.stop' && state.activeModelId && state.entries[state.activeModelId]) {
    const entry = state.entries[state.activeModelId];
    if (entry.id.startsWith('step_')) {
      entry.isFinal = Boolean(entry.text.trim());
    }
  }

  // 2. BidiGenerateContent fallback format (`serverContent`)
  const sc = event.serverContent;
  if (sc && typeof sc === 'object') {
    if (sc.interrupted) {
      interrupted = true;
      flushAudio = true;
      if (state.activeModelId && state.entries[state.activeModelId]) {
        const m = state.entries[state.activeModelId];
        m.interrupted = true;
        m.isFinal = Boolean(m.text.trim());
      }
      state.activeModelId = null;
    }

    if (sc.inputTranscription?.text) {
      if (!state.activeUserId) {
        state.activeUserId = `bidi_u_${++state.turnCounter}`;
        // Starting new user speech finalizes any pending model text
        markPreviousOpenFinal(state, 'assistant', null);
      }
      const entry = ensureTranscriptEntry(state, state.activeUserId, 'user');
      entry.text = appendSmartText(entry.text, sc.inputTranscription.text);
      if (sc.inputTranscription.finished) {
        entry.isFinal = Boolean(entry.text.trim());
        state.activeUserId = null;
      }
    }

    if (sc.outputTranscription?.text) {
      if (!state.activeModelId) {
        // Model starting to respond finalizes active user speech
        if (state.activeUserId && state.entries[state.activeUserId]) {
          state.entries[state.activeUserId].isFinal = Boolean(state.entries[state.activeUserId].text.trim());
          state.activeUserId = null;
        }
        state.activeModelId = `bidi_m_${++state.turnCounter}`;
      }
      const entry = ensureTranscriptEntry(state, state.activeModelId, 'assistant');
      entry.text = appendSmartText(entry.text, sc.outputTranscription.text);
      if (sc.outputTranscription.finished) {
        entry.isFinal = Boolean(entry.text.trim());
      }
    }

    if (sc.turnComplete || sc.interactionStatus === 'IDLE') {
      markPreviousOpenFinal(state, 'user', null);
      markPreviousOpenFinal(state, 'assistant', null);
      state.activeUserId = null;
      state.activeModelId = null;
      turnCompleted = true;
    }
  }

  return { interrupted, flushAudio, turnCompleted };
}

function appendSmartText(existing, incoming) {
  const inc = String(incoming || '');
  if (!inc) return existing;
  if (!existing) return inc;
  return existing + inc;
}

export function getTranscriptList(state) {
  return state.order
    .map((id) => {
      const e = state.entries[id];
      const displayText = `${e.text}${e.interim ? (e.text ? ' ' : '') + e.interim : ''}`.trim();
      return {
        ...e,
        displayText,
      };
    })
    .filter((e) => e.displayText.length > 0);
}

export function extractUnsavedFinalEntries(state) {
  const unsaved = [];
  for (const id of state.order) {
    const e = state.entries[id];
    if (e && e.isFinal && !e.saved && !state.savedIds.has(id) && e.text.trim()) {
      unsaved.push({ id: e.id, role: e.role, content: e.text.trim() });
    }
  }
  return unsaved;
}

export function markTranscriptIdsSaved(state, ids = []) {
  for (const id of ids) {
    state.savedIds.add(id);
    if (state.entries[id]) {
      state.entries[id].saved = true;
    }
  }
}

/**
 * Detects dominant written script in transcribed text for honest live language UI indicator.
 */
export function detectUtteranceScriptLabel(text) {
  const clean = String(text || '').trim();
  if (!clean) return null;
  if (/[\u0900-\u097F]/.test(clean)) return 'Hindi / Marathi (Devanagari)';
  if (/[\u0A80-\u0AFF]/.test(clean)) return 'Gujarati';
  if (/[\u0A00-\u0A7F]/.test(clean)) return 'Punjabi (Gurmukhi)';
  if (/[\u0980-\u09FF]/.test(clean)) return 'Bengali / Assamese';
  if (/[\u0B80-\u0BFF]/.test(clean)) return 'Tamil';
  if (/[\u0C00-\u0C7F]/.test(clean)) return 'Telugu';
  if (/[\u0C80-\u0CFF]/.test(clean)) return 'Kannada';
  if (/[\u0D00-\u0D7F]/.test(clean)) return 'Malayalam';
  if (/[A-Za-z]/.test(clean)) return 'English';
  return null;
}

/**
 * Gemini Live SKILL.md best practice #8:
 * Discard empty or <= 4-byte all-zero leading 24 kHz PCM chunks before playback/metrics.
 */
export function isZeroLeadingAudioChunk(bytes) {
  if (!bytes || bytes.length === 0) return true;
  if (bytes.length <= 4) {
    for (let i = 0; i < bytes.length; i++) {
      if (bytes[i] !== 0) return false;
    }
    return true;
  }
  return false;
}

export function downsampleFloat32ToInt16Pcm(float32Samples, inputSampleRate, targetSampleRate = 16000) {
  if (!float32Samples || float32Samples.length === 0) {
    return new Int16Array(0);
  }
  if (!inputSampleRate || inputSampleRate === targetSampleRate) {
    const out = new Int16Array(float32Samples.length);
    for (let i = 0; i < float32Samples.length; i++) {
      const clamped = Math.max(-1, Math.min(1, float32Samples[i]));
      out[i] = clamped < 0 ? clamped * 0x8000 : clamped * 0x7fff;
    }
    return out;
  }

  const ratio = inputSampleRate / targetSampleRate;
  const newLength = Math.max(1, Math.floor(float32Samples.length / ratio));
  const result = new Int16Array(newLength);
  for (let i = 0; i < newLength; i++) {
    const start = Math.floor(i * ratio);
    const end = Math.min(float32Samples.length, Math.floor((i + 1) * ratio));
    let sum = 0;
    let count = 0;
    for (let j = start; j < end; j++) {
      sum += float32Samples[j];
      count++;
    }
    const sample = count > 0 ? sum / count : float32Samples[start] || 0;
    const clamped = Math.max(-1, Math.min(1, sample));
    result[i] = clamped < 0 ? clamped * 0x8000 : clamped * 0x7fff;
  }
  return result;
}

export function bytesToBase64(uint8Array) {
  let binary = '';
  const chunkSize = 0x8000;
  for (let i = 0; i < uint8Array.length; i += chunkSize) {
    binary += String.fromCharCode(...uint8Array.subarray(i, i + chunkSize));
  }
  if (typeof btoa === 'function') {
    return btoa(binary);
  }
  return Buffer.from(uint8Array).toString('base64');
}

export function base64ToUint8Array(base64Str) {
  if (!base64Str) return new Uint8Array(0);
  if (typeof atob === 'function') {
    const binary = atob(base64Str);
    const bytes = new Uint8Array(binary.length);
    for (let i = 0; i < binary.length; i++) {
      bytes[i] = binary.charCodeAt(i);
    }
    return bytes;
  }
  return new Uint8Array(Buffer.from(base64Str, 'base64'));
}

export function pcm16BytesToFloat32(bytes) {
  if (!bytes || bytes.length < 2) return new Float32Array(0);
  const sampleCount = Math.floor(bytes.length / 2);
  const out = new Float32Array(sampleCount);
  const view = new DataView(bytes.buffer, bytes.byteOffset, bytes.byteLength);
  for (let i = 0; i < sampleCount; i++) {
    out[i] = view.getInt16(i * 2, true) / 32768;
  }
  return out;
}

/**
 * Formats safe, actionable, localized voice errors across EN, HI, and MR.
 * Never exposes internal secret keys or raw backend credentials.
 */
export function formatSafeVoiceError(rawError, code = '', language = 'en') {
  const lang = language === 'mr' || language === 'hi' ? language : 'en';
  const msg = String(rawError?.message || rawError || '').trim();
  const lower = msg.toLowerCase();
  const errName = String(rawError?.name || '').toLowerCase();
  const upperCode = String(code || '').toUpperCase();

  if (
    upperCode === 'MIC_PERMISSION_DENIED' ||
    errName === 'notallowederror' ||
    errName === 'permissiondeniederror' ||
    lower.includes('permission denied') ||
    lower.includes('notallowederror')
  ) {
    return {
      code: 'MIC_PERMISSION_DENIED',
      canFallbackToText: true,
      message: {
        en: 'Microphone permission was denied. Allow microphone access in your browser site settings to talk live, or continue in typed chat.',
        hi: 'माइक्रोफ़ोन की अनुमति अस्वीकृत हुई। लाइव बात करने के लिए ब्राउज़र सेटिंग्स में माइक अनुमति दें, या टाइप की गई चैट जारी रखें।',
        mr: 'मायक्रोफोन परवानगी नाकारली गेली आहे. थेट बोलण्यासाठी ब्राउझर सेटिंग्जमध्ये माइक परवानगी द्या, किंवा मजकूर चॅट वापरा.',
      }[lang],
    };
  }

  if (
    upperCode === 'NO_MICROPHONE' ||
    errName === 'notfounderror' ||
    errName === 'devicesnotfounderror' ||
    lower.includes('requested device not found')
  ) {
    return {
      code: 'NO_MICROPHONE',
      canFallbackToText: true,
      message: {
        en: 'No working microphone was detected on this device. Connect a microphone or continue using typed chat.',
        hi: 'इस डिवाइस पर कोई कार्यशील माइक्रोफ़ोन नहीं मिला। माइक कनेक्ट करें या टाइप की गई चैट जारी रखें।',
        mr: 'या डिव्हाइसवर कोणताही कार्यरत मायक्रोफोन आढळला नाही. माइक जोडा किंवा मजकूर चॅट वापरा.',
      }[lang],
    };
  }

  if (upperCode === 'DEMO_MODE') {
    return {
      code: 'DEMO_MODE',
      canFallbackToText: true,
      message: {
        en: 'Live Gemini voice requires signing in with an email account. Quick Demo mode cannot mint authenticated voice tokens.',
        hi: 'लाइव Gemini वॉइस के लिए ईमेल खाते से साइन इन आवश्यक है। क्विक डेमो मोड में वॉइस टोकन नहीं बन सकता।',
        mr: 'लाइव्ह Gemini व्हॉइससाठी ईमेल खात्याने साइन इन आवश्यक आहे. क्विक डेमो मोडमध्ये व्हॉइस टोकन तयार करता येत नाही.',
      }[lang],
    };
  }

  if (upperCode === 'UNAUTHORIZED' || lower.includes('unauthorized') || lower.includes('jwt')) {
    return {
      code: 'UNAUTHORIZED',
      canFallbackToText: true,
      message: {
        en: 'Your session has expired. Please sign out and sign in again to start Live Voice.',
        hi: 'आपका सत्र समाप्त हो गया है। लाइव वॉइस शुरू करने के लिए कृपया फिर से लॉग इन करें।',
        mr: 'तुमचे सत्र कालबाह्य झाले आहे. लाइव्ह व्हॉइस सुरू करण्यासाठी कृपया पुन्हा लॉग इन करा.',
      }[lang],
    };
  }

  if (
    upperCode === 'FUNCTION_NOT_DEPLOYED' ||
    lower.includes('failed to send a request to the edge function') ||
    lower.includes('404')
  ) {
    return {
      code: 'FUNCTION_NOT_DEPLOYED',
      canFallbackToText: true,
      message: {
        en: 'Live voice token service (gemini_live_token) is not reachable on Supabase yet. Please deploy the Edge Function or use typed FarmAI chat.',
        hi: 'लाइव वॉइस टोकन सेवा (gemini_live_token) अभी Supabase पर उपलब्ध नहीं है। कृपया Edge Function डिप्लॉय करें या टाइप चैट का उपयोग करें।',
        mr: 'लाइव्ह व्हॉइस टोकन सेवा (gemini_live_token) अद्याप Supabase वर उपलब्ध नाही. कृपया Edge Function डिप्लॉय करा किंवा मजकूर चॅट वापरा.',
      }[lang],
    };
  }

  if (upperCode === 'MISSING_GEMINI_KEY' || upperCode === 'INVALID_GEMINI_KEY') {
    return {
      code: upperCode,
      canFallbackToText: true,
      message: {
        en: 'Server GEMINI_API_KEY is missing or lacks permission for Gemini Live. Please verify Supabase Edge Function Secrets.',
        hi: 'सर्वर GEMINI_API_KEY उपलब्ध नहीं है या अमान्य है। कृपया Supabase Secrets जांचें।',
        mr: 'सर्व्हर GEMINI_API_KEY उपलब्ध नाही किंवा अवैध आहे. कृपया Supabase Secrets तपासा.',
      }[lang],
    };
  }

  if (upperCode === 'GEMINI_RATE_LIMITED' || lower.includes('quota') || lower.includes('429')) {
    return {
      code: 'GEMINI_RATE_LIMITED',
      canFallbackToText: true,
      message: {
        en: 'Gemini Live quota/rate limit reached right now. Wait a moment and retry, or use typed chat.',
        hi: 'अभी Gemini Live की सीमा पूरी हो गई है। कुछ क्षण बाद पुनः प्रयास करें या टाइप चैट का उपयोग करें।',
        mr: 'सध्या Gemini Live ची मर्यादा पूर्ण झाली आहे. थोड्या वेळाने पुन्हा प्रयत्न करा किंवा मजकूर चॅट वापरा.',
      }[lang],
    };
  }

  return {
    code: upperCode || 'VOICE_CONNECTION_ERROR',
    canFallbackToText: true,
    message: {
      en: msg || 'Unable to connect to Gemini Live Voice right now. You can retry or continue with typed FarmAI chat.',
      hi: msg || 'अभी Gemini Live वॉइस से कनेक्ट नहीं हो सका। आप पुनः प्रयास करें या टाइप चैट जारी रखें।',
      mr: msg || 'सध्या Gemini Live व्हॉइसशी जोडता आले नाही. तुम्ही पुन्हा प्रयत्न करू शकता किंवा मजकूर चॅट वापरू शकता.',
    }[lang],
  };
}
