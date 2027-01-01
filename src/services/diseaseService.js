import { supabase } from '../lib/supabase';
import { alertService } from './alertService';
import { formatDiseaseAnalyzeError, mergeDiseaseAnalysisResult } from './diseaseErrorHelper';

const CONFIGURED_AI_URL = import.meta.env.VITE_AI_SERVICE_URL?.trim() || '';
const AI_API_BASE_URL = CONFIGURED_AI_URL || 'http://localhost:8000';
const IS_LOCAL_AI_URL = /^https?:\/\/(localhost|127\.0\.0\.1)(:\d+)?$/i.test(AI_API_BASE_URL);

const ALLOWED_IMAGE_TYPES = new Set(['image/jpeg', 'image/jpg', 'image/png', 'image/webp']);

function inferImageMimeType(file) {
  const type = String(file?.type || '').toLowerCase();
  if (ALLOWED_IMAGE_TYPES.has(type)) {
    return type === 'image/jpg' ? 'image/jpeg' : type;
  }
  const name = String(file?.name || '').toLowerCase();
  if (name.endsWith('.png')) return 'image/png';
  if (name.endsWith('.webp')) return 'image/webp';
  if (name.endsWith('.jpg') || name.endsWith('.jpeg')) return 'image/jpeg';
  return '';
}

function fileToBase64(file) {
  return new Promise((resolve, reject) => {
    const reader = new FileReader();
    reader.onload = () => {
      const result = String(reader.result || '');
      const base64 = result.includes(',') ? result.split(',')[1] : result;
      resolve(base64);
    };
    reader.onerror = () => reject(new Error('Failed to read the uploaded image file.'));
    reader.readAsDataURL(file);
  });
}

/**
 * Downscales large camera photos (>3.5MB) in browser so Edge Function base64 stays well within 6MB.
 */
async function encodeImageForEdgeFunction(file) {
  const mimeType = inferImageMimeType(file);
  if (!mimeType) {
    throw new Error('Unsupported image format. Please upload JPG, PNG, or WEBP.');
  }

  if (file.size <= 3.5 * 1024 * 1024 || typeof document === 'undefined') {
    const imageBase64 = await fileToBase64(file);
    return { imageBase64, mimeType };
  }

  return new Promise((resolve, reject) => {
    const img = new Image();
    const url = URL.createObjectURL(file);
    img.onload = () => {
      try {
        const maxDim = 1280;
        let { width, height } = img;
        if (width > maxDim || height > maxDim) {
          const scale = maxDim / Math.max(width, height);
          width = Math.round(width * scale);
          height = Math.round(height * scale);
        }
        const canvas = document.createElement('canvas');
        canvas.width = width;
        canvas.height = height;
        const ctx = canvas.getContext('2d');
        ctx.drawImage(img, 0, 0, width, height);
        const dataUrl = canvas.toDataURL('image/jpeg', 0.88);
        const imageBase64 = dataUrl.split(',')[1];
        resolve({ imageBase64, mimeType: 'image/jpeg' });
      } catch (e) {
        fileToBase64(file).then(b64 => resolve({ imageBase64: b64, mimeType })).catch(reject);
      } finally {
        URL.revokeObjectURL(url);
      }
    };
    img.onerror = () => {
      URL.revokeObjectURL(url);
      fileToBase64(file).then(b64 => resolve({ imageBase64: b64, mimeType })).catch(reject);
    };
    img.src = url;
  });
}

