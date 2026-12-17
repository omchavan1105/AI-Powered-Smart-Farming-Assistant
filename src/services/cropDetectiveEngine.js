/**
 * AI Crop Detective Engine — KrishiSetu
 *
 * Cross-references:
 * 1. MobileNetV2 disease prediction (rawClass, confidence, isUncertain)
 * 2. Farmer-reported field symptom answers (spot pattern, underside mold, spread speed, humidity)
 * 3. Live weather context (humidity %, rain probability, temperature)
 * 4. Retrieved reviewed agriculture knowledge (RAG citations from ICAR / MPKV / CPRI)
 *
 * Safety policy: Never presents an uncertain (<60%) or conflicting visual prediction as a confirmed diagnosis.
 */

import { retrieveAgriKnowledge } from './ragService.js';

const DIFFERENTIAL_PROFILES = [
  {
    rawClass: 'Tomato___Late_Blight',
    name: 'Late Blight (Tomato / Potato)',
    cropKeywords: ['tomato', 'potato'],
    docId: 'KB-DIS-02',
    spotMatch: 'water_soaked',
    moldBonus: true,
    fastSpreadBonus: true,
    humidBonus: true
  },
  {
    rawClass: 'Tomato___Early_Blight',
    name: 'Early Blight (Tomato / Potato)',
    cropKeywords: ['tomato', 'potato'],
    docId: 'KB-DIS-01',
    spotMatch: 'target_rings',
    moldBonus: false,
    fastSpreadBonus: false,
    humidBonus: false
  },
  {
    rawClass: 'Tomato___Bacterial_Spot',
    name: 'Bacterial Spot (Tomato)',
    cropKeywords: ['tomato'],
    docId: 'KB-DIS-03',
    spotMatch: 'greasy_scab',
    moldBonus: false,
    fastSpreadBonus: false,
    humidBonus: true
  },
  {
    rawClass: 'Potato___Late_Blight',
    name: 'Potato Late Blight',
    cropKeywords: ['potato'],
    docId: 'KB-DIS-02',
    spotMatch: 'water_soaked',
    moldBonus: true,
    fastSpreadBonus: true,
    humidBonus: true
  },
  {
    rawClass: 'Potato___Early_Blight',
    name: 'Potato Early Blight',
    cropKeywords: ['potato'],
    docId: 'KB-DIS-04',
    spotMatch: 'target_rings',
    moldBonus: false,
    fastSpreadBonus: false,
    humidBonus: false
  },
  {
    rawClass: 'Corn___Common_Rust',
    name: 'Maize / Corn Common Rust',
    cropKeywords: ['corn', 'maize'],
    docId: 'KB-DIS-05',
    spotMatch: 'powdery_pustules',
    moldBonus: false,
    fastSpreadBonus: false,
    humidBonus: true
  }
];

function buildSymptomQuery(diseaseResult, symptomAnswers) {
  const parts = [];
  if (diseaseResult?.crop && diseaseResult.crop !== 'Unknown') parts.push(diseaseResult.crop);
  if (diseaseResult?.disease && !diseaseResult.isUncertain) parts.push(diseaseResult.disease);
  const patternText = {
    target_rings: 'target board concentric rings lower leaves yellowing early blight',
    water_soaked: 'water-soaked dark lesions late blight rapid spread',
    greasy_scab: 'greasy bacterial spot raised scab fruit spots',
    powdery_pustules: 'orange powdery pustules corn rust',
    no_spots: 'healthy plant scouting prevention'
  };
  if (symptomAnswers?.leafSpotPattern && patternText[symptomAnswers.leafSpotPattern]) {
    parts.push(patternText[symptomAnswers.leafSpotPattern]);
  }
  if (symptomAnswers?.undersideMold === 'yes') {
    parts.push('white mold underside humid phytophthora');
  }
  if (symptomAnswers?.recentHumidityRain === 'wet_humid') {
    parts.push('rain humid spray window');
  }
  return parts.join(' ').trim() || 'crop disease scouting prevention';
}

