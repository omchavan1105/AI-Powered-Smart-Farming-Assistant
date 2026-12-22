/**
 * Deterministic Seed & Crop Knowledge Engine — KrishiSetu
 *
 * Pure functions for multilingual search + autocomplete, transparent rule-based
 * farm suitability analysis ("Is This Crop Suitable for My Farm?"), and
 * 2-to-3 crop side-by-side comparison.
 *
 * Zero fabricated data, zero randomness, 100% Node-testable.
 */

export function getLocalizedValue(value, lang = 'en') {
  if (value == null) return '';
  if (typeof value === 'string') return value;
  return value[lang] || value.en || value.mr || value.hi || '';
}

function normalizeText(str) {
  return String(str || '')
    .toLowerCase()
    .normalize('NFKD')
    .replace(/\s+/g, ' ')
    .trim();
}

/**
 * Search crops across English, Marathi, Hindi names, aliases, scientific name,
 * seed varieties, and category, with optional category/season filters.
 */
export function searchSeedCrops(crops = [], query = '', filters = {}) {
  const { category = 'all', season = 'all' } = filters;
  const q = normalizeText(query);

  const filteredByFacet = crops.filter((crop) => {
    if (category && category !== 'all' && crop.category !== category) {
      return false;
    }
    if (season && season !== 'all') {
      const seasons = (crop.season?.seasons || []).map((s) => s.toLowerCase());
      if (!seasons.includes(season.toLowerCase()) && !seasons.includes('year-round')) {
        return false;
      }
    }
    return true;
  });

  if (!q) {
    return {
      results: filteredByFacet,
      suggestions: []
    };
  }

  const scored = [];

  for (const crop of filteredByFacet) {
    const names = [crop.names?.en, crop.names?.mr, crop.names?.hi].filter(Boolean);
    const aliases = crop.aliases || [];
    const sci = crop.scientificName || '';
    const varieties = (crop.seedInfo?.varieties || []).map((v) => v.name);

    let bestScore = 0;
    let matchType = null;
    let matchedTerm = null;

    // 1. Exact name / alias match
    for (const n of names) {
      const norm = normalizeText(n);
      if (norm === q) {
        bestScore = 100;
        matchType = 'name';
        matchedTerm = n;
        break;
      }
      if (norm.startsWith(q) && bestScore < 85) {
        bestScore = 85;
        matchType = 'name';
        matchedTerm = n;
      } else if (norm.includes(q) && bestScore < 70) {
        bestScore = 70;
        matchType = 'name';
        matchedTerm = n;
      }
    }

    // 2. Seed varieties (checked before aliases so variety badge displays cleanly in autocomplete)
    for (const v of varieties) {
      const norm = normalizeText(v);
      const parts = norm.split(/[\/,]/).map((p) => p.trim()).filter(Boolean);
      if ((norm === q || parts.includes(q)) && bestScore < 96) {
        bestScore = 96;
        matchType = 'variety';
        matchedTerm = v;
      } else if (norm.includes(q) && bestScore < 76) {
        bestScore = 76;
        matchType = 'variety';
        matchedTerm = v;
      }
    }

    // 3. Aliases
    for (const a of aliases) {
      const norm = normalizeText(a);
      if (norm === q && bestScore < 95) {
        bestScore = 95;
        matchType = 'alias';
        matchedTerm = a;
      } else if (norm.startsWith(q) && bestScore < 80) {
        bestScore = 80;
        matchType = 'alias';
        matchedTerm = a;
      } else if (norm.includes(q) && bestScore < 65) {
        bestScore = 65;
        matchType = 'alias';
        matchedTerm = a;
      }
    }

    // 4. Scientific name
    if (normalizeText(sci).includes(q) && bestScore < 60) {
      bestScore = 60;
      matchType = 'scientific';
      matchedTerm = sci;
    }

    // 5. Category / slug fallback
    if ((normalizeText(crop.slug).includes(q) || normalizeText(crop.category).includes(q)) && bestScore < 50) {
      bestScore = 50;
      matchType = 'category';
      matchedTerm = crop.slug;
    }

    if (bestScore > 0) {
      scored.push({ crop, score: bestScore, matchType, matchedTerm });
    }
  }

  scored.sort((a, b) => b.score - a.score || a.crop.names.en.localeCompare(b.crop.names.en));

  return {
    results: scored.map((s) => s.crop),
    suggestions: scored.slice(0, 8).map((s) => ({
      crop: s.crop,
      matchType: s.matchType,
      matchedTerm: s.matchedTerm
    }))
  };
}

