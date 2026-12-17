import { supabase } from '../lib/supabase';
import { alertService } from './alertService';

const AI_API_BASE_URL = import.meta.env.VITE_AI_SERVICE_URL || 'http://localhost:8000';

export const diseaseService = {
  /**
   * Analyzes crop leaf image using the real Python FastAPI AI/ML microservice.
   * Gracefully falls back to localized demo inference if microservice is offline.
   */
  detectDisease: async (imageFile, farmerId = null, language = 'en', cropName = 'Crop') => {
    let prediction = null;

    try {
      const formData = new FormData();
      formData.append('file', imageFile);

      const controller = new AbortController();
      const timeoutId = setTimeout(() => controller.abort(), 45000);

      const response = await fetch(`${AI_API_BASE_URL}/predict/disease?language=${encodeURIComponent(language)}`, {
        method: 'POST',
        body: formData,
        signal: controller.signal
      });

      clearTimeout(timeoutId);

      if (response.ok) {
        const data = await response.json();
        prediction = {
          disease: data.disease,
          rawClass: data.raw_class || null,
          confidence: data.confidence,
          crop: data.crop,
          severity: data.severity,
          symptoms: data.symptoms || [],
          recommendedAction: data.recommended_action || '',
          prevention: data.prevention || '',
          isUncertain: data.is_uncertain || false,
          modelVersion: data.model_version || null,
          topProbabilities: data.top_probabilities || null,
          isRealAI: true
        };
      } else {
        const errData = await response.json().catch(() => ({}));
        throw new Error(errData.detail || `Server returned ${response.status}`);
      }
    } catch (err) {
      console.warn("AI Microservice offline or unreachable:", err.message);
      
      // Honest error — do NOT return a fake diagnosis
      prediction = {
        disease: "AI Service Unavailable",
        confidence: 0,
        crop: cropName || "Unknown",
        severity: "Unknown",
        symptoms: ["The AI disease detection service is temporarily unreachable or waking up from idle sleep."],
        recommendedAction: "Please wait 20-30 seconds for the AI engine to wake up and try again. For urgent crop issues, consult your local Krishi Vigyan Kendra (KVK) officer.",
        prevention: "Ensure clear leaf photos are uploaded once the AI service status indicator turns green.",
        isUncertain: true,
        isRealAI: false
      };
    }

    // Persist detection record and auto-trigger Alert to Supabase / Local storage
    if (farmerId && prediction && !prediction.isUncertain) {
      if (farmerId === 'demo-farmer-001') {
        const demoRecord = {
          id: 'demo-dis-' + Date.now(),
          farmer_id: farmerId,
          detected_disease: prediction.disease,
          crop: prediction.crop || cropName,
          confidence_score: prediction.confidence,
          severity: prediction.severity,
          recommended_action: prediction.recommendedAction,
          detected_at: new Date().toISOString()
        };
        try {
          const existing = JSON.parse(localStorage.getItem('krishisetu_demo_diseases') || '[]');
          existing.unshift(demoRecord);
          localStorage.setItem('krishisetu_demo_diseases', JSON.stringify(existing));
        } catch (e) {}

        if (prediction.disease !== 'Healthy Plant') {
          await alertService.createAlert({
            farmerId,
            alertType: 'pest',
            priority: prediction.severity === 'High' ? 'High' : 'Medium',
            message: `Disease Diagnosed: ${prediction.disease} in ${prediction.crop || cropName}. Confidence: ${prediction.confidence}%. Action: ${prediction.recommendedAction}`
          }).catch(() => {});
        }
      } else {
        try {
          await supabase.from('disease_detections').insert({
            farmer_id: farmerId,
            detected_disease: prediction.disease,
            confidence_score: prediction.confidence,
            severity: prediction.severity,
            recommended_action: prediction.recommendedAction
          });

          // If active disease identified (not healthy), auto-generate high/medium priority alert
          if (prediction.disease !== 'Healthy Plant') {
            await alertService.createAlert({
              farmerId,
              alertType: 'pest',
              priority: prediction.severity === 'High' ? 'High' : 'Medium',
              message: `Disease Diagnosed: ${prediction.disease} in ${prediction.crop || cropName}. Confidence: ${prediction.confidence}%. Action: ${prediction.recommendedAction}`
            }).catch(alertErr => console.warn("Could not auto-insert alert:", alertErr));
          }
        } catch (dbErr) {
          console.warn("Could not persist disease detection record to Supabase:", dbErr);
        }
      }
    }

    return prediction;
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
      console.error("Error fetching disease detection history:", err);
      return [];
    }
  },

  // Check health of Python FastAPI microservice (supports Render free-tier cold starts)
  checkHealth: async () => {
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

    const first = await attemptPing(25000);
    if (first) return first;
    // One cold-start retry for sleeping free-tier containers
    const retry = await attemptPing(35000);
    return retry || { isOnline: false };
  }
};