async function extractFunctionError(error) {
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

async function tryMobileNetClassification(imageFile, language) {
  const formData = new FormData();
  formData.append('file', imageFile);

  const controller = new AbortController();
  const timeoutMs = IS_LOCAL_AI_URL ? 5000 : 35000;
  const timeoutId = setTimeout(() => controller.abort(), timeoutMs);

  try {
    const response = await fetch(`${AI_API_BASE_URL}/predict/disease?language=${encodeURIComponent(language)}`, {
      method: 'POST',
      body: formData,
      signal: controller.signal
    });

    if (!response.ok) {
      const errData = await response.json().catch(() => ({}));
      throw new Error(errData.detail || `Classifier returned HTTP ${response.status}`);
    }

    const data = await response.json();
    return {
      disease: data.disease,
      rawClass: data.raw_class || null,
      confidence: data.confidence,
      crop: data.crop,
      severity: data.severity,
      symptoms: data.symptoms || [],
      recommendedAction: data.recommended_action || '',
      prevention: data.prevention || '',
      isUncertain: Boolean(data.is_uncertain),
      modelVersion: data.model_version || '2.0.0-mobilenetv2',
      topProbabilities: data.top_probabilities || null,
      isRealAI: true
    };
  } finally {
    clearTimeout(timeoutId);
  }
}

export const diseaseService = {
  /**
   * Analyzes crop leaf images using:
   * 1. PlantVillage MobileNetV2 classifier (`ai-service` / `VITE_AI_SERVICE_URL`) when online
   * 2. Secure Supabase Edge Function `disease_analyze` (Gemini Vision) for visual understanding & explanation
   * Strictly separates model prediction/confidence from Gemini explanation.
   */
  detectDisease: async (imageFile, farmerId = null, language = 'en', cropName = 'Crop') => {
    if (!imageFile) {
      throw new Error('Please upload a crop leaf image before analyzing.');
    }

    const resolvedMime = inferImageMimeType(imageFile);
    if (!resolvedMime) {
      throw new Error('Unsupported image format. Please upload JPG, PNG, or WEBP.');
    }

    // Stage 1: Try PlantVillage MobileNetV2 Classifier if configured/running
    let modelPrediction = null;
    let classifierError = null;
    try {
      modelPrediction = await tryMobileNetClassification(imageFile, language);
    } catch (err) {
      classifierError = err?.message || 'PlantVillage MobileNetV2 microservice unreachable';
      console.warn('MobileNetV2 classifier unavailable:', classifierError);
    }

    // Stage 2: Try Secure Gemini Vision Edge Function (`disease_analyze`) when authenticated
    let visionResult = null;
    let visionError = null;
    let visionCode = '';

    const isDemoUser = farmerId === 'demo-farmer-001';
    const { data: sessionData } = await supabase.auth.getSession();
    const hasAuthSession = Boolean(!isDemoUser && sessionData?.session?.access_token);

    if (hasAuthSession) {
      try {
        const { imageBase64, mimeType } = await encodeImageForEdgeFunction(imageFile);
        const { data, error } = await supabase.functions.invoke('disease_analyze', {
          body: {
            imageBase64,
            mimeType,
            language: language || 'en',
            modelPrediction: modelPrediction
              ? {
                  crop: modelPrediction.crop,
                  disease: modelPrediction.disease,
                  rawClass: modelPrediction.rawClass,
                  confidence: modelPrediction.confidence,
                  isUncertain: modelPrediction.isUncertain,
                  modelVersion: modelPrediction.modelVersion
                }
              : null
          }
        });

        if (error) {
          const parsedErr = await extractFunctionError(error);
          visionError = parsedErr?.error || error.message;
          visionCode = parsedErr?.code || '';
        } else if (data && data.success === false) {
          visionError = data.error;
          visionCode = data.code || '';
        } else if (data?.success && data?.analysis) {
          visionResult = data;
        }
      } catch (err) {
        visionError = err?.message || 'Failed to reach Image Analyzer Edge Function.';
      }
    } else if (!modelPrediction) {
      throw new Error(
        language === 'mr'
          ? 'इमेज अ‍ॅनालायझर वापरण्यासाठी कृपया तुमच्या ईमेल खात्याने साइन इन करा (तुम्ही सध्या डेमो मोडमध्ये आहात आणि स्थानिक MobileNetV2 सेवा बंद आहे).'
          : language === 'hi'
          ? 'इमेज एनालाइज़र उपयोग करने के लिए कृपया अपने ईमेल खाते से साइन इन करें (आप अभी डेमो मोड में हैं और स्थानीय MobileNetV2 सेवा बंद है)।'
          : 'Please sign in with an email account to analyze leaf images using cloud Gemini Vision (you are in Demo mode and the local MobileNetV2 microservice is offline).'
      );
    }

    if (!modelPrediction && !visionResult) {
      throw new Error(formatDiseaseAnalyzeError(visionError || classifierError, visionCode));
    }

    const finalResult = mergeDiseaseAnalysisResult({
      modelPrediction,
      visionResult,
      cropHint: cropName,
      language
    });

    // Persist verified/clear detection record and alert
    if (farmerId && finalResult && !finalResult.isUncertain) {
      const isHealthy = /\bhealthy\b|निरोगी|स्वस्थ/i.test(String(finalResult.disease || ''));
      if (farmerId === 'demo-farmer-001') {
        const demoRecord = {
          id: 'demo-dis-' + Date.now(),
          farmer_id: farmerId,
          detected_disease: finalResult.disease,
          crop: finalResult.crop || cropName,
          confidence_score: finalResult.confidence,
          severity: finalResult.severity,
          recommended_action: finalResult.recommendedAction,
          detected_at: new Date().toISOString()
        };
        try {
          const existing = JSON.parse(localStorage.getItem('krishisetu_demo_diseases') || '[]');
          existing.unshift(demoRecord);
          localStorage.setItem('krishisetu_demo_diseases', JSON.stringify(existing));
        } catch (e) {}

        if (!isHealthy && finalResult.hasModelPrediction) {
          await alertService.createAlert({
            farmerId,
            alertType: 'pest',
            priority: finalResult.severity === 'High' ? 'High' : 'Medium',
            message: `Disease Diagnosed: ${finalResult.disease} in ${finalResult.crop || cropName}. Confidence: ${finalResult.confidence}%. Action: ${finalResult.recommendedAction}`
          }).catch(() => {});
        }
      } else {
        try {
          const storedLabel = finalResult.hasModelPrediction
            ? finalResult.disease
            : `Visual Observation: ${finalResult.disease}`;

          await supabase.from('disease_detections').insert({
            farmer_id: farmerId,
            detected_disease: storedLabel,
            confidence_score: finalResult.hasModelPrediction ? finalResult.confidence : null,
            severity: finalResult.severity,
            recommended_action: finalResult.recommendedAction
          });

          if (!isHealthy && finalResult.hasModelPrediction) {
            await alertService.createAlert({
              farmerId,
              alertType: 'pest',
              priority: finalResult.severity === 'High' ? 'High' : 'Medium',
              message: `Disease Diagnosed: ${finalResult.disease} in ${finalResult.crop || cropName}. Confidence: ${finalResult.confidence}%. Action: ${finalResult.recommendedAction}`
            }).catch(alertErr => console.warn('Could not auto-insert alert:', alertErr));
          }
        } catch (dbErr) {
          console.warn('Could not persist disease detection record to Supabase:', dbErr);
        }
      }
    }

    return finalResult;
  },

  // Query detection history for a farmer
  getDiseaseHistory: async (farmerId) => {
    if (!farmerId) return [];
    if (farmerId === 'demo-farmer-001') {
      try {
        const stored = localStorage.getItem('krishisetu_demo_diseases');
        if (stored) return JSON.parse(stored);
      } catch (e) {}
      return [
        {
          id: 'demo-dis-1',
          farmer_id: 'demo-farmer-001',
          detected_disease: 'Early Blight',
          crop: 'Tomato',
          confidence_score: 94.2,
          severity: 'Moderate',
          recommended_action: 'Apply copper-based fungicide (Mancozeb 75% WP @ 2g/L water) in early morning.',
          detected_at: new Date(Date.now() - 86400000 * 2).toISOString()
        }
      ];
    }

    try {
      const { data, error } = await supabase
        .from('disease_detections')
        .select('*')
        .eq('farmer_id', farmerId)
        .order('detected_at', { ascending: false });

      if (error) throw error;
      return data || [];
    } catch (err) {
      console.error('Error fetching disease detection history:', err);
      return [];
    }
  },

  // Check health of MobileNetV2 microservice AND cloud Gemini Vision availability
  checkHealth: async () => {
    let classifierStatus = { isOnline: false, model_loaded: false };
    const attemptPing = async (timeoutMs) => {
      const controller = new AbortController();
      const timeoutId = setTimeout(() => controller.abort(), timeoutMs);
      try {
        const res = await fetch(`${AI_API_BASE_URL}/health`, { signal: controller.signal });
        if (res.ok) {
          const data = await res.json();
          return { isOnline: true, ...data };
        }
        return null;
      } catch {
        return null;
      } finally {
        clearTimeout(timeoutId);
      }
    };

    const pingTimeout = IS_LOCAL_AI_URL ? 15000 : 15000;
    const first = await attemptPing(pingTimeout);
    if (first) {
      classifierStatus = first;
    } else {
      const retry = await attemptPing(IS_LOCAL_AI_URL ? 20000 : 25000);
      if (retry) classifierStatus = retry;
    }

    let visionAvailable = false;
    let isDemoUser = false;
    try {
      const demoStored = localStorage.getItem('krishisetu_demo_user');
      if (demoStored) isDemoUser = true;
    } catch {}

    try {
      const { data: sessionData } = await supabase.auth.getSession();
      visionAvailable = Boolean(!isDemoUser && sessionData?.session?.access_token);
    } catch {}

    return {
      ...classifierStatus,
      classifierOnline: Boolean(classifierStatus.isOnline && classifierStatus.model_loaded),
      visionAvailable,
      isDemoUser,
      isOnline: Boolean((classifierStatus.isOnline && classifierStatus.model_loaded) || visionAvailable)
    };
  }
};