// ─── Rule-Based Farm Suitability Engine ────────────────────────────────────────

const SOIL_COMPATIBILITY_ALIASES = {
  'black soil': ['black soil', 'medium black', 'clay loam'],
  'medium black': ['medium black', 'black soil', 'clay loam'],
  'red soil': ['red soil', 'sandy loam', 'laterite soil'],
  'alluvial soil': ['alluvial soil', 'sandy loam', 'clay loam'],
  'laterite soil': ['laterite soil', 'red soil'],
  'sandy soil': ['sandy loam', 'sandy soil'],
  'sandy loam': ['sandy loam', 'alluvial soil', 'red soil'],
  'clay soil': ['clay loam', 'black soil', 'clay soil'],
  'clay loam': ['clay loam', 'black soil', 'medium black', 'alluvial soil']
};

const IRRIGATION_CAPACITY = {
  rainfed: 1,
  none: 1,
  tank: 2,
  canal: 3,
  well: 3,
  borewell: 3,
  sprinkler: 3,
  drip: 4
};

const CROP_WATER_DEMAND_LEVEL = {
  low: 1,
  moderate: 2,
  high: 3,
  very_high: 4
};

const LABELS = {
  verdicts: {
    suitable: { en: 'Suitable', mr: 'योग्य (शिफारसयोग्य)', hi: 'उपयुक्त' },
    moderately_suitable: { en: 'Moderately Suitable', mr: 'मध्यम योग्य (सुधारणेसह)', hi: 'मध्यम उपयुक्त' },
    not_recommended: { en: 'Not Recommended', mr: 'शिफारस नाही', hi: 'अनुशंसित नहीं' }
  },
  criteria: {
    soil: { en: 'Soil Type', mr: 'मातीचा प्रकार', hi: 'मिट्टी का प्रकार' },
    ph: { en: 'Soil pH', mr: 'मातीचा सामू (pH)', hi: 'मिट्टी का pH' },
    irrigation: { en: 'Water & Irrigation', mr: 'पाणी व सिंचन', hi: 'सिंचाई एवं जल' },
    location: { en: 'Location / Region', mr: 'स्थान / राज्य', hi: 'स्थान / क्षेत्र' },
    farmSize: { en: 'Farm Size', mr: 'शेताचा आकार', hi: 'खेत का आकार' },
    rotation: { en: 'Existing Crops & Rotation', mr: 'सध्याची पिके व फेरपालट', hi: 'वर्तमान फसलें व फसल चक्र' }
  }
};

/**
 * Evaluate whether a crop suits the farmer's profile, active crops, and latest soil record.
 */
