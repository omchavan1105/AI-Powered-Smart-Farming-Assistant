import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import {
  createInitialTranscriptState,
  applyLiveEventToTranscripts,
  getTranscriptList,
  extractUnsavedFinalEntries,
  markTranscriptIdsSaved,
  detectUtteranceScriptLabel,
  isZeroLeadingAudioChunk,
  downsampleFloat32ToInt16Pcm,
  bytesToBase64,
  base64ToUint8Array,
  pcm16BytesToFloat32,
  formatSafeVoiceError,
} from '../src/services/voiceLiveHelper.js';
import { en } from '../src/locales/en.js';
import { hi } from '../src/locales/hi.js';
import { mr } from '../src/locales/mr.js';

test('Live Interactions transcript accumulation handles user/model turns and interim replacement', () => {
  const state = createInitialTranscriptState();

  applyLiveEventToTranscripts(state, { event_type: 'output.transcript.start', source: 'user', transcript_id: 'tr_u1' });
  applyLiveEventToTranscripts(state, { event_type: 'output.transcript.delta', transcript_id: 'tr_u1', text: 'मेरे टमाटर', transcription_type: 'interim' });
  assert.equal(getTranscriptList(state)[0].displayText, 'मेरे टमाटर');

  applyLiveEventToTranscripts(state, { event_type: 'output.transcript.delta', transcript_id: 'tr_u1', text: 'मेरे टमाटर में क्या रोग है?', transcription_type: 'final' });
  applyLiveEventToTranscripts(state, { event_type: 'output.transcript.stop', transcript_id: 'tr_u1' });

  applyLiveEventToTranscripts(state, { event_type: 'output.transcript.start', source: 'model', transcript_id: 'tr_m1' });
  applyLiveEventToTranscripts(state, { event_type: 'output.transcript.delta', transcript_id: 'tr_m1', text: 'यह अगेती झुलसा हो सकता है।', transcription_type: 'final' });
  applyLiveEventToTranscripts(state, { event_type: 'output.transcript.stop', transcript_id: 'tr_m1' });

  const unsaved = extractUnsavedFinalEntries(state);
  assert.equal(unsaved.length, 2);
  assert.equal(unsaved[0].role, 'user');
  assert.equal(unsaved[1].role, 'assistant');

  markTranscriptIdsSaved(state, unsaved.map((u) => u.id));
  assert.equal(extractUnsavedFinalEntries(state).length, 0);
});

test('output.interrupted flushes audio and commits partial model response cleanly', () => {
  const state = createInitialTranscriptState();
  applyLiveEventToTranscripts(state, { event_type: 'output.transcript.start', source: 'model', transcript_id: 'tr_m2' });
  applyLiveEventToTranscripts(state, { event_type: 'output.transcript.delta', transcript_id: 'tr_m2', text: 'तुमच्या पिकासाठी', transcription_type: 'final' });

  const res = applyLiveEventToTranscripts(state, { event_type: 'output.interrupted' });
  assert.equal(res.interrupted, true);
  assert.equal(res.flushAudio, true);

  const items = getTranscriptList(state);
  assert.equal(items.length, 1);
  assert.equal(items[0].interrupted, true);
  assert.equal(items[0].isFinal, true);
});

test('BidiGenerateContent serverContent inputTranscription and outputTranscription accumulate properly', () => {
  const state = createInitialTranscriptState();
  applyLiveEventToTranscripts(state, { serverContent: { inputTranscription: { text: 'Soil pH 5.2 ', finished: false } } });
  applyLiveEventToTranscripts(state, { serverContent: { inputTranscription: { text: 'what to do?', finished: true } } });
  applyLiveEventToTranscripts(state, { serverContent: { outputTranscription: { text: 'Apply agricultural lime.', finished: true }, turnComplete: true } });

  const items = getTranscriptList(state);
  assert.equal(items.length, 2);
  assert.equal(items[0].role, 'user');
  assert.equal(items[0].displayText, 'Soil pH 5.2 what to do?');
  assert.equal(items[1].role, 'assistant');
  assert.equal(items[1].displayText, 'Apply agricultural lime.');
});