export function runCropDetective({
  diseaseResult,
  symptomAnswers = {},
  weatherContext = null,
  language = 'en'
}) {
  const isModelValid = Boolean(diseaseResult && diseaseResult.isRealAI);
  const visualConfidence = Number(diseaseResult?.confidence || 0);
  const isVisuallyUncertain = !isModelValid || Boolean(diseaseResult?.isUncertain) || visualConfidence < 60;

  // Weather normalization (supports current object or forecast array)
  const wObj = Array.isArray(weatherContext) ? weatherContext[0] : weatherContext;
  const humidity = wObj?.humidity ?? null;
  const rainProb = wObj?.rainProb ?? null;
  const temp = wObj?.temp ?? null;
  const isWetWeather =
    symptomAnswers.recentHumidityRain === 'wet_humid' ||
    (humidity !== null && humidity >= 75) ||
    (rainProb !== null && rainProb >= 50);

  // Retrieve relevant agricultural knowledge via RAG
  const ragQuery = buildSymptomQuery(diseaseResult, symptomAnswers);
  const ragResult = retrieveAgriKnowledge(ragQuery, {
    topK: 3,
    topicHint: 'disease',
    cropHint: diseaseResult?.crop !== 'Unknown' ? diseaseResult?.crop : null
  });

  const supportingEvidence = [];
  if (isModelValid) {
    supportingEvidence.push(
      isVisuallyUncertain
        ? `MobileNetV2 visual scan was inconclusive (${visualConfidence}% confidence; below 60% confirmation threshold).`
        : `MobileNetV2 (${diseaseResult.modelVersion || 'CNN'}) predicted ${diseaseResult.disease} in ${diseaseResult.crop} (${visualConfidence}% confidence).`
    );
  } else {
    supportingEvidence.push('AI image prediction was unavailable; differential assessment relies on reported field symptoms and weather.');
  }

  if (symptomAnswers.leafSpotPattern && symptomAnswers.leafSpotPattern !== 'unsure') {
    supportingEvidence.push(`Farmer symptom observation: leaf pattern reported as "${symptomAnswers.leafSpotPattern.replace(/_/g, ' ')}".`);
  }
  if (symptomAnswers.undersideMold === 'yes') {
    supportingEvidence.push('White fuzzy mold reported on leaf undersides (strong indicator for Oomycete / Late Blight).');
  }
  if (symptomAnswers.spreadSpeed === 'rapid_48h') {
    supportingEvidence.push('Rapid spread within 24-48 hours reported.');
  }
  if (wObj) {
    const wParts = [];
    if (temp !== null) wParts.push(`${temp}°C`);
    if (humidity !== null) wParts.push(`${humidity}% RH`);
    if (rainProb !== null) wParts.push(`${rainProb}% rain probability`);
    if (wParts.length > 0) {
      supportingEvidence.push(`Local weather context: ${wParts.join(', ')}.`);
    }
  }

  // Score differential causes by fusing model signal + symptom alignment + weather
  const cropLower = String(diseaseResult?.crop || '').toLowerCase();
  const possibleCauses = DIFFERENTIAL_PROFILES.map((profile) => {
    let score = 0;
    const evidence = [];

    if (!isVisuallyUncertain && diseaseResult?.rawClass === profile.rawClass) {
      score += 45;
      evidence.push(`Matches MobileNetV2 prediction (${visualConfidence}%)`);
    } else if (!isVisuallyUncertain && diseaseResult?.topProbabilities?.[profile.rawClass]) {
      const altProb = diseaseResult.topProbabilities[profile.rawClass];
      if (altProb >= 15) {
        score += Math.round(altProb * 0.4);
        evidence.push(`Secondary CNN probability: ${altProb}%`);
      }
    }

    if (cropLower && cropLower !== 'unknown' && profile.cropKeywords.some(k => cropLower.includes(k))) {
      score += 10;
    }

    if (symptomAnswers.leafSpotPattern === profile.spotMatch) {
      score += 25;
      evidence.push('Matches farmer-reported leaf lesion pattern');
    }
    if (profile.moldBonus && symptomAnswers.undersideMold === 'yes') {
      score += 20;
      evidence.push('Underside white fungal growth supports Oomycete blight');
    }
    if (profile.fastSpreadBonus && symptomAnswers.spreadSpeed === 'rapid_48h') {
      score += 10;
      evidence.push('Matches rapid 48-hour spread profile');
    }
    if (profile.humidBonus && isWetWeather) {
      score += 10;
      evidence.push('Favored by humid / rainy conditions');
    }

    return {
      rawClass: profile.rawClass,
      name: profile.name,
      score,
      docId: profile.docId,
      evidence
    };
  })
    .filter(c => c.score >= 15)
    .sort((a, b) => b.score - a.score)
    .slice(0, 3)
    .map((c) => ({
      ...c,
      likelihood: c.score >= 70 ? 'High Alignment' : c.score >= 40 ? 'Moderate Alignment' : 'Low / Exploratory'
    }));

  // Detect conflict between CNN and critical field symptoms (e.g., Late Blight symptoms while CNN predicts Healthy/Early Blight)
  const topCause = possibleCauses[0] || null;
  const symptomConflict =
    !isVisuallyUncertain &&
    topCause &&
    diseaseResult?.rawClass &&
    topCause.rawClass !== diseaseResult.rawClass &&
    topCause.score >= 45;

  const isConfirmedDiagnosis =
    !isVisuallyUncertain &&
    !symptomConflict &&
    diseaseResult?.disease !== 'Healthy Plant' &&
    (!symptomAnswers.leafSpotPattern || symptomAnswers.leafSpotPattern === 'unsure' || (topCause && topCause.score >= 60));

  let diagnosisStatus;
  if (isVisuallyUncertain) {
    diagnosisStatus = 'Inconclusive — Visual Confidence Insufficient (Never Treat as Confirmed)';
  } else if (symptomConflict) {
    diagnosisStatus = 'Visual & Symptom Conflict — Field Inspection Required';
  } else if (diseaseResult?.disease === 'Healthy Plant' && symptomAnswers.leafSpotPattern && symptomAnswers.leafSpotPattern !== 'no_spots' && symptomAnswers.leafSpotPattern !== 'unsure') {
    diagnosisStatus = 'Symptoms Reported Despite Healthy Scan — Retake Close-Up & Inspect';
  } else if (diseaseResult?.disease === 'Healthy Plant') {
    diagnosisStatus = 'Healthy Scan Supported — Continue Routine Monitoring';
  } else {
    diagnosisStatus = 'Consistent With Visual + Symptom Evidence';
  }

  // Next Steps (safety-first, weather-aware)
  const nextSteps = [];
  if (isVisuallyUncertain || symptomConflict) {
    nextSteps.push('Do NOT apply chemical sprays based on an inconclusive or conflicting scan.');
    nextSteps.push('Retake 2–3 sharp daylight photos of both upper and lower leaf surfaces on a plain background.');
    nextSteps.push('Consult your local Krishi Vigyan Kendra (KVK) or agricultural extension officer for physical confirmation.');
  } else if (diseaseResult?.disease === 'Healthy Plant') {
    nextSteps.push('No curative fungicide/bactericide spray is needed right now.');
    nextSteps.push('Inspect 10–15 plants twice a week and maintain clean spacing & weed-free bunds [KB-DIS-06].');
  } else {
    if (rainProb !== null && rainProb > 50) {
      nextSteps.push(`Rain probability is ${rainProb}% — wait for a dry 4–6 hour window before any foliar spray [KB-WTH-01].`);
    }
    nextSteps.push(diseaseResult.recommendedAction || 'Follow ICAR/MPKV-recommended integrated management and verify dosages on the official CIBRC product label [KB-PEST-03].');
    nextSteps.push('Remove and safely destroy heavily infected lower leaves away from irrigation channels.');
  }

  return {
    diagnosisStatus,
    isConfirmedDiagnosis,
    isVisuallyUncertain,
    symptomConflict,
    possibleCauses,
    supportingEvidence,
    retrievedKnowledge: ragResult.chunks.map(c => ({
      id: c.id,
      title: c.title,
      source: c.source,
      summary: language === 'mr' ? c.mr : c.en,
      score: c.relevanceScore
    })),
    nextSteps,
    safetyDisclaimer: 'AI Crop Detective is a decision-support aid. Never treat uncertain predictions (<60%) or conflicting field observations as confirmed diagnoses without KVK / agronomist verification.'
  };
}