export function evaluateCropSuitability(
  crop,
  farmProfile = null,
  activeCrops = [],
  latestSoil = null,
  lang = 'en'
) {
  if (!crop) return null;

  const reasons = [];
  const missingInputs = [];
  let earnedPoints = 0;
  let maxPoints = 0;
  let hardMismatchCount = 0;

  // 1. Soil Type Check
  const farmerSoilRaw = farmProfile?.soil_type?.trim() || '';
  const cropSoils = (crop.soil?.suitableTypes || []).map((s) => s.toLowerCase());
  if (!farmerSoilRaw) {
    missingInputs.push(LABELS.criteria.soil[lang] || LABELS.criteria.soil.en);
    reasons.push({
      key: 'soil',
      label: LABELS.criteria.soil[lang] || LABELS.criteria.soil.en,
      status: 'missing',
      detail: {
        en: `Farm soil type is not set in your profile. This crop prefers ${crop.soil.suitableTypesLabel.en}.`,
        mr: `प्रोफाइलमध्ये मातीचा प्रकार नोंदवलेला नाही. या पिकासाठी ${crop.soil.suitableTypesLabel.mr} योग्य असते.`,
        hi: `प्रोफ़ाइल में मिट्टी का प्रकार दर्ज नहीं है। इस फसल के लिए ${crop.soil.suitableTypesLabel.hi} उपयुक्त है।`
      }[lang]
    });
  } else {
    maxPoints += 30;
    const normSoil = farmerSoilRaw.toLowerCase();
    const compatibleSet = SOIL_COMPATIBILITY_ALIASES[normSoil] || [normSoil];
    const directMatch = cropSoils.some((cs) => normSoil.includes(cs) || cs.includes(normSoil));
    const nearMatch = !directMatch && cropSoils.some((cs) => compatibleSet.includes(cs));

    if (directMatch) {
      earnedPoints += 30;
      reasons.push({
        key: 'soil',
        label: LABELS.criteria.soil[lang] || LABELS.criteria.soil.en,
        status: 'pass',
        detail: {
          en: `Your "${farmerSoilRaw}" soil matches this crop's preferred soil (${crop.soil.suitableTypesLabel.en}).`,
          mr: `तुमची "${farmerSoilRaw}" जमीन या पिकासाठी (${crop.soil.suitableTypesLabel.mr}) थेट अनुकूल आहे.`,
          hi: `आपकी "${farmerSoilRaw}" मिट्टी इस फसल (${crop.soil.suitableTypesLabel.hi}) के लिए सीधे उपयुक्त है।`
        }[lang]
      });
    } else if (nearMatch) {
      earnedPoints += 18;
      reasons.push({
        key: 'soil',
        label: LABELS.criteria.soil[lang] || LABELS.criteria.soil.en,
        status: 'warn',
        detail: {
          en: `Your "${farmerSoilRaw}" soil is moderately compatible; add organic manure & ensure proper drainage (${crop.soil.suitableTypesLabel.en}).`,
          mr: `तुमची "${farmerSoilRaw}" जमीन मध्यम योग्य आहे; सेंद्रिय खत व निचरा सुधारल्यास पीक घेता येईल.`,
          hi: `आपकी "${farmerSoilRaw}" मिट्टी मध्यम अनुकूल है; जैविक खाद व जल निकास का ध्यान रखें।`
        }[lang]
      });
    } else {
      hardMismatchCount += 1;
      reasons.push({
        key: 'soil',
        label: LABELS.criteria.soil[lang] || LABELS.criteria.soil.en,
        status: 'fail',
        detail: {
          en: `Your "${farmerSoilRaw}" soil differs from ideal soils (${crop.soil.suitableTypesLabel.en}). Yield or root health may suffer.`,
          mr: `तुमची "${farmerSoilRaw}" जमीन पिकाच्या आदर्श जमिनीशी (${crop.soil.suitableTypesLabel.mr}) जुळत नाही.`,
          hi: `आपकी "${farmerSoilRaw}" मिट्टी फसल की आदर्श मिट्टी (${crop.soil.suitableTypesLabel.hi}) से मेल नहीं खाती।`
        }[lang]
      });
    }
  }

  // 2. Soil pH Check (optional, from soil_records)
  const measuredPh = latestSoil?.ph_level != null ? Number(latestSoil.ph_level) : null;
  if (measuredPh != null && !Number.isNaN(measuredPh)) {
    maxPoints += 15;
    const { phMin, phMax } = crop.soil;
    if (measuredPh >= phMin && measuredPh <= phMax) {
      earnedPoints += 15;
      reasons.push({
        key: 'ph',
        label: LABELS.criteria.ph[lang] || LABELS.criteria.ph.en,
        status: 'pass',
        detail: {
          en: `Recorded soil pH (${measuredPh}) is within the ideal range (${phMin}–${phMax}).`,
          mr: `नोंदवलेला मातीचा सामू (${measuredPh}) आदर्श मर्यादेत (${phMin}–${phMax}) आहे.`,
          hi: `दर्ज मिट्टी pH (${measuredPh}) आदर्श सीमा (${phMin}–${phMax}) के भीतर है।`
        }[lang]
      });
    } else if (measuredPh >= phMin - 0.5 && measuredPh <= phMax + 0.5) {
      earnedPoints += 8;
      reasons.push({
        key: 'ph',
        label: LABELS.criteria.ph[lang] || LABELS.criteria.ph.en,
        status: 'warn',
        detail: {
          en: `Recorded soil pH (${measuredPh}) is slightly outside ideal (${phMin}–${phMax}); organic compost can buffer pH.`,
          mr: `मातीचा सामू (${measuredPh}) आदर्श मर्यादेपासून (${phMin}–${phMax}) थोडा बाहेर आहे; शेणखत/कंपोस्ट वापरा.`,
          hi: `मिट्टी pH (${measuredPh}) आदर्श सीमा (${phMin}–${phMax}) से थोड़ा बाहर है; कम्पोस्ट से सुधार करें।`
        }[lang]
      });
    } else {
      reasons.push({
        key: 'ph',
        label: LABELS.criteria.ph[lang] || LABELS.criteria.ph.en,
        status: 'fail',
        detail: {
          en: `Recorded soil pH (${measuredPh}) is outside safe range (${phMin}–${phMax}). Soil amendment per Soil Health Card is advised first.`,
          mr: `मातीचा सामू (${measuredPh}) सुरक्षित मर्यादेबाहेर (${phMin}–${phMax}) आहे; आधी माती सुधारणा करा.`,
          hi: `मिट्टी pH (${measuredPh}) सुरक्षित सीमा (${phMin}–${phMax}) से बाहर है; पहले मिट्टी सुधार आवश्यक है।`
        }[lang]
      });
    }
  } else {
    missingInputs.push(LABELS.criteria.ph[lang] || LABELS.criteria.ph.en);
  }

  // 3. Water / Irrigation Check
  const farmerIrrRaw = farmProfile?.irrigation_type?.trim() || '';
  const cropDemand = CROP_WATER_DEMAND_LEVEL[crop.waterAndFertilizer?.waterLevel] || 2;
  if (!farmerIrrRaw) {
    missingInputs.push(LABELS.criteria.irrigation[lang] || LABELS.criteria.irrigation.en);
    reasons.push({
      key: 'irrigation',
      label: LABELS.criteria.irrigation[lang] || LABELS.criteria.irrigation.en,
      status: 'missing',
      detail: {
        en: `Irrigation type is not saved in your profile. This crop requires ${crop.waterAndFertilizer.waterLabel.en}.`,
        mr: `प्रोफाइलमध्ये सिंचन प्रकार नोंदवलेला नाही. या पिकास ${crop.waterAndFertilizer.waterLabel.mr} लागते.`,
        hi: `प्रोफ़ाइल में सिंचाई प्रकार दर्ज नहीं है। इस फसल को ${crop.waterAndFertilizer.waterLabel.hi} चाहिए।`
      }[lang]
    });
  } else {
    maxPoints += 30;
    const normIrr = farmerIrrRaw.toLowerCase();
    const matchedIrrKey = Object.keys(IRRIGATION_CAPACITY).find((k) => normIrr.includes(k)) || 'borewell';
    const capacity = IRRIGATION_CAPACITY[matchedIrrKey];
    const preferred = crop.suitabilityProfile?.preferredIrrigation || [];
    const isPreferred = preferred.some((p) => normIrr.includes(p));

    if (capacity >= cropDemand || isPreferred) {
      earnedPoints += 30;
      reasons.push({
        key: 'irrigation',
        label: LABELS.criteria.irrigation[lang] || LABELS.criteria.irrigation.en,
        status: 'pass',
        detail: {
          en: `Your "${farmerIrrRaw}" irrigation supports this crop's water need (${crop.waterAndFertilizer.waterRequirementMm}).`,
          mr: `तुमची "${farmerIrrRaw}" सिंचन सुविधा या पिकाच्या पाण्याच्या गरजेस (${crop.waterAndFertilizer.waterRequirementMm}) पुरेशी आहे.`,
          hi: `आपकी "${farmerIrrRaw}" सिंचाई व्यवस्था इस फसल की जल आवश्यकता (${crop.waterAndFertilizer.waterRequirementMm}) के अनुकूल है।`
        }[lang]
      });
    } else if (capacity + 1 >= cropDemand) {
      earnedPoints += 15;
      reasons.push({
        key: 'irrigation',
        label: LABELS.criteria.irrigation[lang] || LABELS.criteria.irrigation.en,
        status: 'warn',
        detail: {
          en: `Your "${farmerIrrRaw}" setup may face moisture stress for a ${crop.waterAndFertilizer.waterLevel.replace('_', ' ')} water crop (${crop.waterAndFertilizer.waterRequirementMm}); consider mulching or supplemental irrigation.`,
          mr: `तुमच्या "${farmerIrrRaw}" सुविधेत पाण्याचा ताण येऊ शकतो; मल्चिंग किंवा पूरक सिंचनाचे नियोजन करा.`,
          hi: `आपकी "${farmerIrrRaw}" व्यवस्था में नमी की कमी हो सकती है; मल्चिंग या अतिरिक्त सिंचाई की योजना बनाएं।`
        }[lang]
      });
    } else {
      hardMismatchCount += 1;
      reasons.push({
        key: 'irrigation',
        label: LABELS.criteria.irrigation[lang] || LABELS.criteria.irrigation.en,
        status: 'fail',
        detail: {
          en: `"${farmerIrrRaw}" cannot reliably sustain this high-water crop (${crop.waterAndFertilizer.waterRequirementMm}).`,
          mr: `"${farmerIrrRaw}" पद्धतीवर हे जास्त पाण्याचे पीक (${crop.waterAndFertilizer.waterRequirementMm}) घेणे अत्यंत जोखमीचे आहे.`,
          hi: `"${farmerIrrRaw}" व्यवस्था अधिक पानी वाली इस फसल (${crop.waterAndFertilizer.waterRequirementMm}) के लिए पर्याप्त नहीं है।`
        }[lang]
      });
    }
  }

  // 4. Location / State Check
  const farmerState = farmProfile?.state?.trim() || '';
  const farmerDistrict = farmProfile?.district?.trim() || '';
  if (!farmerState) {
    missingInputs.push(LABELS.criteria.location[lang] || LABELS.criteria.location.en);
    reasons.push({
      key: 'location',
      label: LABELS.criteria.location[lang] || LABELS.criteria.location.en,
      status: 'missing',
      detail: {
        en: 'State/district is not saved in your profile; verify local sowing dates with your district KVK.',
        mr: 'प्रोफाइलमध्ये राज्य/जिल्हा नोंदवलेला नाही; तुमच्या जिल्ह्याच्या केव्हीकेकडून स्थानिक हंगाम तपासा.',
        hi: 'प्रोफ़ाइल में राज्य/जिला दर्ज नहीं है; स्थानीय बुवाई समय हेतु जिला KVK से पुष्टि करें।'
      }[lang]
    });
  } else {
    maxPoints += 15;
    const statesList = (crop.suitabilityProfile?.suitableStates || []).map((s) => s.toLowerCase());
    const stateMatch = statesList.some((s) => farmerState.toLowerCase().includes(s) || s.includes(farmerState.toLowerCase()));
    const locLabel = farmerDistrict ? `${farmerDistrict}, ${farmerState}` : farmerState;

    if (stateMatch) {
      earnedPoints += 15;
      reasons.push({
        key: 'location',
        label: LABELS.criteria.location[lang] || LABELS.criteria.location.en,
        status: 'pass',
        detail: {
          en: `${locLabel} falls in a proven cultivation zone for ${crop.names.en}. ${crop.season.regionalVariations.en}`,
          mr: `${locLabel} हा भाग ${crop.names.mr} लागवडीसाठी अनुकूल प्रदेशात येतो.`,
          hi: `${locLabel} क्षेत्र ${crop.names.hi} की खेती के लिए उपयुक्त प्रमुख क्षेत्रों में आता है।`
        }[lang]
      });
    } else {
      earnedPoints += 8;
      reasons.push({
        key: 'location',
        label: LABELS.criteria.location[lang] || LABELS.criteria.location.en,
        status: 'warn',
        detail: {
          en: `${locLabel} is outside the primary Indian belt (${(crop.suitabilityProfile?.suitableStates || []).slice(0, 4).join(', ')}). Check micro-climate & local KVK before large acreage.`,
          mr: `${locLabel} हा मुख्य उत्पादन पट्ट्याबाहेर आहे; मोठ्या क्षेत्रापूर्वी स्थानिक केव्हीके सल्ला घ्या.`,
          hi: `${locLabel} प्रमुख उत्पादक क्षेत्र से बाहर है; बड़े रकबे से पहले स्थानीय KVK से सलाह लें।`
        }[lang]
      });
    }
  }

  // 5. Farm Size Check
  const farmAcres = farmProfile?.farm_size_acres != null ? Number(farmProfile.farm_size_acres) : null;
  if (farmAcres != null && !Number.isNaN(farmAcres) && farmAcres > 0) {
    maxPoints += 10;
    const minRec = crop.suitabilityProfile?.minFarmSizeRecommendedAcres || 0.25;
    if (farmAcres >= minRec) {
      earnedPoints += 10;
      reasons.push({
        key: 'farmSize',
        label: LABELS.criteria.farmSize[lang] || LABELS.criteria.farmSize.en,
        status: 'pass',
        detail: {
          en: `Your ${farmAcres} acre farm is suitable for commercial/plot-scale cultivation of ${crop.names.en}.`,
          mr: `तुमचे ${farmAcres} एकर क्षेत्र ${crop.names.mr} लागवडीसाठी योग्य आहे.`,
          hi: `आपकी ${farmAcres} एकड़ भूमि ${crop.names.hi} की खेती के लिए उपयुक्त है।`
        }[lang]
      });
    } else {
      earnedPoints += 5;
      reasons.push({
        key: 'farmSize',
        label: LABELS.criteria.farmSize[lang] || LABELS.criteria.farmSize.en,
        status: 'warn',
        detail: {
          en: `At ${farmAcres} acres, this crop may work best as a high-care plot rather than extensive field crop (recommended >= ${minRec} acre).`,
          mr: `${farmAcres} एकर क्षेत्रावर मर्यादित प्लॉट म्हणून नियोजन करा.`,
          hi: `${farmAcres} एकड़ क्षेत्र पर इसे छोटे प्लॉट के रूप में ही लगाना बेहतर रहेगा।`
        }[lang]
      });
    }
  } else {
    missingInputs.push(LABELS.criteria.farmSize[lang] || LABELS.criteria.farmSize.en);
  }

  // 6. Crop Rotation & Active Crops Check
  const activeNames = (activeCrops || [])
    .filter((c) => (c.status || 'active').toLowerCase() === 'active')
    .map((c) => String(c.crop_name || '').trim())
    .filter(Boolean);

  if (activeNames.length > 0) {
    maxPoints += 15;
    const sameCrop = activeNames.some((n) => n.toLowerCase() === crop.names.en.toLowerCase() || n.toLowerCase() === crop.slug);
    const solanaceaeCrops = ['tomato', 'potato', 'brinjal', 'chilli'];
    const sameSolanaceaeFamily =
      crop.botanicalFamily === 'Solanaceae' &&
      activeNames.some((n) => solanaceaeCrops.includes(n.toLowerCase()));

    if (sameCrop) {
      earnedPoints += 5;
      reasons.push({
        key: 'rotation',
        label: LABELS.criteria.rotation[lang] || LABELS.criteria.rotation.en,
        status: 'warn',
        detail: {
          en: `You already have "${crop.names.en}" active on your farm. Avoid continuous mono-cropping on the same plot to prevent soil-borne wilt and pest buildup.`,
          mr: `तुमच्या शेतात आधीपासून "${crop.names.mr}" पीक सक्रिय आहे. एकाच जमिनीवर सलग तेच पीक घेतल्यास रोग-किडी वाढतात; पीक फेरपालट करा.`,
          hi: `आपके खेत में पहले से "${crop.names.hi}" सक्रिय है। एक ही खेत में लगातार वही फसल लेने से रोग बढ़ते हैं; फसल चक्र अपनाएं।`
        }[lang]
      });
    } else if (sameSolanaceaeFamily) {
      earnedPoints += 6;
      reasons.push({
        key: 'rotation',
        label: LABELS.criteria.rotation[lang] || LABELS.criteria.rotation.en,
        status: 'warn',
        detail: {
          en: `Active farm crop (${activeNames.join(', ')}) belongs to the same Solanaceae family as ${crop.names.en}. Rotate with pulses or cereals on that plot.`,
          mr: `तुमच्या शेतातील सक्रिय पीक (${activeNames.join(', ')}) एकाच कुळातील (Solanaceae) आहे; त्याच प्लॉटवर फेरपालटीसाठी कडधान्य/तृणधान्य घ्या.`,
          hi: `आपकी सक्रिय फसल (${activeNames.join(', ')}) भी उसी सोलेनेसी परिवार की है; उस प्लॉट पर दलहन/अनाज से फसल चक्र अपनाएं।`
        }[lang]
      });
    } else {
      earnedPoints += 15;
      reasons.push({
        key: 'rotation',
        label: LABELS.criteria.rotation[lang] || LABELS.criteria.rotation.en,
        status: 'pass',
        detail: {
          en: `Fits well in rotation alongside your active farm crops (${activeNames.join(', ')}).`,
          mr: `तुमच्या सध्याच्या पिकांसोबत (${activeNames.join(', ')}) पीक फेरपालटीसाठी हे पीक चांगले बसते.`,
          hi: `आपकी वर्तमान फसलों (${activeNames.join(', ')}) के साथ फसल चक्र के लिए यह उपयुक्त है।`
        }[lang]
      });
    }
  }

  // Final deterministic verdict
  const scorePct = maxPoints > 0 ? Math.round((earnedPoints / maxPoints) * 100) : null;
  let status = 'moderately_suitable';

  if (maxPoints === 0) {
    status = 'moderately_suitable';
  } else if (hardMismatchCount >= 2 || scorePct < 45) {
    status = 'not_recommended';
  } else if (hardMismatchCount === 0 && scorePct >= 75) {
    status = 'suitable';
  } else {
    status = 'moderately_suitable';
  }

  const verdictLabel = LABELS.verdicts[status][lang] || LABELS.verdicts[status].en;

  let summary;
  if (maxPoints === 0) {
    summary = {
      en: 'Add your soil type, irrigation type, and location in My Farm / Profile to run a personalized check.',
      mr: 'अचूक तपासणीसाठी कृपया प्रोफाइलमध्ये मातीचा प्रकार, सिंचन आणि राज्य नोंदवा.',
      hi: 'सटीक जांच के लिए कृपया अपनी प्रोफ़ाइल में मिट्टी, सिंचाई और स्थान की जानकारी जोड़ें।'
    }[lang];
  } else if (status === 'suitable') {
    summary = {
      en: `Strong match (${scorePct}%) based on your recorded farm parameters. Follow stage-wise sowing and Soil Health Card adjustments.`,
      mr: `तुमच्या शेताच्या माहितीनुसार हे पीक उत्तम जुळते (${scorePct}%). माती परीक्षणानुसार खत नियोजन करा.`,
      hi: `आपके खेत के विवरण के आधार पर यह फसल उपयुक्त है (${scorePct}%)। मृदा स्वास्थ्य कार्ड अनुसार खाद दें।`
    }[lang];
  } else if (status === 'moderately_suitable') {
    summary = {
      en: `Moderate match (${scorePct}%). Review the warnings or missing farm inputs below before committing full acreage.`,
      mr: `मध्यम अनुकूलता (${scorePct}%). पूर्ण क्षेत्रावर लागवडीपूर्वी खालील बाबी तपासा.`,
      hi: `मध्यम अनुकूलता (${scorePct}%)। पूरे खेत में बुवाई से पहले नीचे दी गई चेतावनियों की जांच करें।`
    }[lang];
  } else {
    summary = {
      en: `Not recommended under current farm conditions (${scorePct}%). Major soil or water constraints were detected.`,
      mr: `सध्याच्या परिस्थितीत शिफारस नाही (${scorePct}%). माती किंवा पाण्याची मोठी अडचण आढळली.`,
      hi: `वर्तमान खेत की स्थिति में अनुशंसित नहीं (${scorePct}%)। मिट्टी या सिंचाई में प्रमुख बाधा है।`
    }[lang];
  }

  return {
    status,
    verdictLabel,
    scorePct,
    summary,
    reasons,
    missingInputs,
    profileUsed: {
      location: farmerDistrict || farmerState ? [farmerDistrict, farmerState].filter(Boolean).join(', ') : null,
      soilType: farmerSoilRaw || null,
      farmSizeAcres: farmAcres,
      irrigationType: farmerIrrRaw || null,
      activeCrops: activeNames,
      soilPh: measuredPh
    }
  };
}

