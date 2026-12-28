import React, { useState, useEffect, useRef, useCallback } from 'react';
import { GoogleGenAI, InteractionWebRTCTransport } from '@google/genai';
import {
  AudioLines,
  Mic,
  MicOff,
  PhoneOff,
  PhoneCall,
  X,
  Send,
  AlertCircle,
  Radio,
  Volume2,
  Languages,
  RefreshCw,
  MessageSquare,
} from 'lucide-react';
import { useLanguage } from '../../context/LanguageContext';
import { useAuth } from '../../context/AuthContext';
import { aiService } from '../../services/aiService';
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
} from '../../services/voiceLiveHelper';

const BAR_COUNT = 16;

const TalkToTalkModal = ({
  isOpen,
  onClose,
  conversationId: initialConversationId = null,
  onConversationUpdate = null,
  onSwitchToText = null,
}) => {
  const { t, language } = useLanguage();
  const { user, logout } = useAuth();

  const [status, setStatus] = useState('idle'); // idle | connecting | live | reconnecting | error
  const [transportType, setTransportType] = useState('webrtc'); // webrtc | websocket | bidi_websocket
  const [isMuted, setIsMuted] = useState(false);
  const [isModelSpeaking, setIsModelSpeaking] = useState(false);
  const [detectedLanguageLabel, setDetectedLanguageLabel] = useState('');
  const [transcripts, setTranscripts] = useState([]);
  const [errorInfo, setErrorInfo] = useState(null);
  const [activeConversationId, setActiveConversationId] = useState(initialConversationId);
  const [textBargeInInput, setTextBargeInInput] = useState('');
  const [waveformLevels, setWaveformLevels] = useState(() => new Array(BAR_COUNT).fill(0.18));

  const remoteAudioRef = useRef(null);
  const mediaStreamRef = useRef(null);
  const sessionRef = useRef(null);
  const wsFallbackRef = useRef(null);
  const captureCtxRef = useRef(null);
  const playbackCtxRef = useRef(null);
  const scheduledSourcesRef = useRef([]);
  const nextPlayTimeRef = useRef(0);
  const analyserCtxRef = useRef(null);
  const rafIdRef = useRef(null);
  const mountedRef = useRef(true);
  const closingRef = useRef(false);
  const transcriptStateRef = useRef(createInitialTranscriptState());
  const transcriptEndRef = useRef(null);
  const activeConvIdRef = useRef(initialConversationId);
  const saveLockRef = useRef(Promise.resolve());
  const seenNonZeroAudioRef = useRef(false);

  useEffect(() => {
    mountedRef.current = true;
    return () => {
      mountedRef.current = false;
    };
  }, []);

  useEffect(() => {
    activeConvIdRef.current = initialConversationId;
    setActiveConversationId(initialConversationId);
  }, [initialConversationId]);

  useEffect(() => {
    transcriptEndRef.current?.scrollIntoView({ behavior: 'smooth' });
  }, [transcripts]);

  const stopAudioQueue = useCallback(() => {
    for (const src of scheduledSourcesRef.current) {
      try {
        src.stop();
        src.disconnect();
      } catch {
        // Ignore already stopped audio nodes
      }
    }
    scheduledSourcesRef.current = [];
    if (playbackCtxRef.current) {
      nextPlayTimeRef.current = playbackCtxRef.current.currentTime;
    } else {
      nextPlayTimeRef.current = 0;
    }
  }, []);

  const persistPendingTranscripts = useCallback(async (forceAll = false) => {
    if (!user?.id || user.id === 'demo-farmer-001') return;

    saveLockRef.current = saveLockRef.current.then(async () => {
      const state = transcriptStateRef.current;
      if (forceAll) {
        for (const id of state.order) {
          const entry = state.entries[id];
          if (entry && !entry.isFinal && (entry.text || entry.interim).trim()) {
            entry.text = `${entry.text}${entry.interim ? (entry.text ? ' ' : '') + entry.interim : ''}`.trim();
            entry.interim = '';
            entry.isFinal = true;
          }
        }
      }

      const unsaved = extractUnsavedFinalEntries(state);
      if (unsaved.length === 0) return;

      try {
        const res = await aiService.saveVoiceMessages({
          conversationId: activeConvIdRef.current,
          farmerId: user.id,
          messages: unsaved,
        });
        markTranscriptIdsSaved(
          state,
          unsaved.map((u) => u.id)
        );

        if (res.conversationId) {
          activeConvIdRef.current = res.conversationId;
          if (mountedRef.current) {
            setActiveConversationId(res.conversationId);
          }
        }

        if (onConversationUpdate) {
          onConversationUpdate({
            conversationId: res.conversationId || activeConvIdRef.current,
            savedMessages: unsaved.map((m) => ({ role: m.role, content: m.content })),
          });
        }
      } catch (persistErr) {
        console.warn('Could not persist voice turn to Supabase:', persistErr);
      }
    });

    return saveLockRef.current;
  }, [user, onConversationUpdate]);

  const cleanupSession = useCallback(async ({ completeServer = true } = {}) => {
    closingRef.current = true;
    await persistPendingTranscripts(true);

    if (rafIdRef.current) {
      cancelAnimationFrame(rafIdRef.current);
      rafIdRef.current = null;
    }

    stopAudioQueue();

    if (sessionRef.current) {
      const activeSession = sessionRef.current;
      sessionRef.current = null;
      try {
        if (completeServer && typeof activeSession.complete === 'function') {
          await Promise.race([
            activeSession.complete(),
            new Promise((r) => setTimeout(r, 800)),
          ]);
        }
      } catch {
        // Fallback to detach
      }
      try {
        if (typeof activeSession.detach === 'function') {
          activeSession.detach();
        }
      } catch {
        // Ignore teardown errors
      }
    }

    if (wsFallbackRef.current) {
      try {
        wsFallbackRef.current.close();
      } catch {
        // Ignore WS close errors
      }
      wsFallbackRef.current = null;
    }

    if (captureCtxRef.current) {
      try {
        await captureCtxRef.current.close();
      } catch {
        // Ignore AudioContext close error
      }
      captureCtxRef.current = null;
    }

    if (playbackCtxRef.current) {
      try {
        await playbackCtxRef.current.close();
      } catch {
        // Ignore playback close error
      }
      playbackCtxRef.current = null;
    }

    if (analyserCtxRef.current) {
      try {
        await analyserCtxRef.current.close();
      } catch {
        // Ignore analyser close error
      }
      analyserCtxRef.current = null;
    }

    if (mediaStreamRef.current) {
      for (const track of mediaStreamRef.current.getTracks()) {
        try {
          track.stop();
        } catch {
          // Ignore track stop errors
        }
      }
      mediaStreamRef.current = null;
    }

    if (remoteAudioRef.current) {
      remoteAudioRef.current.srcObject = null;
    }
  }, [persistPendingTranscripts, stopAudioQueue]);

  const startWaveformVisualizer = useCallback((stream) => {
    try {
      const AudioCtx = window.AudioContext || window.webkitAudioContext;
      if (!AudioCtx || !stream) return;
      const ctx = new AudioCtx();
      analyserCtxRef.current = ctx;
      const source = ctx.createMediaStreamSource(stream);
      const analyser = ctx.createAnalyser();
      analyser.fftSize = 64;
      analyser.smoothingTimeConstant = 0.72;
      source.connect(analyser);

      const dataArray = new Uint8Array(analyser.frequencyBinCount);
      const renderWave = () => {
        if (!mountedRef.current || closingRef.current) return;
        analyser.getByteFrequencyData(dataArray);
        const bars = [];
        for (let i = 0; i < BAR_COUNT; i++) {
          const val = dataArray[i % dataArray.length] || 0;
          const normalized = Math.max(0.14, Math.min(1, (val / 255) * 1.45));
          bars.push(normalized);
        }
        setWaveformLevels(bars);
        rafIdRef.current = requestAnimationFrame(renderWave);
      };
      rafIdRef.current = requestAnimationFrame(renderWave);
    } catch {
      // Visualizer is strictly enhancement
    }
  }, []);

  const schedulePcm24Playback = useCallback((base64Data) => {
    if (!base64Data || closingRef.current) return;
    const rawBytes = base64ToUint8Array(base64Data);
    if (!seenNonZeroAudioRef.current && isZeroLeadingAudioChunk(rawBytes)) {
      return;
    }
    seenNonZeroAudioRef.current = true;
    const samples = pcm16BytesToFloat32(rawBytes);
    if (samples.length === 0) return;

    const AudioCtx = window.AudioContext || window.webkitAudioContext;
    if (!AudioCtx) return;
    if (!playbackCtxRef.current) {
      playbackCtxRef.current = new AudioCtx({ sampleRate: 24000 });
      nextPlayTimeRef.current = playbackCtxRef.current.currentTime;
    }
    const ctx = playbackCtxRef.current;
    if (ctx.state === 'suspended') {
      void ctx.resume();
    }

    const buffer = ctx.createBuffer(1, samples.length, 24000);
    buffer.getChannelData(0).set(samples);
    const source = ctx.createBufferSource();
    source.buffer = buffer;
    source.connect(ctx.destination);

    const startAt = Math.max(ctx.currentTime + 0.02, nextPlayTimeRef.current);
    source.start(startAt);
    nextPlayTimeRef.current = startAt + buffer.duration;
    scheduledSourcesRef.current.push(source);
    source.onended = () => {
      scheduledSourcesRef.current = scheduledSourcesRef.current.filter((s) => s !== source);
    };
  }, []);

  const processLiveEvent = useCallback((event) => {
    if (!event || typeof event !== 'object' || closingRef.current) return;

    if (event.event_type === 'error' || event.error) {
      const errMsg = event.error?.message || event.message || 'Live voice session error.';
      const errCode = event.error?.code || event.code || 'LIVE_SESSION_ERROR';
      if (mountedRef.current) {
        setErrorInfo(formatSafeVoiceError(errMsg, errCode, language));
      }
    }

    if (
      event.event_type === 'interaction.status_update' &&
      event.status === 'in_progress'
    ) {
      setIsModelSpeaking(true);
    } else if (
      event.event_type === 'interaction.status_update' &&
      (event.status === 'idle' || event.status === 'completed' || event.status === 'cancelled')
    ) {
      setIsModelSpeaking(false);
    } else if (
      event.event_type === 'output.audio.start' ||
      event.event_type === 'output.audio.append' ||
      event.serverContent?.modelTurn?.parts?.some((p) => p.inlineData?.data)
    ) {
      setIsModelSpeaking(true);
      if (event.event_type === 'output.audio.append' && event.data) {
        schedulePcm24Playback(event.data);
      }
      if (event.serverContent?.modelTurn?.parts) {
        for (const p of event.serverContent.modelTurn.parts) {
          if (p.inlineData?.data) {
            schedulePcm24Playback(p.inlineData.data);
          }
        }
      }
    } else if (event.event_type === 'output.audio.stop') {
      setIsModelSpeaking(false);
    }

    const res = applyLiveEventToTranscripts(transcriptStateRef.current, event);
    if (res.interrupted || res.flushAudio) {
      stopAudioQueue();
      setIsModelSpeaking(false);
    }

    const nextList = getTranscriptList(transcriptStateRef.current);
    if (mountedRef.current) {
      setTranscripts(nextList);
      const latestUser = [...nextList].reverse().find((item) => item.role === 'user' && item.displayText);
      const latestModel = [...nextList].reverse().find((item) => item.role === 'assistant' && item.displayText);
      const detected = detectUtteranceScriptLabel(latestUser?.displayText || latestModel?.displayText || '');
      if (detected) setDetectedLanguageLabel(detected);
    }

    if (res.turnCompleted) {
      void persistPendingTranscripts(false);
    }
  }, [language, persistPendingTranscripts, schedulePcm24Playback, stopAudioQueue]);

  const startWebSocketPcmCapture = useCallback((stream, onPcmChunk) => {
    const AudioCtx = window.AudioContext || window.webkitAudioContext;
    if (!AudioCtx || !stream) return;
    const ctx = new AudioCtx();
    captureCtxRef.current = ctx;
    const src = ctx.createMediaStreamSource(stream);
    const processor = ctx.createScriptProcessor(2048, 1, 1);
    const zeroGain = ctx.createGain();
    zeroGain.gain.value = 0;

    processor.onaudioprocess = (ev) => {
      if (closingRef.current) return;
      const trackEnabled = stream.getAudioTracks().some((t) => t.enabled !== false);
      if (!trackEnabled) return;
      const inputData = ev.inputBuffer.getChannelData(0);
      const pcm16 = downsampleFloat32ToInt16Pcm(inputData, ctx.sampleRate, 16000);
      if (pcm16.length > 0) {
        onPcmChunk(bytesToBase64(new Uint8Array(pcm16.buffer)));
      }
    };

    src.connect(processor);
    processor.connect(zeroGain);
    zeroGain.connect(ctx.destination);
  }, []);

  const connectBidiWebSocketFallback = useCallback(async (stream) => {
    const bidiToken = await aiService.createLiveVoiceToken({
      conversationId: activeConvIdRef.current,
      farmerId: user?.id,
      language,
      transportMode: 'bidi_websocket',
    });

    if (bidiToken.conversationId) {
      activeConvIdRef.current = bidiToken.conversationId;
      setActiveConversationId(bidiToken.conversationId);
    }

    await new Promise((resolve, reject) => {
      const ws = new WebSocket(bidiToken.wsUrl);
      wsFallbackRef.current = ws;
      let opened = false;
      const timer = setTimeout(() => {
        if (!opened) {
          ws.close();
          reject(new Error('Gemini Live WebSocket connection timed out.'));
        }
      }, 20000);

      ws.onopen = () => {
        // Send initial empty BidiGenerateContent setup acknowledgment if not pre-bound
        ws.send(JSON.stringify({ setup: {} }));
      };

      ws.onmessage = async (ev) => {
        try {
          const text = typeof ev.data === 'string' ? ev.data : await ev.data.text();
          const msg = JSON.parse(text);
          if (msg.setupComplete && !opened) {
            opened = true;
            clearTimeout(timer);
            setTransportType('bidi_websocket');
            setStatus('live');
            startWebSocketPcmCapture(stream, (b64) => {
              if (ws.readyState === WebSocket.OPEN) {
                ws.send(JSON.stringify({
                  realtimeInput: {
                    audio: { data: b64, mimeType: 'audio/pcm;rate=16000' },
                  },
                }));
              }
            });
            resolve();
            return;
          }
          processLiveEvent(msg);
        } catch (parseErr) {
          console.warn('WebSocket frame parse skipped:', parseErr);
        }
      };

      ws.onerror = () => {
        clearTimeout(timer);
        if (!opened) reject(new Error('Gemini Live WebSocket handshake failed.'));
      };

      ws.onclose = () => {
        clearTimeout(timer);
        if (!closingRef.current && mountedRef.current && opened) {
          setStatus('idle');
        }
      };
    });
  }, [language, processLiveEvent, startWebSocketPcmCapture, user?.id]);

  const startLiveSession = useCallback(async () => {
    if (!isOpen) return;
    closingRef.current = false;
    seenNonZeroAudioRef.current = false;
    setErrorInfo(null);
    setIsMuted(false);
    setIsModelSpeaking(false);
    setStatus('connecting');

    if (user?.id === 'demo-farmer-001' || !user) {
      setErrorInfo(formatSafeVoiceError('', 'DEMO_MODE', language));
      setStatus('error');
      return;
    }

    if (!navigator?.mediaDevices?.getUserMedia) {
      setErrorInfo(formatSafeVoiceError('Browser does not support live audio capture.', 'NO_MICROPHONE', language));
      setStatus('error');
      return;
    }

    let stream = null;
    try {
      stream = await navigator.mediaDevices.getUserMedia({
        audio: {
          echoCancellation: true,
          noiseSuppression: true,
          autoGainControl: true,
        },
        video: false,
      });
    } catch (micErr) {
      setErrorInfo(formatSafeVoiceError(micErr, '', language));
      setStatus('error');
      return;
    }

    if (closingRef.current || !mountedRef.current) {
      for (const track of stream.getTracks()) track.stop();
      return;
    }

    mediaStreamRef.current = stream;
    startWaveformVisualizer(stream);

    try {
      const tokenData = await aiService.createLiveVoiceToken({
        conversationId: activeConvIdRef.current,
        farmerId: user.id,
        language,
        transportMode: 'live_interactions',
      });

      if (closingRef.current || !mountedRef.current) return;

      if (tokenData.conversationId) {
        activeConvIdRef.current = tokenData.conversationId;
        setActiveConversationId(tokenData.conversationId);
      }

      const clientAi = new GoogleGenAI({
        apiKey: tokenData.authToken,
        apiVersion: 'v1beta',
      });

      const connectTransport = async (mode) => {
        if (mode === 'webrtc') {
          const transport = new InteractionWebRTCTransport({
            mediaStream: stream,
            audioElement: remoteAudioRef.current,
          });
          return clientAi.interactions.connect(
            tokenData.interactionId,
            { transport, api_version: 'v1beta' },
            { timeout_ms: 25000 }
          );
        }
        return clientAi.interactions.connect(
          tokenData.interactionId,
          { transport: 'websocket', api_version: 'v1beta' },
          { timeout_ms: 25000 }
        );
      };

      let session = null;
      let activeMode = 'webrtc';
      try {
        session = await connectTransport('webrtc');
      } catch (webrtcErr) {
        console.warn('WebRTC connect failed, trying Live Interactions WebSocket fallback:', webrtcErr?.message || webrtcErr);
        try {
          session = await connectTransport('websocket');
          activeMode = 'websocket';
        } catch (wsErr) {
          console.warn('Live Interactions WS failed, trying BidiGenerateContentConstrained fallback:', wsErr?.message || wsErr);
          await connectBidiWebSocketFallback(stream);
          return;
        }
      }

      if (closingRef.current || !mountedRef.current) {
        try {
          session.detach();
        } catch {}
        return;
      }

      sessionRef.current = session;
      setTransportType(activeMode);
      setStatus('live');

      if (activeMode === 'websocket') {
        startWebSocketPcmCapture(stream, (b64) => {
          if (!closingRef.current && sessionRef.current) {
            void sessionRef.current
              .send({ event_type: 'input.audio.append', data: b64 })
              .catch(() => {});
          }
        });
      }

      // Listen for server events & handle interaction.requires_reconnection cleanly
      (async () => {
        let activeSession = session;
        while (!closingRef.current && mountedRef.current && activeSession) {
          let needsReconnect = false;
          try {
            for await (const event of activeSession.receive()) {
              if (closingRef.current || !mountedRef.current) break;
              if (event.event_type === 'interaction.requires_reconnection') {
                needsReconnect = true;
                setStatus('reconnecting');
                try {
                  activeSession.detach();
                } catch {}
                break;
              }
              processLiveEvent(event);
            }
          } catch (recvErr) {
            if (!closingRef.current && mountedRef.current) {
              setErrorInfo(formatSafeVoiceError(recvErr, 'LIVE_DISCONNECTED', language));
              setStatus('error');
            }
            break;
          }

          if (needsReconnect && !closingRef.current && mountedRef.current) {
            try {
              activeSession = await connectTransport(activeMode);
              sessionRef.current = activeSession;
              setStatus('live');
            } catch (reconnErr) {
              setErrorInfo(formatSafeVoiceError(reconnErr, 'RECONNECT_FAILED', language));
              setStatus('error');
              break;
            }
          } else {
            break;
          }
        }
      })();
    } catch (err) {
      if (!closingRef.current && mountedRef.current) {
        setErrorInfo(formatSafeVoiceError(err, err?.code || '', language));
        setStatus('error');
      }
      await cleanupSession({ completeServer: false });
    }
  }, [
    isOpen,
    user,
    language,
    startWaveformVisualizer,
    connectBidiWebSocketFallback,
    startWebSocketPcmCapture,
    processLiveEvent,
    cleanupSession,
  ]);

  // Open lifecycle & Escape key cleanup
  useEffect(() => {
    if (!isOpen) return;
    transcriptStateRef.current = createInitialTranscriptState();
    setTranscripts([]);
    setDetectedLanguageLabel('');
    startLiveSession();

    const onKeyDown = (e) => {
      if (e.key === 'Escape') {
        handleCloseModal();
      }
    };
    window.addEventListener('keydown', onKeyDown);
    return () => {
      window.removeEventListener('keydown', onKeyDown);
      void cleanupSession({ completeServer: true });
    };
  }, [isOpen]); // eslint-disable-line react-hooks/exhaustive-deps

  const handleCloseModal = useCallback(async () => {
    await cleanupSession({ completeServer: true });
    onClose?.();
  }, [cleanupSession, onClose]);

  const toggleMute = useCallback(() => {
    const nextMuted = !isMuted;
    setIsMuted(nextMuted);
    if (sessionRef.current?.transport?.setAudioEnabled) {
      sessionRef.current.transport.setAudioEnabled(!nextMuted);
    } else if (mediaStreamRef.current) {
      for (const track of mediaStreamRef.current.getAudioTracks()) {
        track.enabled = !nextMuted;
      }
    }
  }, [isMuted]);

  const handleSendTextBargeIn = useCallback(async (e) => {
    e?.preventDefault();
    const text = textBargeInInput.trim();
    if (!text) return;
    setTextBargeInInput('');

    // Record immediate text turn in UI/transcripts
    const turnId = `txt_${Date.now()}`;
    transcriptStateRef.current.entries[turnId] = {
      id: turnId,
      role: 'user',
      text,
      interim: '',
      isFinal: true,
      interrupted: false,
      saved: false,
      createdAt: Date.now(),
    };
    transcriptStateRef.current.order.push(turnId);
    setTranscripts(getTranscriptList(transcriptStateRef.current));

    try {
      if (sessionRef.current) {
        await sessionRef.current.send({
          event_type: 'input',
          content: [{ type: 'text', text }],
          mode: 'immediate',
        });
      } else if (wsFallbackRef.current?.readyState === WebSocket.OPEN) {
        stopAudioQueue();
        wsFallbackRef.current.send(JSON.stringify({ realtimeInput: { text } }));
      }
    } catch (sendErr) {
      console.warn('Immediate text barge-in send failed:', sendErr);
    }
  }, [textBargeInInput, stopAudioQueue]);

  if (!isOpen) return null;

  const localizedTitle = t('ai.talkToTalkTitle') || 'FarmAI Live Talk-to-Talk';
  const statusLabel = {
    idle: t('ai.voiceIdle') || 'Ready',
    connecting: t('ai.voiceConnecting') || 'Connecting to Gemini Live...',
    reconnecting: t('ai.voiceReconnecting') || 'Reconnecting voice stream...',
    live: isMuted
      ? (t('ai.voiceMuted') || 'Microphone Muted')
      : isModelSpeaking
      ? (t('ai.voiceAiSpeaking') || 'FarmAI Speaking (Speak anytime to interrupt)')
      : (t('ai.voiceListening') || 'Listening — Hindi, Marathi, English & Regional Languages'),
    error: t('ai.voiceUnavailable') || 'Live Voice Unavailable',
  }[status];

  return (
    <div
      role="dialog"
      aria-modal="true"
      aria-label={localizedTitle}
      style={{
        position: 'fixed',
        inset: 0,
        zIndex: 1000,
        background: 'rgba(10, 31, 18, 0.72)',
        backdropFilter: 'blur(6px)',
        display: 'flex',
        alignItems: 'center',
        justifyContent: 'center',
        padding: '16px',
      }}
    >
      <audio ref={remoteAudioRef} autoPlay playsInline style={{ display: 'none' }} />

      <div
        style={{
          width: '100%',
          maxWidth: '580px',
          maxHeight: '90vh',
          background: '#ffffff',
          borderRadius: '20px',
          boxShadow: '0 24px 60px rgba(0, 0, 0, 0.28)',
          border: '1px solid #d8e5da',
          display: 'flex',
          flexDirection: 'column',
          overflow: 'hidden',
        }}
      >
        {/* Modal Header */}
        <div
          style={{
            background: 'linear-gradient(135deg, #166534, #14532d)',
            color: 'white',
            padding: '16px 20px',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'space-between',
            gap: '12px',
          }}
        >
          <div style={{ display: 'flex', alignItems: 'center', gap: '12px', minWidth: 0 }}>
            <div
              style={{
                width: '42px',
                height: '42px',
                borderRadius: '12px',
                background: 'rgba(255,255,255,0.18)',
                display: 'grid',
                placeItems: 'center',
                flexShrink: 0,
              }}
            >
              <AudioLines size={22} />
            </div>
            <div style={{ minWidth: 0 }}>
              <h3 style={{ margin: 0, fontSize: '17px', fontFamily: 'Manrope, sans-serif', fontWeight: 700 }}>
                {localizedTitle}
              </h3>
              <div style={{ display: 'flex', alignItems: 'center', gap: '8px', flexWrap: 'wrap', marginTop: '3px' }}>
                <span style={{ fontSize: '12px', color: '#dcfce7', display: 'inline-flex', alignItems: 'center', gap: '4px' }}>
                  <Radio size={12} /> gemini-live-1 ({transportType === 'webrtc' ? 'WebRTC' : 'WebSocket'})
                </span>
                {detectedLanguageLabel && (
                  <span
                    style={{
                      fontSize: '11px',
                      background: 'rgba(255,255,255,0.18)',
                      padding: '1px 8px',
                      borderRadius: '99px',
                      color: '#ecfdf5',
                      display: 'inline-flex',
                      alignItems: 'center',
                      gap: '4px',
                    }}
                  >
                    <Languages size={11} /> {detectedLanguageLabel}
                  </span>
                )}
              </div>
            </div>
          </div>

          <button
            type="button"
            onClick={handleCloseModal}
            aria-label={t('common.close') || 'Close'}
            style={{
              background: 'rgba(255,255,255,0.16)',
              color: 'white',
              border: 'none',
              borderRadius: '10px',
              width: '40px',
              height: '40px',
              display: 'grid',
              placeItems: 'center',
              cursor: 'pointer',
              flexShrink: 0,
            }}
          >
            <X size={20} />
          </button>
        </div>

        {/* Live Waveform & Status Centerpiece */}
        <div
          style={{
            padding: '20px',
            background: 'linear-gradient(180deg, #f0fdf4 0%, #ffffff 100%)',
            borderBottom: '1px solid #e5eee7',
            display: 'flex',
            flexDirection: 'column',
            alignItems: 'center',
            gap: '12px',
          }}
        >
          {/* Animated Waveform Bars */}
          <div
            aria-hidden="true"
            style={{
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              gap: '5px',
              height: '64px',
              padding: '0 12px',
            }}
          >
            {waveformLevels.map((lvl, idx) => {
              const barHeight = status === 'live'
                ? isModelSpeaking
                  ? Math.round(16 + Math.abs(Math.sin(Date.now() / 180 + idx * 0.6)) * 38)
                  : Math.round(10 + lvl * 46)
                : 10;
              return (
                <span
                  key={idx}
                  style={{
                    width: '6px',
                    height: `${barHeight}px`,
                    borderRadius: '99px',
                    background: status === 'error'
                      ? '#fca5a5'
                      : isMuted
                      ? '#94a3b8'
                      : isModelSpeaking
                      ? '#0284c7'
                      : '#16a34a',
                    transition: 'height 80ms ease, background-color 180ms ease',
                  }}
                />
              );
            })}
          </div>

          <div
            style={{
              fontSize: '13.5px',
              fontWeight: 600,
              color: status === 'error' ? '#991b1b' : isModelSpeaking ? '#0369a1' : '#166534',
              textAlign: 'center',
              display: 'flex',
              alignItems: 'center',
              gap: '6px',
            }}
          >
            {isModelSpeaking && <Volume2 size={16} />}
            <span>{statusLabel}</span>
          </div>

          {/* Primary Call Controls */}
          <div style={{ display: 'flex', alignItems: 'center', gap: '12px', flexWrap: 'wrap', justifyContent: 'center' }}>
            <button
              type="button"
              onClick={toggleMute}
              disabled={status !== 'live'}
              style={{
                background: isMuted ? '#fee2e2' : '#e7f5e9',
                color: isMuted ? '#991b1b' : '#166534',
                border: '1px solid ' + (isMuted ? '#fecaca' : '#bbf7d0'),
                borderRadius: '99px',
                padding: '10px 18px',
                minHeight: '44px',
                fontSize: '13px',
                fontWeight: 600,
                display: 'inline-flex',
                alignItems: 'center',
                gap: '6px',
                cursor: status === 'live' ? 'pointer' : 'not-allowed',
                opacity: status === 'live' ? 1 : 0.55,
              }}
            >
              {isMuted ? <MicOff size={17} /> : <Mic size={17} />}
              <span>{isMuted ? (t('ai.unmuteMic') || 'Unmute') : (t('ai.muteMic') || 'Mute')}</span>
            </button>

            {status === 'error' ? (
              <button
                type="button"
                onClick={startLiveSession}
                style={{
                  background: '#166534',
                  color: 'white',
                  border: 'none',
                  borderRadius: '99px',
                  padding: '10px 20px',
                  minHeight: '44px',
                  fontSize: '13px',
                  fontWeight: 600,
                  display: 'inline-flex',
                  alignItems: 'center',
                  gap: '6px',
                  cursor: 'pointer',
                }}
              >
                <RefreshCw size={16} />
                <span>{t('common.retry') || 'Retry Voice'}</span>
              </button>
            ) : (
              <button
                type="button"
                onClick={handleCloseModal}
                style={{
                  background: '#dc2626',
                  color: 'white',
                  border: 'none',
                  borderRadius: '99px',
                  padding: '10px 20px',
                  minHeight: '44px',
                  fontSize: '13px',
                  fontWeight: 600,
                  display: 'inline-flex',
                  alignItems: 'center',
                  gap: '6px',
                  cursor: 'pointer',
                }}
              >
                <PhoneOff size={16} />
                <span>{t('ai.endVoiceCall') || 'End Voice Session'}</span>
              </button>
            )}
          </div>
        </div>

        {/* Actionable Error / Mic Permission Fallback Banner */}
        {errorInfo && (
          <div
            style={{
              background: '#fef2f2',
              borderBottom: '1px solid #fecaca',
              padding: '12px 18px',
              color: '#991b1b',
              fontSize: '13px',
              display: 'flex',
              flexDirection: 'column',
              gap: '10px',
            }}
          >
            <div style={{ display: 'flex', alignItems: 'flex-start', gap: '8px' }}>
              <AlertCircle size={17} style={{ flexShrink: 0, marginTop: '2px' }} />
              <span>{errorInfo.message}</span>
            </div>

            <div style={{ display: 'flex', gap: '8px', flexWrap: 'wrap' }}>
              {(errorInfo.code === 'DEMO_MODE' || errorInfo.code === 'UNAUTHORIZED') && (
                <button
                  type="button"
                  onClick={async () => {
                    await handleCloseModal();
                    logout();
                  }}
                  style={{
                    background: '#166534',
                    color: 'white',
                    border: 'none',
                    borderRadius: '8px',
                    padding: '8px 14px',
                    fontSize: '12px',
                    fontWeight: 600,
                    cursor: 'pointer',
                    minHeight: '36px',
                  }}
                >
                  {t('ai.signInEmail') || 'Sign in with Email'}
                </button>
              )}

              {onSwitchToText && (
                <button
                  type="button"
                  onClick={async () => {
                    await handleCloseModal();
                    onSwitchToText();
                  }}
                  style={{
                    background: 'white',
                    color: '#166534',
                    border: '1px solid #166534',
                    borderRadius: '8px',
                    padding: '8px 14px',
                    fontSize: '12px',
                    fontWeight: 600,
                    cursor: 'pointer',
                    display: 'inline-flex',
                    alignItems: 'center',
                    gap: '6px',
                    minHeight: '36px',
                  }}
                >
                  <MessageSquare size={14} />
                  <span>{t('ai.continueTextChat') || 'Continue in Text Chat'}</span>
                </button>
              )}
            </div>
          </div>
        )}

        {/* Live Transcript Feed (Synced to ai_conversations / ai_messages) */}
        <div
          style={{
            flex: 1,
            minHeight: '160px',
            maxHeight: '260px',
            overflowY: 'auto',
            padding: '14px 18px',
            background: '#f8fcf8',
            display: 'flex',
            flexDirection: 'column',
            gap: '10px',
          }}
        >
          {transcripts.length === 0 ? (
            <div style={{ textAlign: 'center', color: '#627168', fontSize: '13px', padding: '18px 8px' }}>
              <PhoneCall size={20} style={{ marginBottom: '6px', color: '#166534' }} />
              <p style={{ margin: 0 }}>
                {t('ai.voicePromptHint') ||
                  'Speak naturally in Hindi, Marathi, English, or any regional Indian language. Interrupt anytime just like a phone call.'}
              </p>
            </div>
          ) : (
            transcripts.map((item) => (
              <div
                key={item.id}
                style={{
                  alignSelf: item.role === 'user' ? 'flex-end' : 'flex-start',
                  maxWidth: '85%',
                  background: item.role === 'user' ? '#15803d' : 'white',
                  color: item.role === 'user' ? 'white' : '#17351f',
                  border: item.role === 'user' ? 'none' : '1px solid #d8e5da',
                  borderRadius: '14px',
                  padding: '9px 13px',
                  fontSize: '13.5px',
                  lineHeight: 1.45,
                }}
              >
                <div style={{ fontSize: '10.5px', opacity: 0.75, marginBottom: '2px', fontWeight: 600 }}>
                  {item.role === 'user' ? (t('ai.youLabel') || 'You') : 'FarmAI Live'}
                  {item.interrupted ? ' • interrupted' : ''}
                </div>
                <div>{item.displayText}</div>
              </div>
            ))
          )}
          <div ref={transcriptEndRef} />
        </div>

        {/* Live Text Barge-in Input (mode: "immediate") */}
        <form
          onSubmit={handleSendTextBargeIn}
          style={{
            padding: '12px 16px',
            background: 'white',
            borderTop: '1px solid #e5eee7',
            display: 'flex',
            gap: '8px',
            alignItems: 'center',
          }}
        >
          <input
            type="text"
            value={textBargeInInput}
            onChange={(e) => setTextBargeInInput(e.target.value)}
            disabled={status !== 'live'}
            placeholder={t('ai.voiceTextBargeInPlaceholder') || 'Or type a quick question to interrupt/ask...'}
            style={{
              flex: 1,
              padding: '10px 14px',
              borderRadius: '99px',
              border: '1px solid #d8e5da',
              fontSize: '13.5px',
              outline: 'none',
            }}
          />
          <button
            type="submit"
            disabled={status !== 'live' || !textBargeInInput.trim()}
            aria-label="Send message to live session"
            style={{
              background: '#166534',
              color: 'white',
              border: 'none',
              borderRadius: '50%',
              width: '40px',
              height: '40px',
              display: 'grid',
              placeItems: 'center',
              cursor: status === 'live' && textBargeInInput.trim() ? 'pointer' : 'not-allowed',
              opacity: status === 'live' && textBargeInInput.trim() ? 1 : 0.45,
              flexShrink: 0,
            }}
          >
            <Send size={16} />
          </button>
        </form>
      </div>
    </div>
  );
};

export default TalkToTalkModal;
