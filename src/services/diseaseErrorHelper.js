/**
 * Pure Disease Analyzer helpers (Node-testable without browser/Vite env).
 * Enforces strict separation between PlantVillage MobileNetV2 model predictions
 * (which carry numeric confidence) and Gemini Vision observations/explanations
 * (which NEVER invent disease classifications or confidence scores).
 */

export function formatDiseaseAnalyzeError(rawError, code = '') {
  const msg = String(rawError || '').trim();
  const lower = msg.toLowerCase();
  const upperCode = String(code || '').toUpperCase();

  if (upperCode === 'UNAUTHORIZED' || lower.includes('unauthorized') || lower.includes('invalid jwt')) {
    return 'Please sign in with an email account to analyze leaf images using cloud Gemini Vision (or start the local MobileNetV2 AI microservice).';
  }
  if (upperCode === 'MISSING_GEMINI_KEY' || lower.includes('gemini_api_key is not configured')) {
    return 'Image Analyzer server configuration error: GEMINI_API_KEY is not configured in Supabase Edge Function Secrets.';
  }
  if (upperCode === 'INVALID_GEMINI_KEY' || lower.includes('api key not valid') || lower.includes('permission_denied')) {
    return 'Gemini Vision authentication failed: please verify GEMINI_API_KEY in Supabase Secrets.';
  }
  if (upperCode === 'GEMINI_RATE_LIMITED' || lower.includes('resource_exhausted') || lower.includes('429')) {
    return 'Image Analyzer is temporarily rate-limited by Gemini. Please wait a moment and retry.';
  }
  if (upperCode === 'UNSUPPORTED_FORMAT' || lower.includes('unsupported image format')) {
    return 'Unsupported image format. Please upload a JPG, PNG, or WEBP leaf photo.';
  }
  if (upperCode === 'FILE_TOO_LARGE' || lower.includes('too large')) {
    return 'Image file is too large. Please upload an image under 6MB.';
  }
  if (upperCode === 'GEMINI_TIMEOUT' || lower.includes('timed out')) {
    return 'Image analysis timed out. Please check your internet connection and try again.';
  }
  if (msg) {
    return `Image analysis error: ${msg}`;
  }
  return 'Unable to analyze this image right now. Please try again.';
}

/**
 * Combines optional MobileNetV2 model prediction with optional Gemini Vision explanation
 * while strictly keeping classification and explanation separated.
 */
export function mergeDiseaseAnalysisResult({
  modelPrediction = null,
  visionResult = null,
  cropHint = null,
  language = 'en'
}) {
  const hasModelPrediction = Boolean(modelPrediction && modelPrediction.isRealAI);
  const vision = visionResult?.analysis || null;
  const visionModel = visionResult?.model || null;

  if (!hasModelPrediction && !vision) {
    return null;
  }

  const visionObservations = Array.isArray(vision?.visual_observations) && vision.visual_observations.length > 0
    ? vision.visual_observations
    : null;

  const isLeaf = vision ? vision.is_crop_leaf !== false : true;
  const isClear = vision ? vision.is_image_clear !== false : true;

  if (hasModelPrediction) {
    const resolvedCrop =
      modelPrediction.crop && modelPrediction.crop !== 'Unknown'
        ? modelPrediction.crop
        : vision?.identified_crop || cropHint || 'Unknown';

    return {
      // Stage 1: Model-supported classification (MobileNetV2)
      hasModelPrediction: true,
      disease: modelPrediction.disease,
      rawClass: modelPrediction.rawClass || null,
      confidence: modelPrediction.confidence, // Strictly from MobileNetV2 only
      crop: resolvedCrop,
      severity: modelPrediction.severity || 'Unknown',
      isUncertain: Boolean(modelPrediction.isUncertain) || !isLeaf || !isClear,
      modelVersion: modelPrediction.modelVersion || '2.0.0-mobilenetv2',
      topProbabilities: modelPrediction.topProbabilities || null,
      isRealAI: true,
      analysisSource: vision ? 'mobilenetv2+gemini_vision' : 'mobilenetv2',

      // Stage 2: Explanation & Agronomic Guidance (Gemini Vision if available, else MobileNetV2 localized advisory)
      symptoms: visionObservations || modelPrediction.symptoms || [],
      causes: vision?.causes || null,
      recommendedAction: vision?.treatment_measures || modelPrediction.recommendedAction || '',
      prevention: vision?.preventive_measures || modelPrediction.prevention || '',
      visionExplanation: vision
        ? {
            isCropLeaf: isLeaf,
            isImageClear: isClear,
            identifiedCrop: vision.identified_crop || null,
            likelyCondition: vision.likely_condition || null,
            visualObservations: visionObservations || [],
            causes: vision.causes || null,
            treatmentMeasures: vision.treatment_measures || null,
            preventiveMeasures: vision.preventive_measures || null,
            clarityWarning: vision.clarity_warning || null,
            model: visionModel
          }
        : null
    };
  }

  // MobileNetV2 offline -> Gemini Vision image understanding only (NO fabricated disease prediction or confidence!)
  const unclearLabel = {
    en: !isLeaf ? 'Not a Crop Leaf / Unidentified Image' : 'Unclear Image — Visual Assessment Inconclusive',
    hi: !isLeaf ? 'फसल की पत्ती नहीं / अपरिचित छवि' : 'अस्पष्ट छवि — पहचान अनिश्चित',
    mr: !isLeaf ? 'पिकाचे पान नाही / अस्पष्ट प्रतिमा' : 'अस्पष्ट प्रतिमा — निश्चित निदान नाही'
  }[language] || 'Unclear Image';

  const isHealthyVisual = Boolean(
    isLeaf &&
    isClear &&
    typeof vision?.likely_condition === 'string' &&
    /\bhealthy\b|निरोगी|स्वस्थ/i.test(vision.likely_condition)
  );

  return {
    hasModelPrediction: false,
    disease: !isLeaf || !isClear ? unclearLabel : (vision?.likely_condition || unclearLabel),
    rawClass: null,
    confidence: null, // NEVER invent a numeric confidence score without MobileNetV2!
    crop: vision?.identified_crop || null,
    severity: !isLeaf || !isClear ? 'Unknown' : isHealthyVisual ? 'Low' : 'Needs Verification',
    isUncertain: !isLeaf || !isClear,
    modelVersion: null,
    topProbabilities: null,
    isRealAI: true,
    analysisSource: 'gemini_vision',

    symptoms: visionObservations || [],
    causes: vision?.causes || null,
    recommendedAction: vision?.treatment_measures || '',
    prevention: vision?.preventive_measures || '',
    visionExplanation: {
      isCropLeaf: isLeaf,
      isImageClear: isClear,
      identifiedCrop: vision?.identified_crop || null,
      likelyCondition: vision?.likely_condition || null,
      visualObservations: visionObservations || [],
      causes: vision?.causes || null,
      treatmentMeasures: vision?.treatment_measures || null,
      preventiveMeasures: vision?.preventive_measures || null,
      clarityWarning: vision?.clarity_warning || null,
      model: visionModel
    }
  };
}