// ─── Crop Comparison Builder ───────────────────────────────────────────────────

export function buildCropComparison(selectedCrops = [], marketSnapshotMap = {}, lang = 'en') {
  const crops = selectedCrops.slice(0, 3);
  const unavailableText = {
    en: 'Price data currently unavailable',
    mr: 'बाजारभाव डेटा सध्या उपलब्ध नाही',
    hi: 'बाजार भाव डेटा वर्तमान में उपलब्ध नहीं'
  }[lang];

  const rows = [
    {
      key: 'season',
      label: { en: 'Growing Season', mr: 'वाढीचा हंगाम', hi: 'उगाने का मौसम' }[lang],
      values: crops.map((c) => `${(c.season?.seasons || []).join(', ')} (${getLocalizedValue(c.season?.bestSowingMonths, lang)})`)
    },
    {
      key: 'duration',
      label: { en: 'Crop Duration', mr: 'पीक कालावधी', hi: 'फसल अवधि' }[lang],
      values: crops.map((c) => c.harvest?.durationDays?.label || '—')
    },
    {
      key: 'seedCost',
      label: { en: 'Seed Cost (Indicative)', mr: 'बियाणे खर्च (अंदाजे)', hi: 'बीज लागत (अनुमानित)' }[lang],
      values: crops.map((c) => {
        const est = c.seedInfo?.seedCostEstimate;
        if (!est?.available) return unavailableText;
        return `₹${est.minInrPerAcre.toLocaleString()}–₹${est.maxInrPerAcre.toLocaleString()}/acre (${getLocalizedValue(est.packNote, lang)})`;
      })
    },
    {
      key: 'water',
      label: { en: 'Water Requirements', mr: 'पाण्याची गरज', hi: 'पानी की आवश्यकता' }[lang],
      values: crops.map((c) => getLocalizedValue(c.waterAndFertilizer?.waterLabel, lang))
    },
    {
      key: 'fertilizer',
      label: { en: 'Fertilizer Requirements', mr: 'खत शिफारस', hi: 'उर्वरक आवश्यकता' }[lang],
      values: crops.map((c) => getLocalizedValue(c.waterAndFertilizer?.fertilizerRecommendation, lang))
    },
    {
      key: 'yield',
      label: { en: 'Expected Yield (Estimate)', mr: 'अपेक्षित उत्पादन (अंदाज)', hi: 'अनुमानित उपज' }[lang],
      values: crops.map((c) => getLocalizedValue(c.harvest?.expectedYieldPerAcre, lang))
    },
    {
      key: 'marketPrice',
      label: { en: 'Estimated Market Price', mr: 'अंदाजे बाजारभाव', hi: 'अनुमानित बाजार भाव' }[lang],
      values: crops.map((c) => {
        const priceInfo = marketSnapshotMap[c.slug];
        if (!priceInfo || !priceInfo.modalPrice) return unavailableText;
        const tag = priceInfo.isDemo ? 'Sample Benchmark' : 'DB Snapshot';
        return `₹${Number(priceInfo.modalPrice).toLocaleString()}/Q (${priceInfo.market} • ${tag} • ${priceInfo.recordedDate})`;
      })
    },
    {
      key: 'soil',
      label: { en: 'Soil Requirements', mr: 'मातीची गरज', hi: 'मिट्टी की आवश्यकता' }[lang],
      values: crops.map((c) => `${getLocalizedValue(c.soil?.suitableTypesLabel, lang)} (pH ${c.soil?.phMin}–${c.soil?.phMax})`)
    }
  ];

  return { crops, rows };
}
