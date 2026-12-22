/**
 * Builds the 12-stage growing timeline in English, Marathi, and Hindi
 * from each crop's verified agronomic parameters so every stage has
 * crop-specific timings and instructions without duplicated boilerplate.
 */

export const STAGE_HEADERS = [
  {
    number: 1,
    key: 'land_preparation',
    en: 'Land Preparation',
    mr: 'जमीन मशागत (पूर्वमशागत)',
    hi: 'भूमि की तैयारी'
  },
  {
    number: 2,
    key: 'soil_preparation',
    en: 'Soil Preparation',
    mr: 'माती व बेड/सरी तयारी',
    hi: 'मिट्टी की तैयारी'
  },
  {
    number: 3,
    key: 'seed_selection',
    en: 'Seed Selection',
    mr: 'बियाणे निवड',
    hi: 'बीज चयन'
  },
  {
    number: 4,
    key: 'seed_treatment',
    en: 'Seed Treatment',
    mr: 'बीजप्रक्रिया',
    hi: 'बीजोपचार'
  },
  {
    number: 5,
    key: 'sowing_planting',
    en: 'Sowing / Planting',
    mr: 'पेरणी / लागवड',
    hi: 'बुवाई / रोपाई'
  },
  {
    number: 6,
    key: 'irrigation_schedule',
    en: 'Irrigation Schedule',
    mr: 'सिंचन वेळापत्रक',
    hi: 'सिंचाई समय-सारणी'
  },
  {
    number: 7,
    key: 'fertilizer_application',
    en: 'Fertilizer Application',
    mr: 'खत व्यवस्थापन',
    hi: 'उर्वरक प्रबंधन'
  },
  {
    number: 8,
    key: 'weed_management',
    en: 'Weed Management',
    mr: 'तण व्यवस्थापन',
    hi: 'खरपतवार नियंत्रण'
  },
  {
    number: 9,
    key: 'pest_disease_management',
    en: 'Pest & Disease Management',
    mr: 'कीड व रोग व्यवस्थापन',
    hi: 'कीट एवं रोग प्रबंधन'
  },
  {
    number: 10,
    key: 'flowering_fruiting',
    en: 'Flowering / Fruiting Stage',
    mr: 'फुलोरा / फळधारणा अवस्था',
    hi: 'फूल एवं फल/दाना बनना'
  },
  {
    number: 11,
    key: 'harvesting',
    en: 'Harvesting',
    mr: 'कापणी / काढणी',
    hi: 'कटाई / तुड़ाई'
  },
  {
    number: 12,
    key: 'post_harvest_storage',
    en: 'Post-Harvest Storage',
    mr: 'काढणीनंतर साठवणूक',
    hi: 'कटाई के बाद भंडारण'
  }
];

function joinTopNames(items, lang, fallback) {
  if (!Array.isArray(items) || items.length === 0) return fallback;
  return items.slice(0, 2).map((item) => item.name?.[lang] || item.name?.en || item.name).join(', ');
}

