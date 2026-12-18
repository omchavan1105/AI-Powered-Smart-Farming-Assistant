import test from 'node:test';
import assert from 'node:assert/strict';
import { formatDiseaseAnalyzeError, mergeDiseaseAnalysisResult } from '../src/services/diseaseErrorHelper.js';

test('mergeDiseaseAnalysisResult keeps MobileNetV2 confidence strictly separated from Gemini Vision explanation', () => {
  const merged = mergeDiseaseAnalysisResult({
    modelPrediction: {
      disease: 'Early Blight',
      rawClass: 'Tomato___Early_Blight',
      crop: 'Tomato',
      confidence: 88.4,
      severity: 'Moderate',
      isUncertain: false,
      modelVersion: '2.0.0-mobilenetv2',
      isRealAI: true
    },
    visionResult: {
      model: 'gemini-3.5-flash-lite',
      analysis: {
        is_crop_leaf: true,
        is_image_clear: true,
        identified_crop: 'Tomato',
        visual_observations: ['Concentric dark brown rings with yellow halo on lower leaf'],
        likely_condition: 'Early Blight visual pattern matches Alternaria',
        causes: 'Fungal infection by Alternaria solani in warm humid weather.',
        treatment_measures: 'Remove infected lower leaves and consult KVK before fungicide spray.',
        preventive_measures: 'Use drip irrigation and crop rotation.',
        clarity_warning: null
      }
    },
    language: 'en'
  });

  assert.equal(merged.hasModelPrediction, true);
  assert.equal(merged.disease, 'Early Blight');
  assert.equal(merged.confidence, 88.4);
  assert.equal(merged.analysisSource, 'mobilenetv2+gemini_vision');
  assert.match(merged.causes, /Alternaria solani/);
});

test('mergeDiseaseAnalysisResult never invents confidence score when MobileNetV2 is offline', () => {
  const merged = mergeDiseaseAnalysisResult({
    modelPrediction: null,
    visionResult: {
      model: 'gemini-3.5-flash-lite',
      analysis: {
        is_crop_leaf: true,
        is_image_clear: true,
        identified_crop: 'Tomato',
        visual_observations: ['Dark brown concentric spots on foliage'],
        likely_condition: 'Fungal leaf spot (resembles Early Blight — unconfirmed by classifier)',
        causes: 'Alternaria fungus favored by warm humidity.',
        treatment_measures: 'Prune affected leaves and verify with KVK.',
        preventive_measures: 'Avoid overhead irrigation.',
        clarity_warning: null
      }
    },
    language: 'en'
  });

  assert.equal(merged.hasModelPrediction, false);
  assert.equal(merged.confidence, null);
  assert.equal(merged.crop, 'Tomato');
  assert.equal(merged.analysisSource, 'gemini_vision');
  assert.equal(merged.isUncertain, false);
});

test('mergeDiseaseAnalysisResult flags non-leaf / unclear images clearly', () => {
  const merged = mergeDiseaseAnalysisResult({
    modelPrediction: null,
    visionResult: {
      model: 'gemini-3.5-flash-lite',
      analysis: {
        is_crop_leaf: false,
        is_image_clear: false,
        identified_crop: null,
        visual_observations: ['No plant leaf visible in image'],
        likely_condition: 'Cannot identify',
        causes: 'Not a crop leaf.',
        treatment_measures: 'Upload a clear close-up photo of a crop leaf.',
        preventive_measures: 'Capture in daylight.',
        clarity_warning: 'This does not appear to be a crop leaf photo.'
      }
    },
    language: 'mr'
  });

  assert.equal(merged.isUncertain, true);
  assert.equal(merged.confidence, null);
  assert.match(merged.visionExplanation.clarityWarning, /crop leaf/i);
});

test('formatDiseaseAnalyzeError gives actionable messages for auth, config, and format errors', () => {
  assert.match(formatDiseaseAnalyzeError('Unauthorized', 'UNAUTHORIZED'), /sign in with an email account/i);
  assert.match(formatDiseaseAnalyzeError('Missing key', 'MISSING_GEMINI_KEY'), /GEMINI_API_KEY/i);
  assert.match(formatDiseaseAnalyzeError('Bad file', 'UNSUPPORTED_FORMAT'), /JPG, PNG, or WEBP/i);
});
