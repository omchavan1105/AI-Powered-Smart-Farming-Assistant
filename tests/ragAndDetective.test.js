import test from 'node:test';
import assert from 'node:assert/strict';
import { retrieveAgriKnowledge } from '../src/services/ragService.js';
import { runCropDetective } from '../src/services/cropDetectiveEngine.js';

test('retrieveAgriKnowledge retrieves English and Marathi domain sources with metadata', () => {
  const en = retrieveAgriKnowledge('Tomato leaves have dark concentric rings and yellow halo');
  assert.equal(en.isGrounded, true);
  assert.equal(en.chunks[0].id, 'KB-DIS-01');
  assert.ok(en.citations[0].source.includes('ICAR'));

  const mr = retrieveAgriKnowledge('माझ्या मातीचा सामू ५.२ आहे आणि पाणी साचून राहते');
  assert.equal(mr.isGrounded, true);
  assert.ok(mr.chunks.some(c => c.id === 'KB-SOIL-01'));
});

test('retrieveAgriKnowledge refuses to ground out-of-scope non-agricultural queries', () => {
  const oos = retrieveAgriKnowledge('Predict tomorrow stock market cryptocurrency price');
  assert.equal(oos.isGrounded, false);
  assert.equal(oos.chunks.length, 0);
});

test('runCropDetective never confirms an uncertain (<60%) MobileNetV2 prediction', () => {
  const res = runCropDetective({
    diseaseResult: { disease: 'Uncertain / Inconclusive', crop: 'Unknown', confidence: 48.2, isUncertain: true, isRealAI: true },
    symptomAnswers: { leafSpotPattern: 'water_soaked', undersideMold: 'yes', spreadSpeed: 'rapid_48h' },
    weatherContext: { temp: 22, humidity: 88, rainProb: 80 },
    language: 'en'
  });

  assert.equal(res.isConfirmedDiagnosis, false);
  assert.equal(res.isVisuallyUncertain, true);
  assert.match(res.diagnosisStatus, /Inconclusive/i);
  assert.ok(res.nextSteps.some(s => /Do NOT apply chemical sprays/i.test(s)));
  assert.ok(res.retrievedKnowledge.length > 0);
});

test('runCropDetective detects visual-symptom conflict when farmer reports Late Blight mold under Healthy/Early Blight scan', () => {
  const res = runCropDetective({
    diseaseResult: {
      disease: 'Early Blight',
      rawClass: 'Tomato___Early_Blight',
      crop: 'Tomato',
      confidence: 82.0,
      isUncertain: false,
      isRealAI: true
    },
    symptomAnswers: { leafSpotPattern: 'water_soaked', undersideMold: 'yes', spreadSpeed: 'rapid_48h', recentHumidityRain: 'wet_humid' },
    weatherContext: { temp: 21, humidity: 90, rainProb: 75 },
    language: 'en'
  });

  assert.equal(res.symptomConflict, true);
  assert.equal(res.isConfirmedDiagnosis, false);
  assert.match(res.diagnosisStatus, /Conflict/i);
});