export function buildGrowingStages(crop) {
  const minDays = crop.harvest?.durationDays?.min || 90;
  const maxDays = crop.harvest?.durationDays?.max || 120;
  const germLabel = crop.seedInfo?.germinationDays?.label || '5–10 days';
  const topVarieties = (crop.seedInfo?.varieties || []).slice(0, 3).map((v) => v.name).join(', ');

  const criticalFloweringStart = Math.max(25, Math.round(minDays * 0.42));
  const criticalFloweringEnd = Math.max(criticalFloweringStart + 15, Math.round(maxDays * 0.7));
  const harvestTiming = crop.stageTimings?.harvest || `Days ${minDays}–${maxDays}`;
  const weedTiming = crop.stageTimings?.weed || 'Days 15–45';
  const irrigationTiming = crop.stageTimings?.irrigation || 'Every 7–12 days (growth stage based)';
  const fertilizerTiming = crop.stageTimings?.fertilizer || `Basal (Day 0) + Top-dressing (Days 25–${Math.round(minDays * 0.55)})`;

  const topDiseasesEn = joinTopNames(crop.pestsAndDiseases?.diseases, 'en', 'common foliar diseases');
  const topDiseasesMr = joinTopNames(crop.pestsAndDiseases?.diseases, 'mr', 'सामान्य बुरशीजन्य रोग');
  const topDiseasesHi = joinTopNames(crop.pestsAndDiseases?.diseases, 'hi', 'प्रमुख रोग');

  const topPestsEn = joinTopNames(crop.pestsAndDiseases?.pests, 'en', 'sap-sucking & borer pests');
  const topPestsMr = joinTopNames(crop.pestsAndDiseases?.pests, 'mr', 'रस शोषक व अळी कीड');
  const topPestsHi = joinTopNames(crop.pestsAndDiseases?.pests, 'hi', 'प्रमुख कीट');

  const rawStages = [
    {
      timing: crop.stageTimings?.landPrep || '15–20 days before sowing',
      en: `Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. ${crop.soil.drainage.en}`,
      mr: `खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. ${crop.soil.drainage.mr}`,
      hi: `गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। ${crop.soil.drainage.hi}`
    },
    {
      timing: crop.stageTimings?.soilPrep || '7–10 days before sowing',
      en: `${crop.soil.soilPreparation.en} Incorporate well-decomposed farmyard manure or compost (${crop.waterAndFertilizer.organicOptions.en}). Ideal soil pH: ${crop.soil.phMin}–${crop.soil.phMax}.`,
      mr: `${crop.soil.soilPreparation.mr} जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (${crop.waterAndFertilizer.organicOptions.mr}). आदर्श मातीचा सामू (pH): ${crop.soil.phMin}–${crop.soil.phMax}.`,
      hi: `${crop.soil.soilPreparation.hi} खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (${crop.waterAndFertilizer.organicOptions.hi})। उपयुक्त मिट्टी का pH: ${crop.soil.phMin}–${crop.soil.phMax}।`
    },
    {
      timing: crop.stageTimings?.seedSelection || '5–7 days before sowing',
      en: `Procure certified, true-to-label seed/planting material (${crop.seedInfo.quantityPerAcre.en}). Recommended varieties: ${topVarieties}. Check germination % and expiry on packet.`,
      mr: `प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (${crop.seedInfo.quantityPerAcre.mr}). शिफारस केलेले वाण: ${topVarieties}. पॅकेटवरील उगवण क्षमता व तारीख तपासा.`,
      hi: `प्रमाणित और रोग-मुक्त बीज/रोप चुनें (${crop.seedInfo.quantityPerAcre.hi})। अनुशंसित किस्में: ${topVarieties}। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।`
    },
    {
      timing: crop.stageTimings?.seedTreatment || 'Day 0 (Just before sowing)',
      en: crop.seedInfo.treatment.en,
      mr: crop.seedInfo.treatment.mr,
      hi: crop.seedInfo.treatment.hi
    },
    {
      timing: crop.stageTimings?.sowing || `Day 0 (${crop.season.bestSowingMonths.en})`,
      en: `Sow/plant during ${crop.season.bestSowingMonths.en} at spacing ${crop.seedInfo.spacing.en} and depth ${crop.seedInfo.depth.en}. Expected emergence in ${germLabel}.`,
      mr: `${crop.season.bestSowingMonths.mr} मध्ये ${crop.seedInfo.spacing.mr} अंतरावर आणि ${crop.seedInfo.depth.mr} खोलीवर लागवड/पेरणी करा. उगवण कालावधी: ${germLabel}.`,
      hi: `${crop.season.bestSowingMonths.hi} में ${crop.seedInfo.spacing.hi} की दूरी और ${crop.seedInfo.depth.hi} गहराई पर बुवाई/रोपाई करें। अंकुरण समय: ${germLabel}।`
    },
    {
      timing: irrigationTiming,
      en: `${crop.waterAndFertilizer.waterLabel.en}. Preferred methods: ${crop.waterAndFertilizer.irrigationMethods.en}. Avoid both moisture stress during flowering and prolonged waterlogging.`,
      mr: `${crop.waterAndFertilizer.waterLabel.mr}. योग्य पद्धती: ${crop.waterAndFertilizer.irrigationMethods.mr}. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.`,
      hi: `${crop.waterAndFertilizer.waterLabel.hi}। उपयुक्त विधियां: ${crop.waterAndFertilizer.irrigationMethods.hi}। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।`
    },
    {
      timing: fertilizerTiming,
      en: `${crop.waterAndFertilizer.fertilizerRecommendation.en} Key nutrients: ${crop.waterAndFertilizer.importantNutrients.en}.`,
      mr: `${crop.waterAndFertilizer.fertilizerRecommendation.mr} महत्त्वाची पोषकद्रव्ये: ${crop.waterAndFertilizer.importantNutrients.mr}.`,
      hi: `${crop.waterAndFertilizer.fertilizerRecommendation.hi} प्रमुख पोषक तत्व: ${crop.waterAndFertilizer.importantNutrients.hi}।`
    },
    {
      timing: weedTiming,
      en: `Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.`,
      mr: `सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.`,
      hi: `शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।`
    },
    {
      timing: crop.stageTimings?.pestDisease || `Days 20–${Math.round(maxDays * 0.8)} (Weekly scouting)`,
      en: `Scout 10–15 plants twice weekly. Watch for ${topDiseasesEn} and ${topPestsEn}. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.`,
      mr: `आठवड्यातून दोनदा पिकाची पाहणी करा. ${topDiseasesMr} आणि ${topPestsMr} साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.`,
      hi: `सप्ताह में दो बार खेत का निरीक्षण करें। ${topDiseasesHi} तथा ${topPestsHi} की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।`
    },
    {
      timing: crop.stageTimings?.flowering || `Days ${criticalFloweringStart}–${criticalFloweringEnd}`,
      en: crop.stageNotes?.flowering?.en || `Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.`,
      mr: crop.stageNotes?.flowering?.mr || `फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.`,
      hi: crop.stageNotes?.flowering?.hi || `फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।`
    },
    {
      timing: harvestTiming,
      en: `${crop.harvest.indicators.en} Expected yield estimate: ${crop.harvest.expectedYieldPerAcre.en}.`,
      mr: `${crop.harvest.indicators.mr} अपेक्षित उत्पादन अंदाज: ${crop.harvest.expectedYieldPerAcre.mr}.`,
      hi: `${crop.harvest.indicators.hi} अनुमानित उपज: ${crop.harvest.expectedYieldPerAcre.hi}।`
    },
    {
      timing: crop.stageTimings?.storage || 'Post-harvest (Immediately after harvest)',
      en: crop.harvest.storageInstructions.en,
      mr: crop.harvest.storageInstructions.mr,
      hi: crop.harvest.storageInstructions.hi
    }
  ];

  return STAGE_HEADERS.map((header, idx) => ({
    stageNumber: header.number,
    stageKey: header.key,
    title: { en: header.en, mr: header.mr, hi: header.hi },
    timing: rawStages[idx].timing,
    description: {
      en: rawStages[idx].en,
      mr: rawStages[idx].mr,
      hi: rawStages[idx].hi
    }
  }));
}