test('isZeroLeadingAudioChunk filters empty and <=4-byte zero PCM headers per SKILL.md', () => {
  assert.equal(isZeroLeadingAudioChunk(new Uint8Array([])), true);
  assert.equal(isZeroLeadingAudioChunk(new Uint8Array([0, 0])), true);
  assert.equal(isZeroLeadingAudioChunk(new Uint8Array([0, 0, 0, 0])), true);
  assert.equal(isZeroLeadingAudioChunk(new Uint8Array([0, 1, 0, 0])), false);
  assert.equal(isZeroLeadingAudioChunk(new Uint8Array([0, 0, 0, 0, 0, 0])), false);
});

test('16k PCM downsampling and base64/24k PCM float32 decode round-trip safely', () => {
  const input = new Float32Array([0, 0.5, -0.5, 0.25, 0, -0.25]);
  const pcm16 = downsampleFloat32ToInt16Pcm(input, 48000, 16000);
  assert.equal(pcm16.length, 2);
  const b64 = bytesToBase64(new Uint8Array(pcm16.buffer));
  const roundBytes = base64ToUint8Array(b64);
  const floats = pcm16BytesToFloat32(roundBytes);
  assert.equal(floats.length, 2);
  assert.ok(floats[0] >= -1 && floats[0] <= 1);
});

test('detectUtteranceScriptLabel identifies Devanagari, English, and regional scripts', () => {
  assert.equal(detectUtteranceScriptLabel('माझ्या पिकावर रोग आला आहे'), 'Hindi / Marathi (Devanagari)');
  assert.equal(detectUtteranceScriptLabel('गेहूं की बुवाई कब करें'), 'Hindi / Marathi (Devanagari)');
  assert.equal(detectUtteranceScriptLabel('Should I spray copper fungicide?'), 'English');
  assert.equal(detectUtteranceScriptLabel('પાક માટે ખાતર'), 'Gujarati');
});

test('formatSafeVoiceError handles mic permission denied, no mic, demo, and API errors cleanly in EN/HI/MR', () => {
  const deniedEn = formatSafeVoiceError({ name: 'NotAllowedError', message: 'Permission denied' }, '', 'en');
  assert.equal(deniedEn.code, 'MIC_PERMISSION_DENIED');
  assert.equal(deniedEn.canFallbackToText, true);

  const deniedMr = formatSafeVoiceError({ name: 'NotAllowedError' }, '', 'mr');
  assert.match(deniedMr.message, /मायक्रोफोन/);

  const demoHi = formatSafeVoiceError('', 'DEMO_MODE', 'hi');
  assert.equal(demoHi.code, 'DEMO_MODE');
  assert.match(demoHi.message, /डेमो मोड/);

  const missingKey = formatSafeVoiceError('', 'MISSING_GEMINI_KEY', 'en');
  assert.equal(missingKey.code, 'MISSING_GEMINI_KEY');
  assert.ok(!missingKey.message.includes('AIza'));
});

test('EN, HI, and MR locales define every Talk-to-Talk voice UI key and backend never exposes secret', () => {
  const voiceKeys = Object.keys(en).filter((k) => k.startsWith('ai.talkToTalk') || k.startsWith('ai.voice') || ['ai.muteMic', 'ai.unmuteMic', 'ai.endVoiceCall', 'ai.signInEmail', 'ai.continueTextChat', 'ai.youLabel'].includes(k));
  assert.ok(voiceKeys.length >= 15);
  for (const key of voiceKeys) {
    assert.ok(hi[key], `Missing Hindi key: ${key}`);
    assert.ok(mr[key], `Missing Marathi key: ${key}`);
  }

  const edgeSrc = fs.readFileSync(new URL('../supabase/functions/gemini_live_token/index.ts', import.meta.url), 'utf8');
  assert.ok(edgeSrc.includes("Deno.env.get('GEMINI_API_KEY')"));
  assert.ok(edgeSrc.includes('gemini-live-1'));
  assert.ok(edgeSrc.includes('auth_tokens'));
  assert.ok(!edgeSrc.includes('VITE_GEMINI_API_KEY'));
});
