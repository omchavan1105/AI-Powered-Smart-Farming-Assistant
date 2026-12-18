// Part 2 (16 Horticulture Crops): Vegetables, Spices, and Fruits
// Sources: ICAR-IIHR, ICAR-DOGR Pune, ICAR-CPRI, ICAR-IISR, NRC Pomegranate, NRC Banana, MPKV Rahuri

export const CROPS_PART_B = [
  {
    slug: 'tomato',
    category: 'vegetables',
    botanicalFamily: 'Solanaceae',
    image: '/assets/crops/tomato.svg',
    names: { en: 'Tomato', mr: 'टोमॅटो', hi: 'टमाटर' },
    aliases: ['tamatar', 'solanum lycopersicum', 'arka rakshak', 'pusa ruby'],
    scientificName: 'Solanum lycopersicum',
    shortDescription: {
      en: 'High-value year-round vegetable crop grown from transplanted seedlings with staking and drip fertigation.',
      mr: 'तिन्ही हंगामात रोपवाटिकेद्वारे लागवड करता येणारे प्रमुख भाजीपाला पीक.',
      hi: 'तीनों मौसमों में नर्सरी पौध से उगाई जाने वाली प्रमुख सब्जी फसल।'
    },
    season: {
      seasons: ['Kharif', 'Rabi', 'Zaid'],
      bestSowingMonths: { en: 'June–July (Kharif); Oct–Nov (Rabi); Jan–Feb (Summer)', mr: 'जून–जुलै (खरीप); ऑक्टो–नोव्हें (रब्बी); जाने–फेब्रु (उन्हाळी)', hi: 'जून–जुलाई (खरीफ); अक्तूबर–नवंबर (रबी); जनवरी–फरवरी (गर्मी)' },
      temperatureC: { min: 18, max: 30, label: '18–30°C (night >13°C for fruit set)' },
      climate: { en: 'Moderate warm climate; extreme >38°C or <10°C causes blossom drop and poor fruit coloring.', mr: 'समशीतोष्ण उबदार हवामान; ३८°C पेक्षा जास्त उष्णतेत फुलगळ होते.', hi: 'सौम्य गर्म मौसम; >38°C तापमान में फूल झड़ते हैं।' },
      regionalVariations: {
        en: 'Nashik/Pune/Satara (MH) & Kolar (KA) grow staggered Kharif-Rabi crops; North plains focus on Oct–Feb.',
        mr: 'नाशिक, पुणे, सातारा व नगर पट्ट्यात तिन्ही हंगामात लागवड.',
        hi: 'महाराष्ट्र व कर्नाटक में लगभग साल भर; उत्तर भारत में अक्तूबर–फरवरी प्रमुख।'
      }
    },
    soil: {
      suitableTypes: ['Black Soil', 'Medium Black', 'Red Soil', 'Sandy Loam', 'Alluvial Soil'],
      suitableTypesLabel: { en: 'Well-drained Sandy Loam to Medium Black Soils rich in organic matter', mr: 'सेंद्रिय कर्बयुक्त व उत्तम निचऱ्याची मध्यम काळी ते पोयट्याची जमीन', hi: 'जैविक खाद युक्त, अच्छी जल निकास वाली दोमट व मध्यम काली मिट्टी' },
      phMin: 6.0,
      phMax: 7.0,
      soilPreparation: {
        en: 'Prepare raised beds (90–120 cm wide, 20–25 cm high) with plastic silver-black mulch and drip laterals.',
        mr: '९०–१२० सें.मी. रुंद गादीवाफे (बेड) तयार करून ठिबक व मल्चिंग पेपर अंथरा.',
        hi: '90–120 सेमी चौड़ी उठी हुई क्यारियां बनाकर ड्रिप व मल्चिंग बिछाएं।'
      },
      drainage: {
        en: 'Highly sensitive to waterlogging and bacterial wilt in wet compacted soils.',
        mr: 'पाणी साचल्यास मर रोग व बुरशीजन्य रोग वाढतात; निचरा ठेवा.',
        hi: 'जलभराव से उकठा रोग तेजी से फैलता है; जल निकास अनिवार्य है।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Arka Rakshak', type: 'F1 Hybrid (IIHR)', durationDays: '130–140', traits: 'Triple disease resistant (ToLCV, Bacterial Wilt, Early Blight)' },
        { name: 'Arka Samrat', type: 'F1 Hybrid (IIHR)', durationDays: '130–140', traits: 'High yield, triple resistant' },
        { name: 'Pusa Ruby / Phule Raja', type: 'OPV / Hybrid', durationDays: '110–130', traits: 'Good processing & fresh market choice' }
      ],
      quantityPerAcre: { en: '50–75 g/acre (F1 hybrids via protray nursery); 120–150 g/acre (OPV)', mr: '५०–७५ ग्रॅम/एकर (संकरित प्रो-ट्रे रोपे); १२०–१५० ग्रॅम (सुधारित)', hi: '50–75 ग्राम/एकड़ (संकर प्रो-ट्रे नर्सरी); 120–150 ग्राम (उन्नत)' },
      treatment: {
        en: 'Use coco-peat protray nursery with Trichoderma-enriched media; cover nursery with 40-mesh insect net against whiteflies.',
        mr: 'प्रो-ट्रे रोपवाटिकेत ट्रायकोडर्मा वापरा व पांढऱ्या माशीपासून बचावासाठी ४०-मेश नायलॉन जाळी लावा.',
        hi: 'प्रो-ट्रे नर्सरी में ट्राइकोडर्मा मिलाएं और सफेद मक्खी से बचाव हेतु 40-मेश कीट जाली लगाएं।'
      },
      spacing: { en: '90–120 cm × 45–60 cm (transplant 25–28 day seedlings)', mr: '९०–१२० × ४५–६० सें.मी. (२५–२८ दिवसांची रोपे)', hi: '90–120 × 45–60 सेमी (25–28 दिन के पौधे)' },
      depth: { en: '1 cm in nursery; transplant up to collar', mr: 'रोपवाटिकेत १ सें.मी.; बेडवर मुळांपर्यंत रोप लावा', hi: 'नर्सरी में 1 सेमी; क्यारी में जड़ क्षेत्र तक रोपाई' },
      germinationDays: { min: 5, max: 7, label: '5–7 days (nursery); transplant at 25–28 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 2500,
        maxInrPerAcre: 6500,
        packNote: { en: 'Indicative F1 hybrid seed ~₹450–900 per 10 g pouch (5–7 pouches/acre) or ~₹1.5–2.5/protray seedling', mr: 'अंदाजे संकरित बियाणे ~₹४५०–९०० प्रति १० ग्रॅम पाकीट किंवा रोप ~₹१.५–२.५/रोप', hi: 'अनुमानित संकर बीज ~₹450–900 प्रति 10 ग्राम पैकेट या पौध ~₹1.5–2.5/पौधा' },
        retailPrices: [
          { variety: 'Arka Rakshak / F1 Hybrid', packSize: '10 g packet (~2,500–3,000 seeds)', approxPriceInr: 650, unit: '₹/10 g pack', note: 'Indicative retail seed range' },
          { variety: 'Ready Protray Seedlings', packSize: 'Per seedling (~5,000/acre)', approxPriceInr: 1.75, unit: '₹/seedling', note: 'Indicative shade-net nursery rate' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'high',
      waterRequirementMm: '600–800 mm',
      waterLabel: { en: 'Moderate-High (600–800 mm; uniform drip moisture prevents fruit cracking & blossom-end rot)', mr: 'मध्यम-जास्त (६००–८०० मि.मी.; ठिबकने समतोल ओलावा दिल्यास फळे तडकणे टळते)', hi: 'मध्यम-अधिक (600–800 मिमी; समान नमी से फल फटना रुकता है)' },
      irrigationMethods: { en: 'Drip irrigation + Plastic Mulch (recommended) / Furrow', mr: 'ठिबक सिंचन + मल्चिंग पेपर (सर्वोत्तम)', hi: 'ड्रिप सिंचाई + मल्चिंग (सर्वोत्तम)' },
      fertilizerRecommendation: {
        en: 'ICAR-IIHR hybrid guideline: ~80–100 kg N, 45–60 kg P2O5, 60–80 kg K2O per acre via basal + drip fertigation splits. Adjust per Soil Health Card.',
        mr: 'ICAR-IIHR शिफारस: ~८०–१०० किलो नत्र, ४५–६० किलो स्फुरद, ६०–८० किलो पालाश प्रति एकर (बेसल + ठिबकद्वारे विद्राव्य खते).',
        hi: 'ICAR-IIHR दिशानिर्देश: ~80–100 किग्रा N, 45–60 किग्रा P2O5, 60–80 किग्रा K2O/एकड़ (फर्टिगेशन द्वारा)।'
      },
      organicOptions: { en: '8–10 tonnes FYM/vermicompost + Neem cake (200 kg/acre) + Trichoderma & PSB', mr: '८–१० टन शेणखत/गांडूळखत + निंबोळी पेंड (२०० किलो/एकर)', hi: '8–10 टन गोबर/केंचुआ खाद + नीम खली (200 किग्रा/एकड़)' },
      importantNutrients: { en: 'Calcium (prevents blossom-end rot), Boron, Potassium, Magnesium, Nitrogen', mr: 'कॅल्शियम, बोरॉन, पालाश, मॅग्नेशियम, नत्र', hi: 'कैल्शियम, बोरॉन, पोटाश, मैग्नीशियम, नाइट्रोजन' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Early Blight & Late Blight', mr: 'लवकर करपा व उशिरा करपा', hi: 'अगेती व पछेती झुलसा' },
          symptoms: { en: 'Concentric dark rings on lower leaves (Early) or rapid water-soaked lesions in cool humid weather (Late).', mr: 'खालच्या पानांवर गोलाकार ठिपके किंवा दमट हवामानात पाणीदार काळपट डाग व पांढरी बुरशी.', hi: 'पत्तियों पर गोल चकत्ते या नम मौसम में तेजी से फैलते काले धब्बे।' },
          prevention: { en: 'Staking/trellising, drip irrigation (no overhead splash), wider spacing, removing lower infected leaves.', mr: 'बांबू/तारेचा आधार, ठिबक सिंचन व खालची रोगग्रस्त पाने काढणे.', hi: 'सहारा (स्टेकिंग), ड्रिप सिंचाई व निचली संक्रमित पत्तियां हटाना।' },
          management: { en: 'Use AI Disease Scan and consult KVK for approved protective/systemic fungicides per CIBRC label.', mr: 'पाने तपासणी स्कॅन वापरा व केव्हीके सल्ल्याने शिफारस केलेले बुरशीनाशक वापरा.', hi: 'रोग स्कैन से जांच कर KVK सलाह अनुसार फफूंदनाशी का उपयोग करें।' }
        },
        {
          name: { en: 'Tomato Leaf Curl Virus (ToLCV)', mr: 'पाने गुंडाळणारा विषाणू (कोकडा)', hi: 'पत्ती मोड़क विषाणु (ToLCV)' },
          symptoms: { en: 'Upward curling, puckering, yellowing of young leaves and stunted plants.', mr: 'नवीन पाने वरच्या बाजूला वाकून चुरगळतात व झाड खुंटते.', hi: 'नई पत्तियां ऊपर मुड़कर सिकुड़ती हैं और पौधा बौना रह जाता है।' },
          prevention: { en: 'Resistant hybrids (Arka Rakshak), 40-mesh nursery net, yellow sticky traps, border maize.', mr: 'प्रतिकारक वाण, रोपवाटिकेत जाळी व पिवळे चिकट सापळे.', hi: 'रोधी संकर किस्में, नर्सरी नेट और पीले चिपचिपे ट्रैप।' },
          management: { en: 'Uproot early infected plants immediately; manage whitefly vectors.', mr: 'सुरुवातीची रोगग्रस्त रोपे उपटून टाका व पांढरी माशी नियंत्रित करा.', hi: 'संक्रमित पौधे तुरंत उखाड़ें व सफेद मक्खी रोकें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Fruit Borer (Helicoverpa) & Tuta absoluta', mr: 'फळ पोखरणारी अळी व नागअळी (टुटा)', hi: 'फल छेदक व पिनवर्म (टुटा)' },
          symptoms: { en: 'Round holes in green/ripe fruits or blotch mines on leaves and entry near calyx.', mr: 'फळांवर गोल छिद्रे किंवा पानांवर मोठे पांढरे चट्टे.', hi: 'फलों में गोल छेद या पत्तियों में धब्बेदार सुरंगें।' },
          prevention: { en: 'Marigold trap crop (16:1 rows), pheromone traps (5–6/acre for Helicoverpa & Tuta).', mr: 'झेंडू सापळा पीक (१६:१) व स्वतंत्र कामगंध सापळे लावा.', hi: 'गेंदा ट्रैप फसल (16:1) व अलग-अलग फेरोमोन ट्रैप लगाएं।' },
          management: { en: 'Destroy bored fruits; use HaNPV / neem spray / KVK-guided IPM.', mr: 'किडलेली फळे गोळा करून नष्ट करा; केव्हीके सल्ल्याने उपाय करा.', hi: 'क्षतिग्रस्त फल नष्ट करें व KVK निर्देशित IPM अपनाएं।' }
        },
        {
          name: { en: 'Whitefly & Thrips', mr: 'पांढरी माशी व फुलकिडे', hi: 'सफेद मक्खी व थ्रिप्स' },
          symptoms: { en: 'Transmit Leaf Curl and Bud Necrosis viruses.', mr: 'पाने गुंडाळणारा व बुंधा करपा विषाणू पसरवतात.', hi: 'लीफ कर्ल व नेक्रोसिस वायरस फैलाते हैं।' },
          prevention: { en: 'Silver mulch + yellow/blue sticky traps (10/acre).', mr: 'चंदेरी मल्चिंग व पिवळे/निळे चिकट सापळे.', hi: 'सिल्वर मल्च व पीले/नीले चिपचिपे ट्रैप।' },
          management: { en: 'Neem oil/azadirachtin or KVK-advised vector management.', mr: 'निंबोळी तेल किंवा केव्हीके मार्गदर्शन घ्या.', hi: 'नीम तेल या KVK परामर्श लें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 110, max: 145, label: '110–145 days (first picking 60–70 DAT)' },
      indicators: { en: 'Pick at breaker/pink stage for distant markets or firm red-ripe stage for local sale.', mr: 'लांबच्या बाजारासाठी फळ पिवळसर-गुलाबी रंगावर तर स्थानिक बाजारासाठी पूर्ण लाल झाल्यावर तोडा.', hi: 'दूर की मंडी हेतु हल्के लाल (ब्रेकर) और पास की मंडी हेतु पके लाल फल तोड़ें।' },
      expectedYieldPerAcre: { en: '18–30 tonnes/acre (F1 hybrids under drip)', mr: '१८–३० टन/एकर (ठिबक व संकरित वाण)', hi: '18–30 टन/एकड़ (ड्रिप व संकर किस्म)', minQuintal: 180, maxQuintal: 300 },
      storageInstructions: { en: 'Sort, grade, pack in ventilated plastic crates (avoid stacking bruises), and market promptly at 12–15°C.', mr: 'प्रतवारी करून हवादार क्रेटमध्ये भरा; चिरडणे टाळा व थंड सावलीत ठेवा.', hi: 'ग्रेडिंग कर हवादार क्रेट में भरें और ठंडी छायादार जगह रखें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Karnataka', 'Andhra Pradesh', 'Telangana', 'Madhya Pradesh', 'Gujarat', 'Himachal Pradesh', 'Uttar Pradesh', 'Bihar'],
      preferredIrrigation: ['drip', 'sprinkler', 'borewell'],
      minFarmSizeRecommendedAcres: 0.25
    },
    sourceReference: 'ICAR-IIHR Bengaluru / MPKV Rahuri Vegetable Guide'
  },

  {
    slug: 'onion',
    category: 'vegetables',
    botanicalFamily: 'Amaryllidaceae',
    image: '/assets/crops/onion.svg',
    names: { en: 'Onion', mr: 'कांदा', hi: 'प्याज' },
    aliases: ['kanda', 'pyaj', 'pyaz', 'allium cepa', 'lasalgaon', 'bhima super'],
    scientificName: 'Allium cepa',
    shortDescription: {
      en: 'High-demand bulb crop cultivated in Kharif, Late Kharif (Rangda), and Rabi seasons with strong storage potential in Rabi.',
      mr: 'खरीप, रांगडा व उन्हाळी (रब्बी) कांदा; रब्बी कांदा साठवणुकीस उत्तम.',
      hi: 'खरीफ, लेट खरीफ और रबी में उगाई जाने वाली प्रमुख कंद फसल (रबी प्याज भंडारण हेतु उत्तम)।'
    },
    season: {
      seasons: ['Kharif', 'Rabi'],
      bestSowingMonths: { en: 'June–July (Kharif nursery); Sept (Rangda); Nov–Dec (Rabi transplant)', mr: 'मे–जून (खरीप रोप); सप्टें (रांगडा); नोव्हें–डिसें (उन्हाळी/रब्बी)', hi: 'मई–जून (खरीफ); सितंबर (रांगड़ा); नवंबर–दिसंबर (रबी)' },
      temperatureC: { min: 13, max: 30, label: '13–24°C vegetative; 25–30°C bulb maturity' },
      climate: { en: 'Mild cool weather during leaf growth and dry warm weather during bulb curing.', mr: 'वाढीसाठी थंड तर कांदा पोसताना व काढणीवेळी कोरडे हवामान उत्तम.', hi: 'बढ़वार में हल्की ठंड व कंद पकते समय शुष्क मौसम उपयुक्त।' },
      regionalVariations: {
        en: 'Nashik/Ahmednagar/Pune (MH) lead all three seasons; MP/Gujarat/Bihar grow mainly Rabi.',
        mr: 'नाशिक, नगर व पुणे जिल्ह्यांत खरीप, रांगडा व रब्बी कांदा घेतला जातो.',
        hi: 'महाराष्ट्र (नासिक-पुणे) में तीनों मौसम; मप्र, गुजरात व बिहार में मुख्यतः रबी।'
      }
    },
    soil: {
      suitableTypes: ['Medium Black', 'Black Soil', 'Alluvial Soil', 'Sandy Loam', 'Red Soil'],
      suitableTypesLabel: { en: 'Friable, well-drained Sandy Loam to Medium Black Soils', mr: 'भुसभुशीत, सेंद्रिय युक्त व पाण्याचा उत्तम निचरा होणारी मध्यम जमीन', hi: 'भुरभुरी, अच्छी जल निकास वाली दोमट से मध्यम काली मिट्टी' },
      phMin: 6.0,
      phMax: 7.5,
      soilPreparation: {
        en: 'Plough deeply, break clods finely, and form flat beds or raised BBF beds (1.2 m wide) for drip/sprinkler.',
        mr: 'माती अत्यंत भुसभुशीत करून १.२ मीटर रुंद गादीवाफे (ठिबक/तुषारसाठी) तयार करा.',
        hi: 'मिट्टी को बारीक भुरभुरी कर 1.2 मीटर चौड़ी क्यारियां या उठे बेड बनाएं।'
      },
      drainage: {
        en: 'Waterlogging rots bulbs rapidly, especially in Kharif.',
        mr: 'खरीप हंगामात पाणी साचल्यास कांदा सडतो; उत्तम निचरा आवश्यक.',
        hi: 'जलभराव से कंद सड़ते हैं; खरीफ में उचित जल निकास अनिवार्य है।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Bhima Super / Bhima Dark Red', type: 'Kharif/Rangda Red', durationDays: '100–115', traits: 'ICAR-DOGR Rajgurunagar varieties for Kharif' },
        { name: 'N-2-4-1 / Bhima Kiran / Bhima Shakti', type: 'Rabi Light Red', durationDays: '125–135', traits: 'High storage life (5–6 months) in chawl' },
        { name: 'Phule Samarth', type: 'Rangda/Kharif', durationDays: '105–115', traits: 'MPKV Rahuri variety' }
      ],
      quantityPerAcre: { en: '3–4 kg/acre (nursery transplanting)', mr: '३–४ किलो/एकर (रोप लागवड)', hi: '3–4 किग्रा/एकड़ (नर्सरी रोपाई)' },
      treatment: {
        en: 'Treat seed with Trichoderma (4 g/kg) and raise nursery on raised beds (15 cm high) drenched with Trichoderma to prevent damping-off.',
        mr: 'बियाण्यास ट्रायकोडर्मा लावा; गादीवाफ्यावर रोपवाटिका करून मर रोगापासून बचाव करा.',
        hi: 'बीज को ट्राइकोडर्मा से उपचारित कर उठी हुई क्यारी में नर्सरी तैयार करें।'
      },
      spacing: { en: '15 × 10 cm (transplant 45–50 day old seedlings; clip top 1/3rd)', mr: '१५ × १० सें.मी. (४५–५० दिवसांची रोपे; शेंडे १/३ कापून लावा)', hi: '15 × 10 सेमी (45–50 दिन के पौधे रोपें)' },
      depth: { en: '2–3 cm shallow transplanting (deep planting causes elongated bulbs)', mr: '२–३ सें.मी. उथळ लागवड (खोल लावल्यास कांदा लांबट होतो)', hi: '2–3 सेमी उथली रोपाई' },
      germinationDays: { min: 6, max: 10, label: '6–10 days (nursery); transplant at 45–50 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 3600,
        maxInrPerAcre: 9000,
        packNote: { en: 'Indicative certified DOGR/MPKV seed ~₹1,200–2,200/kg (varies strongly by season; always use fresh <1 yr seed)', mr: 'अंदाजे प्रमाणित बियाणे ~₹१,२००–२,२००/किलो (ताजे बियाणे वापरा)', hi: 'अनुमानित प्रमाणित बीज ~₹1,200–2,200/किग्रा (हमेशा ताजा बीज लें)' },
        retailPrices: [
          { variety: 'Bhima Kiran / N-2-4-1 (DOGR/Certified)', packSize: '500 g pack', approxPriceInr: 850, unit: '₹/500 g pack', note: 'Indicative public-sector/certified range' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'moderate',
      waterRequirementMm: '400–600 mm',
      waterLabel: { en: 'Moderate (400–600 mm; stop irrigation 15 days before harvest for better shelf life)', mr: 'मध्यम (४००–६०० मि.मी.; काढणीपूर्वी १५ दिवस पाणी बंद करा)', hi: 'मध्यम (400–600 मिमी; खुदाई से 15 दिन पहले सिंचाई बंद करें)' },
      irrigationMethods: { en: 'Drip / Micro-sprinkler (best bulb uniformity & thrips reduction)', mr: 'ठिबक / सूक्ष्म तुषार (तुडतुडे/फुलकिडे कमी राहतात व आकार एकसारखा येतो)', hi: 'ड्रिप / माइक्रो-स्प्रिंकलर (थ्रिप्स कम व समान कंद)' },
      fertilizerRecommendation: {
        en: 'ICAR-DOGR guideline: ~44 kg N, 20 kg P2O5, 20 kg K2O + 15–20 kg Sulphur per acre. Excess late N causes thick necks & poor storage! Adjust per Soil Health Card.',
        mr: 'ICAR-DOGR शिफारस: ~४४ किलो नत्र, २० किलो स्फुरद, २० किलो पालाश + १५–२० किलो गंधक प्रति एकर (उशिरा जास्त नत्र देऊ नका, मान जाड होते).',
        hi: 'ICAR-DOGR दिशानिर्देश: ~44 किग्रा N, 20 किग्रा P2O5, 20 किग्रा K2O + 15–20 किग्रा सल्फर/एकड़ (देरी से N न दें)।'
      },
      organicOptions: { en: '6–8 tonnes well-rotted FYM/acre + Trichoderma + PSB + Sulphur', mr: '६–८ टन कुजलेले शेणखत/एकर + ट्रायकोडर्मा + गंधक', hi: '6–8 टन सड़ी गोबर खाद/एकड़ + ट्राइकोडर्मा + सल्फर' },
      importantNutrients: { en: 'Sulphur (pungency & storage), Potassium, Phosphorus, Boron, Zinc', mr: 'गंधक (तिखटपणा व साठवणुकीसाठी), पालाश, स्फुरद, बोरॉन', hi: 'सल्फर, पोटाश, फास्फोरस, बोरॉन' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Purple Blotch & Stemphylium Blight', mr: 'जांभळा करपा व स्टेमफिलियम करपा', hi: 'बैंगनी धब्बा व झुलसा' },
          symptoms: { en: 'Small white sunken spots turning purplish-brown with yellow halos on leaves.', mr: 'पानांवर पांढरे खोलगट ठिपके पडून जांभळे होतात व पाने करपतात.', hi: 'पत्तियों पर सफेद धंसे धब्बे जो बैंगनी-भूरे होकर झुलस जाते हैं।' },
          prevention: { en: 'Raised beds, wider spacing, avoid excess nitrogen, crop rotation.', mr: 'गादीवाफे, संतुलित नत्र व पिकांची फेरपालट.', hi: 'उठी क्यारियां, संतुलित नाइट्रोजन व फसल चक्र।' },
          management: { en: 'Consult KVK for protective fungicide rotation with sticking agent (spreader).', mr: 'चिकट द्रावणासह केव्हीके सुचवलेल्या बुरशीनाशकाची आलटून-पालटून फवारणी करा.', hi: 'स्टीकर के साथ KVK अनुशंसित फफूंदनाशी का उपयोग करें।' }
        },
        {
          name: { en: 'Anthracnose / Twister (Kharif)', mr: 'पीळ / करपा रोग (ट्विस्टर)', hi: 'एंथ्रेक्नोज / मरोड़िया' },
          symptoms: { en: 'Twisting, curling of leaves and abnormal elongated neck.', mr: 'पाने वेडीवाकडी पीळ पडून मान लांब होते.', hi: 'पत्तियां मुड़ जाती हैं और गर्दन लंबी हो जाती है।' },
          prevention: { en: 'Strict Kharif drainage and seedling root dip in Trichoderma.', mr: 'खरीपात उत्तम निचरा व रोप प्रक्रिया.', hi: 'खरीफ में उत्तम जल निकास व पौध जड़ उपचार।' },
          management: { en: 'Consult KVK immediately when curling starts after continuous rain.', mr: 'सतत पावसानंतर लक्षणे दिसताच केव्हीके सल्ला घ्या.', hi: 'लगातार बारिश के बाद लक्षण दिखने पर KVK सलाह लें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Onion Thrips', mr: 'फुलकिडे (थ्रिप्स)', hi: 'प्याज का थ्रिप्स' },
          symptoms: { en: 'Silvery white blotches on leaves, curling tips, and small bulbs.', mr: 'पानांवर पांढरे चट्टे (तपकिरी कीड) व कांदा लहान राहतो.', hi: 'पत्तियों पर चांदी जैसे सफेद धब्बे और कंद छोटे रह जाते हैं।' },
          prevention: { en: 'Barrier crop (2 rows maize around border), blue sticky traps (10/acre), sprinkler irrigation.', mr: 'कडेला मका सापळा पीक, निळे चिकट सापळे व तुषार सिंचन.', hi: 'मेड़ पर मक्का, नीले चिपचिपे ट्रैप व फव्वारा सिंचाई।' },
          management: { en: 'Use neem/fipronil-free biologicals early; consult KVK for safe chemical rotation.', mr: 'निंबोळी अर्क / केव्हीके सुचवलेल्या औषधांची आलटून-पालटून फवारणी करा.', hi: 'नीम अर्क व KVK सलाह अनुसार कीटनाशी बदल-बदल कर छिड़कें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 100, max: 140, label: '100–115 days (Kharif); 125–140 days (Rabi)' },
      indicators: { en: '50–75% of tops fall over naturally ("neck fall") and outer scales dry.', mr: '५०–७५% कांद्याची पात मानेजवळ वाकते (मान पडणे).', hi: '50–75% पत्तियों की गर्दन झुकने (नेक फॉल) पर खुदाई करें।' },
      expectedYieldPerAcre: { en: '80–120 quintals/acre (Kharif); 110–150 quintals/acre (Rabi)', mr: '८०–१२० क्विंटल/एकर (खरीप); ११०–१५० क्विंटल (रब्बी)', hi: '80–120 क्विंटल/एकड़ (खरीफ); 110–150 क्विंटल (रबी)', minQuintal: 80, maxQuintal: 150 },
      storageInstructions: { en: 'Field-cure bulbs 3–4 days covered by leaves, shade-cure 10–15 days, cut neck 2–2.5 cm above bulb, store in ventilated onion chawl.', mr: 'पात झाकून ३–४ दिवस शेतात व १०–१५ दिवस सावलीत सुकवा; २–२.५ सें.मी. मान ठेवून कापा व हवादार चाळीत साठवा.', hi: '3–4 दिन खेत में व 10–15 दिन छाया में सुखाएं; 2–2.5 सेमी गर्दन छोड़कर हवादार भंडार (चॉल) में रखें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Madhya Pradesh', 'Karnataka', 'Gujarat', 'Bihar', 'Rajasthan', 'Andhra Pradesh', 'Uttar Pradesh'],
      preferredIrrigation: ['drip', 'sprinkler', 'borewell'],
      minFarmSizeRecommendedAcres: 0.25
    },
    sourceReference: 'ICAR-DOGR Rajgurunagar (Pune) / MPKV Rahuri'
  },

  {
    slug: 'potato',
    category: 'vegetables',
    botanicalFamily: 'Solanaceae',
    image: '/assets/crops/potato.svg',
    names: { en: 'Potato', mr: 'बटाटा', hi: 'आलू' },
    aliases: ['batata', 'aloo', 'alu', 'solanum tuberosum', 'kufri'],
    scientificName: 'Solanum tuberosum',
    shortDescription: {
      en: 'Cool-season tuber crop cultivated from certified seed tubers on raised ridges with timely earthing-up.',
      mr: 'थंड हवामानातील प्रमुख कंद पीक; प्रमाणित बियाणे बटाट्यांपासून सरी-वरंब्यावर लागवड.',
      hi: 'ठंडे मौसम की प्रमुख कंद फसल, जिसे प्रमाणित बीज आलू से मेड़ों पर उगाया जाता है।'
    },
    season: {
      seasons: ['Rabi', 'Kharif'],
      bestSowingMonths: { en: 'Oct–Nov (Rabi plains); June–July (Pune/Satara Kharif rainfed)', mr: 'ऑक्टो–नोव्हें (रब्बी); जून–जुलै (पुणे/सातारा खरीप)', hi: 'अक्तूबर–नवंबर (रबी मैदानी); जून–जुलाई (खरीफ)' },
      temperatureC: { min: 15, max: 25, label: '15–22°C optimal for tuberization' },
      climate: { en: 'Cool winter nights (<20°C) promote tuber bulking; frost and >30°C heat hurt tuber set.', mr: 'कंद पोसण्यासाठी थंड रात्री (<२०°C) आवश्यक; जास्त उष्णतेत गाठी कमी धरतात.', hi: 'कंद बनने के लिए ठंडी रातें (<20°C) जरूरी; पाला व >30°C गर्मी हानिकारक।' },
      regionalVariations: {
        en: 'UP, West Bengal, Bihar, Punjab, Gujarat grow Rabi potato; Khed/Ambegaon (Pune) & Hassan grow Kharif.',
        mr: 'पुणे (खेड-आंबेगाव), सातारा व कोल्हापूर येथे खरीप व रब्बी दोन्ही हंगामात बटाटा घेतला जातो.',
        hi: 'यूपी, बंगाल, बिहार, पंजाब व गुजरात प्रमुख रबी उत्पादक राज्य हैं।'
      }
    },
    soil: {
      suitableTypes: ['Sandy Loam', 'Alluvial Soil', 'Medium Black', 'Red Soil'],
      suitableTypesLabel: { en: 'Loose, friable, well-drained Sandy Loam to Medium Loam Soils', mr: 'भुसभुशीत, उत्तम निचऱ्याची पोयट्याची व मध्यम जमीन', hi: 'भुरभुरी, अच्छी जल निकास वाली बलुई दोमट से मध्यम मिट्टी' },
      phMin: 5.5,
      phMax: 7.0,
      soilPreparation: {
        en: 'Deep ploughing (20–25 cm) + 2–3 harrowings; form ridges at 60 cm spacing.',
        mr: '२०–२५ सें.मी. खोल नांगरट व भुसभुशीत मशागत करून ६० सें.मी. सरी-वरंबे करा.',
        hi: '20–25 सेमी गहरी जुताई कर 60 सेमी की दूरी पर मेड़ें बनाएं।'
      },
      drainage: {
        en: 'Excellent drainage required; waterlogging causes soft rot and greening/choking.',
        mr: 'पाणी साचल्यास बटाटा सडतो; उत्तम निचरा आवश्यक.',
        hi: 'जलभराव से कंद सड़ जाते हैं; उचित जल निकास जरूरी।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Kufri Jyoti', type: 'Medium Duration', durationDays: '90–100', traits: 'Widely grown, tolerant to early/late blight' },
        { name: 'Kufri Pukhraj', type: 'Early Bulking', durationDays: '75–90', traits: 'High yield, table potato' },
        { name: 'Kufri Bahar / Kufri Chipsona-1', type: 'Table / Processing', durationDays: '95–110', traits: 'High dry matter for chips/fries' }
      ],
      quantityPerAcre: { en: '600–800 kg certified seed tubers/acre (30–40 g whole tubers preferred)', mr: '६००–८०० किलो प्रमाणित बेणे बटाटे/एकर (३०–४० ग्रॅम अखंड बटाटे)', hi: '600–800 किग्रा प्रमाणित बीज आलू/एकड़ (30–40 ग्राम साबुत कंद)' },
      treatment: {
        en: 'Use virus-free cold-stored seed tubers, pre-sprout in shade for 10 days, and treat per CPRI/KVK protocol before planting.',
        mr: 'शीतगृहातील रोगमुक्त बेणे १० दिवस सावलीत कोंब फोडून केव्हीके सल्ल्याने प्रक्रिया करून लावा.',
        hi: 'कोल्ड-स्टोर से लाए स्वस्थ बीज आलू को 10 दिन छाया में अंकुरित कर CPRI/KVK सलाह से उपचारित करें।'
      },
      spacing: { en: '60 × 20 cm', mr: '६० × २० सें.मी.', hi: '60 × 20 सेमी' },
      depth: { en: '5–7 cm on ridge', mr: 'वरंब्यात ५–७ सें.मी. खोल', hi: 'मेड़ में 5–7 सेमी गहराई' },
      germinationDays: { min: 10, max: 15, label: '10–15 days (sprouted tubers)' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 14000,
        maxInrPerAcre: 24000,
        packNote: { en: 'Indicative certified seed tubers ~₹22–32/kg (600–800 kg/acre; major input cost)', mr: 'अंदाजे प्रमाणित बेणे ~₹२२–३२/किलो (६००–८०० किलो/एकर)', hi: 'अनुमानित प्रमाणित बीज आलू ~₹22–32/किग्रा (600–800 किग्रा/एकड़)' },
        retailPrices: [
          { variety: 'Kufri Jyoti / Pukhraj Seed Tubers', packSize: '50 kg bag', approxPriceInr: 1350, unit: '₹/50 kg bag', note: 'Indicative certified cold-store rate' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'moderate',
      waterRequirementMm: '450–600 mm',
      waterLabel: { en: 'Moderate (450–600 mm; uniform moisture at stolon & tuber bulking; stop 10 days before harvest)', mr: 'मध्यम (४५०–६०० मि.मी.; कंद पोसताना समतोल ओलावा; काढणीपूर्वी १० दिवस पाणी बंद)', hi: 'मध्यम (450–600 मिमी; कंद बनते समय समान नमी; खुदाई से 10 दिन पहले बंद)' },
      irrigationMethods: { en: 'Drip / Sprinkler / Furrow (up to 2/3rd ridge height)', mr: 'ठिबक / तुषार / सरी (वरंब्याच्या २/३ उंचीपर्यंत पाणी)', hi: 'ड्रिप / स्प्रिंकलर / नाली (मेड़ की 2/3 ऊंचाई तक)' },
      fertilizerRecommendation: {
        en: 'ICAR-CPRI guideline: ~60–72 kg N, 32–40 kg P2O5, 48 kg K2O per acre (potash improves tuber weight & keeping quality). Adjust per Soil Health Card.',
        mr: 'ICAR-CPRI शिफारस: ~६०–७२ किलो नत्र, ३२–४० किलो स्फुरद, ४८ किलो पालाश प्रति एकर (नत्र दोन हप्त्यांत).',
        hi: 'ICAR-CPRI दिशानिर्देश: ~60–72 किग्रा N, 32–40 किग्रा P2O5, 48 किग्रा K2O/एकड़।'
      },
      organicOptions: { en: '8–10 tonnes well-rotted FYM/acre + Trichoderma + Azotobacter & PSB', mr: '८–१० टन कुजलेले शेणखत/एकर + ट्रायकोडर्मा', hi: '8–10 टन सड़ी गोबर खाद/एकड़ + ट्राइकोडर्मा' },
      importantNutrients: { en: 'Potassium, Nitrogen, Phosphorus, Boron, Calcium', mr: 'पालाश, नत्र, स्फुरद, बोरॉन, कॅल्शियम', hi: 'पोटाश, नाइट्रोजन, फास्फोरस, बोरॉन, कैल्शियम' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Late Blight (Phytophthora infestans)', mr: 'उशिरा करपा', hi: 'पछेती झुलसा' },
          symptoms: { en: 'Water-soaked dark lesions with white cottony mold underneath in cool fog/rain.', mr: 'थंड-दमट धुक्यात पानांवर काळे पाणीदार डाग व खाली पांढरी बुरशी.', hi: 'ठंडे व नम कोहरे में पत्तियों पर काले धब्बे व नीचे सफेद फफूंद।' },
          prevention: { en: 'High earthing-up (covers tubers), blight-tolerant varieties, avoid overhead night irrigation.', mr: 'वेळेवर भर लावणे व रोगमुक्त बेणे.', hi: 'समय पर मिट्टी चढ़ाना व रोगरोधी किस्म।' },
          management: { en: 'Watch IMD weather alerts; consult KVK immediately for preventive/systemic fungicide protection.', mr: 'धुक्याच्या इशाऱ्यानुसार केव्हीके सल्ल्याने त्वरित फवारणी करा.', hi: 'कोहरे की चेतावनी पर तुरंत KVK सलाह से उपचार करें।' }
        },
        {
          name: { en: 'Early Blight & Common Scab', mr: 'लवकर करपा व खवडा', hi: 'अगेती झुलसा व खुरंट (स्कैब)' },
          symptoms: { en: 'Target-board leaf spots or corky scab lesions on tuber skin.', mr: 'पानांवर गोलाकार ठिपके किंवा बटाट्याच्या सालीवर खडबडीत डाग.', hi: 'पत्तियों पर गोल धब्बे या आलू के छिलके पर खुरदरे धब्बे।' },
          prevention: { en: 'Balanced NPK, green manuring, and 3-year non-solanaceous rotation.', mr: 'संतुलित खते व ३ वर्षे पीक फेरपालट.', hi: 'संतुलित खाद व 3 वर्षीय फसल चक्र।' },
          management: { en: 'Consult KVK and use AI Disease Scan for early confirmation.', mr: 'सुरुवातीस रोग स्कॅन व केव्हीके मार्गदर्शन घ्या.', hi: 'रोग स्कैन से जांच व KVK परामर्श लें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Potato Tuber Moth & Aphids', mr: 'बटाटा पोखरणारी अळी व मावा', hi: 'आलू कंद शलभ व माहू' },
          symptoms: { en: 'Tunnels in exposed tubers; aphids transmit viral leaf roll.', mr: 'उघड्या बटाट्यांत भुंगे/अळी पोखरते; मावा विषाणू पसरवतो.', hi: 'खुले कंदों में सुरंगें; माहू वायरस फैलाता है।' },
          prevention: { en: 'Proper earthing-up at 25–30 DAP so no tubers remain exposed; yellow sticky traps.', mr: '२५–३० दिवसांनी चांगली भर लावून बटाटे झाका; पिवळे सापळे लावा.', hi: '25–30 दिन पर मिट्टी चढ़ाकर कंद ढकें; पीले ट्रैप लगाएं।' },
          management: { en: 'Follow KVK IPM guidance and never leave harvested tubers uncovered in field.', mr: 'काढलेले बटाटे शेतात उघडे ठेवू नका; केव्हीके सल्ला घ्या.', hi: 'खोदे गए आलू खेत में खुले न छोड़ें; KVK सलाह लें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 75, max: 110, label: '75–110 days' },
      indicators: { en: 'Haulms turn yellow and dry; skin does not peel when rubbed gently with thumb (skin set).', mr: 'पाला पिवळा पडून वाळतो व बटाट्याची साल बोटाने घासल्यास निघत नाही.', hi: 'पौधे पीले पड़कर सूख जाते हैं और रगड़ने पर छिलका नहीं उतरता।' },
      expectedYieldPerAcre: { en: '80–130 quintals/acre (8–13 tonnes/acre)', mr: '८०–१३० क्विंटल/एकर (८–१३ टन/एकर)', hi: '80–130 क्विंटल/एकड़ (8–13 टन/एकड़)', minQuintal: 80, maxQuintal: 130 },
      storageInstructions: { en: 'Cure tubers in cool shade for 7–10 days; sort damaged/green tubers; store in cold storage (2–4°C) or dark ventilated shade.', mr: 'सावलीत ७–१० दिवस सुकवून कापलेले बटाटे वेगळे करा व शीतगृहात किंवा थंड अंधाऱ्या खोलीत साठवा.', hi: '7–10 दिन छाया में सुखाकर छंटाई करें व कोल्ड स्टोरेज (2–4°C) में रखें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Uttar Pradesh', 'West Bengal', 'Bihar', 'Punjab', 'Gujarat', 'Madhya Pradesh', 'Maharashtra', 'Karnataka', 'Haryana'],
      preferredIrrigation: ['drip', 'sprinkler', 'borewell', 'canal'],
      minFarmSizeRecommendedAcres: 0.25
    },
    sourceReference: 'ICAR-CPRI Shimla / MPKV Rahuri'
  },

  {
    slug: 'chilli',
    category: 'vegetables',
    botanicalFamily: 'Solanaceae',
    image: '/assets/crops/chilli.svg',
    names: { en: 'Chilli (Hot Pepper)', mr: 'मिरची', hi: 'मिर्च' },
    aliases: ['mirchi', 'mirch', 'capsicum annuum', 'byadagi', 'teja', 'guntur'],
    scientificName: 'Capsicum annuum',
    shortDescription: {
      en: 'High-value spice-cum-vegetable crop grown for green fresh pods and dry red chillies.',
      mr: 'हिरवी व लाल वाळलेली मिरची यासाठी तिन्ही हंगामात घेतले जाणारे महत्त्वाचे मसाला-भाजीपाला पीक.',
      hi: 'हरी और लाल सूखी मिर्च के लिए उगाई जाने वाली प्रमुख मसाला एवं सब्जी फसल।'
    },
    season: {
      seasons: ['Kharif', 'Rabi', 'Zaid'],
      bestSowingMonths: { en: 'June–July (Kharif); Sept–Oct (Rabi); Jan–Feb (Summer)', mr: 'जून–जुलै (खरीप); सप्टें–ऑक्टो (रब्बी); जाने–फेब्रु (उन्हाळी)', hi: 'जून–जुलाई (खरीफ); सितंबर–अक्तूबर (रबी); जनवरी–फरवरी (गर्मी)' },
      temperatureC: { min: 20, max: 32, label: '20–32°C' },
      climate: { en: 'Warm humid growth phase with dry sunny weather during red fruit ripening.', mr: 'वाढीसाठी उबदार-दमट हवामान; लाल मिरची वाळवताना कोरडे हवामान उत्तम.', hi: 'बढ़वार में गर्म-आर्द्र व लाल मिर्च पकते समय शुष्क मौसम।' },
      regionalVariations: {
        en: 'Andhra/Telangana (Guntur/Warangal), Karnataka (Byadagi), Maharashtra (Nandurbar/Kolhapur/Nagpur), MP.',
        mr: 'नंदुरबार, कोल्हापूर (लवंगी), नागपूर (भिवापूर) आणि सोलापूर भागात प्रसिद्ध.',
        hi: 'आंध्र, तेलंगाना, कर्नाटक, महाराष्ट्र और मध्य प्रदेश प्रमुख उत्पादक हैं।'
      }
    },
    soil: {
      suitableTypes: ['Black Soil', 'Medium Black', 'Red Soil', 'Sandy Loam', 'Alluvial Soil'],
      suitableTypesLabel: { en: 'Well-drained Black Loam & Sandy Loam Soils rich in humus', mr: 'सेंद्रिय युक्त व उत्तम निचऱ्याची मध्यम काळी किंवा पोयट्याची जमीन', hi: 'अच्छी जल निकास वाली काली दोमट व बलुई दोमट मिट्टी' },
      phMin: 6.0,
      phMax: 7.5,
      soilPreparation: {
        en: 'Deep ploughing + 2–3 harrowings; raised beds (90–120 cm) with silver-black mulch and drip.',
        mr: 'खोल नांगरट करून गादीवाफे (९०–१२० सें.मी.), ठिबक व चंदेरी मल्चिंग वापरा.',
        hi: 'गहरी जुताई कर उठे बेड, ड्रिप व सिल्वर-ब्लैक मल्च लगाएं।'
      },
      drainage: {
        en: 'Cannot tolerate waterlogging; causes Phytophthora root rot and leaf drop.',
        mr: 'पाणी साचल्यास मर रोग व पानगळ होते; निचरा ठेवा.',
        hi: 'जलभराव से जड़ सड़न होती है; उचित निकास बनाए रखें।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Phule Jyoti / Phule Sai', type: 'OPV', durationDays: '150–180', traits: 'MPKV Rahuri high-pungency varieties' },
        { name: 'Arka Harita / Arka Suphal', type: 'IIHR Hybrid/OPV', durationDays: '150–180', traits: 'Powdery mildew & virus tolerant' },
        { name: 'Teja / G4 / Byadagi Dabbi', type: 'Regional Commercial', durationDays: '150–180', traits: 'High pungency (Teja) or high color (Byadagi)' }
      ],
      quantityPerAcre: { en: '80–120 g/acre (F1 hybrids); 250–400 g/acre (OPV nursery)', mr: '८०–१२० ग्रॅम/एकर (संकरित); २५०–४०० ग्रॅम (सुधारित)', hi: '80–120 ग्राम/एकड़ (संकर); 250–400 ग्राम (उन्नत)' },
      treatment: {
        en: 'Treat seed with Trichoderma (4 g/kg) and raise seedlings under 40-mesh insect net to prevent leaf curl virus.',
        mr: 'बियाण्यास ट्रायकोडर्मा प्रक्रिया करा व रोपवाटिकेवर ४०-मेश कीटक जाळी लावा.',
        hi: 'बीज को ट्राइकोडर्मा से उपचारित कर 40-मेश जाली में नर्सरी उगाएं।'
      },
      spacing: { en: '60–90 cm × 45 cm (transplant 35–40 day seedlings)', mr: '६०–९० × ४५ सें.मी. (३५–४० दिवसांची रोपे)', hi: '60–90 × 45 सेमी (35–40 दिन की पौध)' },
      depth: { en: '1 cm in nursery', mr: 'रोपवाटिकेत १ सें.मी.', hi: 'नर्सरी में 1 सेमी' },
      germinationDays: { min: 6, max: 10, label: '6–10 days (nursery); transplant at 35–40 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 2800,
        maxInrPerAcre: 7500,
        packNote: { en: 'Indicative F1 hybrid seed ~₹450–800 per 10 g pack (8–10 packs/acre)', mr: 'अंदाजे संकरित बियाणे ~₹४५०–८०० प्रति १० ग्रॅम पॅक', hi: 'अनुमानित संकर बीज ~₹450–800 प्रति 10 ग्राम पैक' },
        retailPrices: [
          { variety: 'Hybrid Hot Chilli (F1)', packSize: '10 g packet', approxPriceInr: 580, unit: '₹/10 g pack', note: 'Indicative retail hybrid range' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'moderate',
      waterRequirementMm: '500–700 mm',
      waterLabel: { en: 'Moderate (500–700 mm; uniform moisture via drip reduces flower drop)', mr: 'मध्यम (५००–७०० मि.मी.; ठिबक सिंचनाने फुलगळ कमी होते)', hi: 'मध्यम (500–700 मिमी; ड्रिप सिंचाई से फूल झड़ना कम होता है)' },
      irrigationMethods: { en: 'Drip + Mulch / Furrow', mr: 'ठिबक + मल्चिंग / सरी', hi: 'ड्रिप + मल्च / नाली' },
      fertilizerRecommendation: {
        en: 'ICAR guideline: ~50–60 kg N, 25–30 kg P2O5, 25–30 kg K2O per acre in split fertigation doses. Adjust per Soil Health Card.',
        mr: 'ICAR शिफारस: ~५०–६० किलो नत्र, २५–३० किलो स्फुरद, २५–३० किलो पालाश प्रति एकर.',
        hi: 'ICAR दिशानिर्देश: ~50–60 किग्रा N, 25–30 किग्रा P2O5, 25–30 किग्रा K2O/एकड़।'
      },
      organicOptions: { en: '8 tonnes FYM/acre + Neem cake + Vermicompost + Azospirillum & PSB', mr: '८ टन शेणखत/एकर + निंबोळी पेंड + गांडूळखत', hi: '8 टन गोबर खाद/एकड़ + नीम खली + केंचुआ खाद' },
      importantNutrients: { en: 'Nitrogen, Phosphorus, Potassium, Calcium, Boron, Magnesium', mr: 'नत्र, स्फुरद, पालाश, कॅल्शियम, बोरॉन', hi: 'नाइट्रोजन, फास्फोरस, पोटाश, कैल्शियम, बोरॉन' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Chilli Leaf Curl Complex (Churda-Murda)', mr: 'चुरडा-मुरडा (कोकडा)', hi: 'चुर्रा-मुर्रा (पत्ती मोड़क)' },
          symptoms: { en: 'Upward boat-like curling (thrips) or downward cupping (mites) plus viral puckering.', mr: 'पाने वरच्या बाजूला द्रोणासारखी (फुलकिडे) किंवा खालच्या बाजूला वाकतात (कोळी) व विषाणू.', hi: 'पत्तियां ऊपर (थ्रिप्स) या नीचे (माइट) मुड़ती हैं और सिकुड़ती हैं।' },
          prevention: { en: 'Barrier maize crop, silver mulch, blue/yellow sticky traps, net-raised healthy seedlings.', mr: 'कडेला मका, चंदेरी मल्चिंग, निळे/पिवळे सापळे व जाळीतील रोपे.', hi: 'मेड़ पर मक्का, सिल्वर मल्च व नीले/पीले ट्रैप।' },
          management: { en: 'Identify vector (thrips vs mite) with KVK before spraying; rogue virus-infected plants early.', mr: 'थ्रिप्स व कोळी ओळखून केव्हीके सल्ल्याने उपाय करा; विषाणूग्रस्त झाडे उपटा.', hi: 'थ्रिप्स व माइट पहचानकर KVK सलाह लें; वायरस पौधे निकालें।' }
        },
        {
          name: { en: 'Anthracnose / Fruit Rot (Die-back)', mr: 'फळकूज व शेंडे मर (अँथ्रॅकनोज)', hi: 'फल सड़न / डाई-बैक' },
          symptoms: { en: 'Sunken black circular lesions on red fruits and drying of twigs from tip downward.', mr: 'लाल मिरचीवर काळे खोलगट डाग व शेंडे वरून खाली वाळणे.', hi: 'पकी मिर्च पर काले धंसे धब्बे और टहनियों का ऊपर से सूखना।' },
          prevention: { en: 'Disease-free seed, crop rotation, and good airflow.', mr: 'रोगमुक्त बियाणे व पीक फेरपालट.', hi: 'स्वस्थ बीज व फसल चक्र।' },
          management: { en: 'Collect rotten pods and consult KVK for protective sprays in humid weather.', mr: 'सडलेल्या मिरच्या नष्ट करा व केव्हीके सल्ला घ्या.', hi: 'सड़ी मिर्च हटाएं व KVK परामर्श लें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Thrips & Yellow Mite', mr: 'फुलकिडे व कोळी', hi: 'थ्रिप्स व पीली मकड़ी (माइट)' },
          symptoms: { en: 'Distorted small leaves, flower drop, and rusty undersides.', mr: 'पाने आकसणे, फुलगळ व पानांच्या खाली तपकिरी चमक.', hi: 'पत्तियां सिकुड़ना, फूल झड़ना व नीचे तांबे जैसा रंग।' },
          prevention: { en: 'Sticky traps and neem oil/NSKE 5% sprays.', mr: 'चिकट सापळे व निंबोळी अर्क.', hi: 'चिपचिपे ट्रैप व नीम अर्क।' },
          management: { en: 'Rotate modes of action strictly under KVK guidance to avoid resistance.', mr: 'केव्हीके सल्ल्याने कीटकनाशके आलटून-पालटून वापरा.', hi: 'KVK सलाह से कीटनाशी बदल-बदल कर उपयोग करें।' }
        },
        {
          name: { en: 'Fruit Borer (Spodoptera/Helicoverpa)', mr: 'फळ पोखरणारी अळी', hi: 'फल छेदक इल्ली' },
          symptoms: { en: 'Larvae bore holes in pods and cause white papery dry chillies.', mr: 'मिरचीला छिद्र पाडून आत खातात.', hi: 'सुंडी मिर्च में छेद कर नुकसान पहुंचाती है।' },
          prevention: { en: 'Pheromone traps (4–5/acre) and bird perches.', mr: 'कामगंध सापळे व पक्षी थांबे.', hi: 'फेरोमोन ट्रैप व पक्षी मचान।' },
          management: { en: 'Handpick damaged pods; use Bt/neem or KVK IPM.', mr: 'किडलेली मिरची वेगळी करा व केव्हीके सल्ला घ्या.', hi: 'क्षतिग्रस्त फल हटाएं व KVK IPM अपनाएं।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 150, max: 190, label: '150–190 days (green picking starts 65–75 DAT)' },
      indicators: { en: 'Firm glossy dark green pods for fresh green chilli; bright deep red ripe pods for dry chilli.', mr: 'हिरवी चमकदार मिरची (६५–७५ दिवसांपासून) किंवा पूर्ण गडद लाल झाल्यावर वाळवण्यासाठी तोडा.', hi: 'ताजी के लिए चमकदार हरी व सूखी के लिए गहरी लाल मिर्च तोड़ें।' },
      expectedYieldPerAcre: { en: '40–60 quintals/acre (green chilli) or 8–12 quintals/acre (dry red)', mr: '४०–६० क्विंटल/एकर (हिरवी) किंवा ८–१२ क्विंटल (लाल वाळलेली)', hi: '40–60 क्विंटल/एकड़ (हरी) या 8–12 क्विंटल (सूखी लाल)', minQuintal: 40, maxQuintal: 60 },
      storageInstructions: { en: 'Sun-dry red chillies on clean tarpaulin/raised racks to <10% moisture; store in dry airtight bags.', mr: 'लाल मिरची स्वच्छ ताडपत्रीवर १०% पेक्षा कमी ओलाव्यापर्यंत वाळवून साठवा.', hi: 'लाल मिर्च को साफ तिरपाल पर 10% से कम नमी तक सुखाकर रखें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Andhra Pradesh', 'Telangana', 'Karnataka', 'Maharashtra', 'Madhya Pradesh', 'Gujarat', 'Tamil Nadu', 'Odisha'],
      preferredIrrigation: ['drip', 'sprinkler', 'borewell'],
      minFarmSizeRecommendedAcres: 0.25
    },
    sourceReference: 'ICAR-IIHR Bengaluru / MPKV Rahuri'
  },

  {
    slug: 'brinjal',
    category: 'vegetables',
    botanicalFamily: 'Solanaceae',
    image: '/assets/crops/brinjal.svg',
    names: { en: 'Brinjal (Eggplant)', mr: 'वांगी', hi: 'बैंगन' },
    aliases: ['eggplant', 'vangi', 'baingan', 'aubergine', 'solanum melongena', 'manjari gota'],
    scientificName: 'Solanum melongena',
    shortDescription: {
      en: 'Hardy, high-yielding perennial-like vegetable crop grown year-round across India.',
      mr: 'वर्षभर घेता येणारे व चांगले उत्पादन देणारे लोकप्रिय भाजीपाला पीक.',
      hi: 'पूरे भारत में वर्ष भर उगाई जाने वाली टिकाऊ और अधिक उपज देने वाली सब्जी फसल।'
    },
    season: {
      seasons: ['Kharif', 'Rabi', 'Zaid'],
      bestSowingMonths: { en: 'June–July (Kharif); Oct–Nov (Rabi); Jan–Feb (Summer)', mr: 'जून–जुलै; ऑक्टो–नोव्हें; जाने–फेब्रु', hi: 'जून–जुलाई; अक्तूबर–नवंबर; जनवरी–फरवरी' },
      temperatureC: { min: 20, max: 32, label: '20–32°C' },
      climate: { en: 'Warm frost-free climate; adapts well across Kharif, Rabi, and Summer.', mr: 'उबदार व दंवमुक्त हवामान.', hi: 'गर्म व पाला-रहित मौसम।' },
      regionalVariations: {
        en: 'Regional preferences vary widely (thorny/striped purple Manjari Gota in Pune/Satara, black/green oval elsewhere).',
        mr: 'महाराष्ट्रात काटेरी/पट्टेदार वांगी (मांजरी गोटा, कृष्णा काठची वांगी) विशेष लोकप्रिय.',
        hi: 'क्षेत्र के अनुसार गोल, लंबे, बैंगनी व हरे बैंगन की किस्में उगाई जाती हैं।'
      }
    },
    soil: {
      suitableTypes: ['Black Soil', 'Medium Black', 'Alluvial Soil', 'Red Soil', 'Clay Loam'],
      suitableTypesLabel: { en: 'Deep fertile Clay Loam to Medium Black Soils', mr: 'खोल, सुपीक व निचऱ्याची मध्यम काळी ते गाळाची जमीन', hi: 'गहरी उपजाऊ दोमट व मध्यम काली मिट्टी' },
      phMin: 5.5,
      phMax: 7.5,
      soilPreparation: {
        en: 'Deep ploughing + 2 harrowings; raised beds or ridges & furrows at 75–90 cm.',
        mr: 'खोल नांगरट करून ७५–९० सें.मी. अंतरावर सरी-वरंबे किंवा बेड तयार करा.',
        hi: 'गहरी जुताई कर 75–90 सेमी दूरी पर मेड़ या बेड तैयार करें।'
      },
      drainage: {
        en: 'Good drainage avoids bacterial wilt and collar rot.',
        mr: 'पाणी साचल्यास मर रोग वाढतो; निचरा ठेवा.',
        hi: 'जलभराव से उकठा रोग बढ़ता है; निकास रखें।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Manjari Gota / Phule Harit', type: 'OPV', durationDays: '150–180', traits: 'MPKV Rahuri popular round striped/green varieties' },
        { name: 'Arka Anand / Arka Harshitha', type: 'F1 Hybrid (IIHR)', durationDays: '160–180', traits: 'Bacterial wilt resistant' },
        { name: 'Pusa Purple Long / Kalpataru', type: 'OPV / Hybrid', durationDays: '150–170', traits: 'High yield, tender fruits' }
      ],
      quantityPerAcre: { en: '80–120 g/acre (F1 hybrids); 150–200 g/acre (OPV)', mr: '८०–१२० ग्रॅम/एकर (संकरित); १५०–२०० ग्रॅम (सुधारित)', hi: '80–120 ग्राम/एकड़ (संकर); 150–200 ग्राम (उन्नत)' },
      treatment: {
        en: 'Treat seeds with Trichoderma (4 g/kg) and raise nursery on solarized beds.',
        mr: 'ट्रायकोडर्मा (४ ग्रॅम/किलो) बीजप्रक्रिया करून गादीवाफ्यावर रोपे तयार करा.',
        hi: 'ट्राइकोडर्मा से बीजोपचार कर उठी हुई क्यारी में नर्सरी तैयार करें।'
      },
      spacing: { en: '75–90 × 60 cm (transplant 30–35 day seedlings)', mr: '७५–९० × ६० सें.मी. (३०–३५ दिवसांची रोपे)', hi: '75–90 × 60 सेमी (30–35 दिन की पौध)' },
      depth: { en: '1 cm in nursery', mr: 'रोपवाटिकेत १ सें.मी.', hi: 'नर्सरी में 1 सेमी' },
      germinationDays: { min: 6, max: 9, label: '6–9 days (nursery); transplant at 30–35 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 1200,
        maxInrPerAcre: 3600,
        packNote: { en: 'Indicative F1 hybrid ~₹200–350 per 10 g (8–10 packs/acre); OPV lower', mr: 'अंदाजे संकरित बियाणे ~₹२००–३५० प्रति १० ग्रॅम पॅक', hi: 'अनुमानित संकर बीज ~₹200–350 प्रति 10 ग्राम पैक' },
        retailPrices: [
          { variety: 'Hybrid Brinjal (F1)', packSize: '10 g packet', approxPriceInr: 280, unit: '₹/10 g pack', note: 'Indicative retail range' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'moderate',
      waterRequirementMm: '550–700 mm',
      waterLabel: { en: 'Moderate (550–700 mm; regular moisture prevents bitter/tough fruits)', mr: 'मध्यम (५५०–७०० मि.मी.; नियमित पाण्यामुळे फळे मऊ व चमकदार राहतात)', hi: 'मध्यम (550–700 मिमी; नियमित नमी से फल कोमल रहते हैं)' },
      irrigationMethods: { en: 'Drip + Mulch / Furrow', mr: 'ठिबक + मल्चिंग / सरी', hi: 'ड्रिप + मल्च / नाली' },
      fertilizerRecommendation: {
        en: 'ICAR guideline: ~50–60 kg N, 25–30 kg P2O5, 25–30 kg K2O per acre in split doses. Adjust per Soil Health Card.',
        mr: 'ICAR शिफारस: ~५०–६० किलो नत्र, २५–३० किलो स्फुरद, २५–३० किलो पालाश प्रति एकर.',
        hi: 'ICAR दिशानिर्देश: ~50–60 किग्रा N, 25–30 किग्रा P2O5, 25–30 किग्रा K2O/एकड़।'
      },
      organicOptions: { en: '8 tonnes FYM/acre + Neem cake (200 kg/acre) + Azospirillum & PSB', mr: '८ टन शेणखत/एकर + निंबोळी पेंड (२०० किलो)', hi: '8 टन गोबर खाद/एकड़ + नीम खली' },
      importantNutrients: { en: 'Nitrogen, Phosphorus, Potassium, Magnesium, Boron', mr: 'नत्र, स्फुरद, पालाश, मॅग्नेशियम', hi: 'नाइट्रोजन, फास्फोरस, पोटाश, मैग्नीशियम' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Bacterial Wilt & Phomopsis Blight', mr: 'जिवाणूजन्य मर व फळकूज', hi: 'जीवाणु उकठा व फल सड़न' },
          symptoms: { en: 'Sudden green wilting of entire plant or brown sunken spots on fruits.', mr: 'हिरवे झाड अचानक कोमेजते किंवा फळांवर तपकिरी डाग पडतात.', hi: 'पूरा हरा पौधा अचानक मुरझा जाता है या फल पर भूरे धब्बे पड़ते हैं।' },
          prevention: { en: '3-year crop rotation with non-solanaceous crops (maize/marigold), resistant hybrids (Arka Anand).', mr: 'झेंडू/मका सोबत फेरपालट व मर प्रतिकारक वाण.', hi: 'गैर-सोलेनेसी फसल चक्र व रोगरोधी किस्म।' },
          management: { en: 'Uproot wilted plants immediately; avoid excess irrigation.', mr: 'मर आलेली झाडे उपटून नष्ट करा.', hi: 'मुरझाए पौधे तुरंत उखाड़कर नष्ट करें।' }
        },
        {
          name: { en: 'Little Leaf of Brinjal', mr: 'पाने लहान होणे (लिटल लीफ)', hi: 'बैंगन का छोटी पत्ती रोग' },
          symptoms: { en: 'Tiny crowded pale leaves and bushy appearance; no fruiting.', mr: 'झाडाला खूप बारीक पिवळसर पाने येऊन झुडूप तयार होते.', hi: 'पत्तियां बहुत छोटी व झाड़ीदार होकर फल नहीं लगते।' },
          prevention: { en: 'Control leafhopper vectors and remove weed hosts.', mr: 'तुडतुडे नियंत्रण व तणमुक्त शेत.', hi: 'फुदका नियंत्रण व खरपतवार हटाना।' },
          management: { en: 'Uproot affected plants early.', mr: 'रोगट झाडे तात्काळ उपटा.', hi: 'प्रभावित पौधे तुरंत उखाड़ें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Shoot & Fruit Borer (Leucinodes orbonalis)', mr: 'शेंडा व फळ पोखरणारी अळी', hi: 'तना एवं फल छेदक' },
          symptoms: { en: 'Drooping wilted tender shoots and bored holes plugged with frass on fruits.', mr: 'कोवळे शेंडे वाकतात व फळांवर विष्ठेने भरलेली छिद्रे दिसतात.', hi: 'कोमल सिरे मुरझाकर झुकते हैं और फलों में विष्ठा से भरे छेद।' },
          prevention: { en: 'Install 10–12 Leucinodes pheromone traps/acre; clip & destroy drooping shoots twice weekly!', mr: 'एकरी १०–१२ कामगंध सापळे लावा; आठवड्यातून दोनदा वाकलेले शेंडे खुडून नष्ट करा!', hi: '10–12 फेरोमोन ट्रैप/एकड़ लगाएं; मुरझाए सिरे नियमित काटकर नष्ट करें।' },
          management: { en: 'Never dump bored fruits in field; apply neem extract (5%) and consult KVK for safe IPM rotation.', mr: 'किडलेली फळे खोल खड्ड्यात गाडा; निंबोळी अर्क व केव्हीके सल्ल्याने उपाय करा.', hi: 'क्षतिग्रस्त फल खेत में न फेंकें; नीम अर्क व KVK IPM अपनाएं।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 140, max: 185, label: '140–185 days (first picking 55–65 DAT)' },
      indicators: { en: 'Fruits reach tender, bright, glossy marketable size before seeds harden inside.', mr: 'फळे कोवळी, चमकदार व योग्य आकाराची झाल्यावर (बिया कठीण होण्यापूर्वी) तोडणी करा.', hi: 'फल कोमल, चमकदार व बीज सख्त होने से पहले तुड़ाई करें।' },
      expectedYieldPerAcre: { en: '120–180 quintals/acre (12–18 tonnes/acre)', mr: '१२०–१८० क्विंटल/एकर (१२–१८ टन/एकर)', hi: '120–180 क्विंटल/एकड़ (12–18 टन/एकड़)', minQuintal: 120, maxQuintal: 180 },
      storageInstructions: { en: 'Pack gently in ventilated crates/baskets in shade; market within 2–3 days.', mr: 'सावलीत प्रतवारी करून हवादार क्रेटमध्ये भरून तात्काळ विक्रीस पाठवा.', hi: 'छाया में छंटाई कर हवादार क्रेट में भरें और शीघ्र मंडी भेजें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'West Bengal', 'Odisha', 'Bihar', 'Gujarat', 'Karnataka', 'Andhra Pradesh', 'Uttar Pradesh', 'Tamil Nadu'],
      preferredIrrigation: ['drip', 'borewell', 'canal'],
      minFarmSizeRecommendedAcres: 0.25
    },
    sourceReference: 'ICAR-IIHR / MPKV Rahuri Vegetable Package'
  },

  {
    slug: 'cabbage',
    category: 'vegetables',
    botanicalFamily: 'Brassicaceae',
    image: '/assets/crops/cabbage.svg',
    names: { en: 'Cabbage', mr: 'कोबी', hi: 'पत्ता गोभी (बंद गोभी)' },
    aliases: ['kobi', 'patta gobhi', 'band gobhi', 'brassica oleracea'],
    scientificName: 'Brassica oleracea var. capitata',
    shortDescription: {
      en: 'Cool-season leafy head vegetable grown in Rabi and mild Kharif hills/plateaus with high market turnover.',
      mr: 'थंड हवामानातील प्रमुख भाजीपाला पीक; घट्ट गड्डा तयार होण्यासाठी थंड वातावरण उत्तम.',
      hi: 'ठंडे मौसम की प्रमुख पत्तेदार सब्जी फसल।'
    },
    season: {
      seasons: ['Rabi', 'Kharif'],
      bestSowingMonths: { en: 'Sept–Nov (Rabi); June–July (Western MH/Hills)', mr: 'सप्टें–नोव्हें (रब्बी); जून–जुलै (पावसाळी पट्टा)', hi: 'सितंबर–नवंबर (रबी); जून–जुलाई (पर्वतीय/पठारी क्षेत्र)' },
      temperatureC: { min: 15, max: 24, label: '15–22°C optimal for tight heads' },
      climate: { en: 'Cool moist climate; >28°C causes loose heads and high diamondback moth pressure.', mr: 'थंड हवामानात गड्डे घट्ट व वजनदार बनतात.', hi: 'ठंडे मौसम में ठोस गांठें बनती हैं; >28°C पर कीट प्रकोप बढ़ता है।' },
      regionalVariations: {
        en: 'Pune/Nashik/Satara grow round-year except peak April–May heat; North plains grow Oct–Feb.',
        mr: 'पुणे, नाशिक व सातारा पट्ट्यात ऑक्टो–मार्च तसेच खरीपात लागवड.',
        hi: 'उत्तर भारत में अक्तूबर–फरवरी; महाराष्ट्र पठार में खरीफ व रबी।'
      }
    },
    soil: {
      suitableTypes: ['Alluvial Soil', 'Medium Black', 'Sandy Loam', 'Clay Loam'],
      suitableTypesLabel: { en: 'Fertile, well-drained Sandy Loam to Medium Black Soils', mr: 'सुपीक, सेंद्रिय युक्त व निचऱ्याची मध्यम जमीन', hi: 'उपजाऊ, अच्छी जल निकास वाली दोमट व मध्यम मिट्टी' },
      phMin: 6.0,
      phMax: 7.0,
      soilPreparation: {
        en: 'Fine tilth with raised beds or ridges & furrows at 45–60 cm.',
        mr: 'जमीन भुसभुशीत करून ४५–६० सें.मी. वर सऱ्या किंवा गादीवाफे करा.',
        hi: 'बारीक जुताई कर 45–60 सेमी पर मेड़ या क्यारियां बनाएं।'
      },
      drainage: {
        en: 'Avoid waterlogging to prevent black rot and clubroot.',
        mr: 'पाणी साचल्यास काळा कुजवा वाढतो; निचरा ठेवा.',
        hi: 'जलभराव से ब्लैक रॉट बढ़ता है; उचित निकास रखें।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Golden Acre / Pride of India', type: 'Early OPV', durationDays: '65–75 DAT', traits: 'Compact 1–1.5 kg heads' },
        { name: 'Green Express / Saint / Bahar', type: 'F1 Hybrid', durationDays: '65–75 DAT', traits: 'Firm uniform dark-green heads' },
        { name: 'Pusa Drumhead', type: 'Late OPV', durationDays: '85–95 DAT', traits: 'Large flat heads' }
      ],
      quantityPerAcre: { en: '120–150 g/acre (F1 hybrids); 200–250 g/acre (OPV)', mr: '१२०–१५० ग्रॅम/एकर (संकरित); २००–२५० ग्रॅम (सुधारित)', hi: '120–150 ग्राम/एकड़ (संकर); 200–250 ग्राम (उन्नत)' },
      treatment: {
        en: 'Hot-water seed treatment (50°C for 25 min) or KVK-advised bio-treatment prevents black rot.',
        mr: 'काळा कुजवा टाळण्यासाठी गरम पाण्याची (५०°C, २५ मिनिटे) किंवा केव्हीके बीजप्रक्रिया करा.',
        hi: 'ब्लैक रॉट से बचाव हेतु गर्म पानी (50°C, 25 मिनट) या KVK बीजोपचार करें।'
      },
      spacing: { en: '45 × 45 cm or 60 × 45 cm', mr: '४५ × ४५ सें.मी. किंवा ६० × ४५ सें.मी.', hi: '45 × 45 सेमी या 60 × 45 सेमी' },
      depth: { en: '1 cm in nursery', mr: 'रोपवाटिकेत १ सें.मी.', hi: 'नर्सरी में 1 सेमी' },
      germinationDays: { min: 4, max: 6, label: '4–6 days (nursery); transplant at 25–30 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 2400,
        maxInrPerAcre: 5200,
        packNote: { en: 'Indicative F1 hybrid seed ~₹220–400 per 10 g pack (12–15 packs/acre)', mr: 'अंदाजे संकरित बियाणे ~₹२२०–४०० प्रति १० ग्रॅम पॅक', hi: 'अनुमानित संकर बीज ~₹220–400 प्रति 10 ग्राम पैक' },
        retailPrices: [
          { variety: 'F1 Hybrid Cabbage', packSize: '10 g packet', approxPriceInr: 320, unit: '₹/10 g pack', note: 'Indicative retail range' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'moderate',
      waterRequirementMm: '380–500 mm',
      waterLabel: { en: 'Moderate (380–500 mm; uneven watering at head maturity splits heads)', mr: 'मध्यम (३८०–५०० मि.मी.; गड्डा भरताना अनियमित पाण्याने गड्डे तडकतात)', hi: 'मध्यम (380–500 मिमी; असमान सिंचाई से गांठें फटती हैं)' },
      irrigationMethods: { en: 'Drip / Micro-sprinkler / Furrow', mr: 'ठिबक / सूक्ष्म तुषार / सरी', hi: 'ड्रिप / स्प्रिंकलर / नाली' },
      fertilizerRecommendation: {
        en: 'ICAR guideline: ~48–60 kg N, 24 kg P2O5, 24 kg K2O per acre + Boron/Molybdenum where deficient. Adjust per Soil Health Card.',
        mr: 'ICAR शिफारस: ~४८–६० किलो नत्र, २४ किलो स्फुरद, २४ किलो पालाश प्रति एकर.',
        hi: 'ICAR दिशानिर्देश: ~48–60 किग्रा N, 24 किग्रा P2O5, 24 किग्रा K2O/एकड़।'
      },
      organicOptions: { en: '8 tonnes FYM/acre + Vermicompost + Azotobacter & PSB', mr: '८ टन शेणखत/एकर + गांडूळखत', hi: '8 टन गोबर खाद/एकड़ + केंचुआ खाद' },
      importantNutrients: { en: 'Nitrogen, Phosphorus, Potassium, Boron, Calcium', mr: 'नत्र, स्फुरद, पालाश, बोरॉन, कॅल्शियम', hi: 'नाइट्रोजन, फास्फोरस, पोटाश, बोरॉन, कैल्शियम' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Black Rot (Xanthomonas)', mr: 'काळा कुजवा (ब्लॅक रॉट)', hi: 'काला सड़न रोग (ब्लैक रॉट)' },
          symptoms: { en: 'V-shaped yellow lesions from leaf margins with blackened veins.', mr: 'पानांच्या कडेपासून इंग्रजी V आकाराचे पिवळे डाग व काळ्या शिरा.', hi: 'पत्तियों के किनारों से V-आकार के पीले धब्बे व काली नसें।' },
          prevention: { en: 'Hot-water seed treatment, 3-year non-brassica rotation, clean nursery.', mr: 'गरम पाण्याची बीजप्रक्रिया व ३ वर्षे पीक फेरपालट.', hi: 'गर्म पानी बीजोपचार व 3 वर्षीय गैर-गोभी फसल चक्र।' },
          management: { en: 'Avoid working in wet foliage; consult KVK for copper management.', mr: 'ओल्या शेतात काम टाळा व केव्हीके सल्ला घ्या.', hi: 'गीले खेत में काम न करें व KVK सलाह लें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Diamondback Moth (DBM) & Cabbage Butterfly', mr: 'चौकोनी ठिपक्याचा पतंग (डीबीएम) व अळी', hi: 'डायमंडबैक मॉथ व गोभी तितली की इल्ली' },
          symptoms: { en: 'Green wriggling caterpillars eat window holes in outer & inner leaves.', mr: 'हिरव्या अळ्या पानांना असंख्य छिद्रे पाडतात.', hi: 'हरी सुंडियां पत्तियों में छेद करती हैं।' },
          prevention: { en: 'Indian mustard trap crop (2 rows every 25 rows cabbage), pheromone traps (4–5/acre).', mr: 'मोहरी सापळा पीक (२५:२ ओळी) व कामगंध सापळे लावा.', hi: 'सरसों ट्रैप फसल (25:2 कतार) व फेरोमोन ट्रैप लगाएं।' },
          management: { en: 'Spray Bacillus thuringiensis (Bt) / 5% NSKE at early instar; follow KVK IPM.', mr: 'सुरुवातीला बीटी (Bt) / ५% निंबोळी अर्क वापरा; केव्हीके मार्गदर्शन घ्या.', hi: 'शुरुआत में Bt / 5% नीम अर्क व KVK IPM अपनाएं।' }
        },
        {
          name: { en: 'Aphids (Mustard/Cabbage Aphid)', mr: 'मावा', hi: 'माहू (चेपा)' },
          symptoms: { en: 'Waxy grey-green colonies inside curled leaves.', mr: 'पानांच्या गाभ्यात माव्याची वसाहत व चिकटा.', hi: 'पत्तियों के भीतर मटमैले माहू की कॉलोनी।' },
          prevention: { en: 'Yellow sticky traps and timely weeding.', mr: 'पिवळे चिकट सापळे.', hi: 'पीले चिपचिपे ट्रैप।' },
          management: { en: 'Neem soap spray or KVK-advised control well before harvest.', mr: 'निंबोळी अर्क किंवा कापणीपूर्वी केव्हीके सल्ल्याने सुरक्षित उपाय.', hi: 'नीम साबुन स्प्रे या KVK सलाह।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 65, max: 95, label: '65–95 days after transplanting' },
      indicators: { en: 'Heads become firm, compact, and shiny; do not delay or heads burst.', mr: 'गड्डा घट्ट व चमकदार झाल्यावर लगेच कापणी करा (उशीर केल्यास गड्डा फुटतो).', hi: 'गांठ ठोस व चमकदार होते ही कटाई करें (देरी से गांठ फटती है)।' },
      expectedYieldPerAcre: { en: '100–160 quintals/acre (10–16 tonnes/acre)', mr: '१००–१६० क्विंटल/एकर (१०–१६ टन/एकर)', hi: '100–160 क्विंटल/एकड़ (10–16 टन/एकड़)', minQuintal: 100, maxQuintal: 160 },
      storageInstructions: { en: 'Trim excess outer leaves leaving 2–3 wrapper leaves for transit protection; market fresh.', mr: 'संरक्षणासाठी २–३ बाहेरील पाने ठेवून कापा व तात्काळ बाजारात पाठवा.', hi: 'सुरक्षा हेतु 2–3 बाहरी पत्ते छोड़कर काटें और शीघ्र मंडी भेजें।' }
    },
    suitabilityProfile: {
      suitableStates: ['West Bengal', 'Odisha', 'Bihar', 'Maharashtra', 'Gujarat', 'Assam', 'Karnataka', 'Uttar Pradesh', 'Himachal Pradesh'],
      preferredIrrigation: ['drip', 'sprinkler', 'borewell'],
      minFarmSizeRecommendedAcres: 0.25
    },
    sourceReference: 'ICAR-IIVR Varanasi / MPKV Rahuri'
  },

  {
    slug: 'cauliflower',
    category: 'vegetables',
    botanicalFamily: 'Brassicaceae',
    image: '/assets/crops/cauliflower.svg',
    names: { en: 'Cauliflower', mr: 'फ्लॉवर (फुलकोबी)', hi: 'फूलगोभी' },
    aliases: ['phool gobhi', 'gobhi', 'flower', 'phulkobi', 'brassica'],
    scientificName: 'Brassica oleracea var. botrytis',
    shortDescription: {
      en: 'High-value winter cole crop requiring temperature-matched varieties for snowy-white compact curds.',
      mr: 'पांढराशुभ्र घट्ट गड्डा मिळवण्यासाठी हवामानानुसार वाण निवड आवश्यक असणारे भाजीपाला पीक.',
      hi: 'सफेद व ठोस फूल पाने के लिए तापमान-अनुकूल किस्म वाली प्रमुख गोभी फसल।'
    },
    season: {
      seasons: ['Rabi', 'Kharif'],
      bestSowingMonths: { en: 'July–Aug (Early); Sept–Oct (Mid); Nov (Late)', mr: 'जुलै–ऑगस्ट (लवकर); सप्टें–ऑक्टो (मध्यम); नोव्हें (उशिरा)', hi: 'जुलाई–अगस्त (अगेती); सितंबर–अक्तूबर (मध्यम); नवंबर (पछेती)' },
      temperatureC: { min: 14, max: 25, label: '15–22°C for curd formation (match maturity group!)' },
      climate: { en: 'Very temperature-sensitive; sowing a winter variety in warm weather causes buttoning or leafy curds.', mr: 'तापमानास अत्यंत संवेदनशील; हंगामानुसारच वाण निवडावा.', hi: 'तापमान के प्रति संवेदनशील; मौसम अनुसार ही किस्म चुनें।' },
      regionalVariations: {
        en: 'Bihar, West Bengal, UP, MP, Maharashtra (Pune/Nashik/Nagpur).',
        mr: 'पुणे, नाशिक, सातारा व नागपूर पट्ट्यात मोठ्या प्रमाणावर लागवड.',
        hi: 'बिहार, बंगाल, यूपी, मप्र और महाराष्ट्र प्रमुख उत्पादक हैं।'
      }
    },
    soil: {
      suitableTypes: ['Alluvial Soil', 'Medium Black', 'Sandy Loam', 'Clay Loam'],
      suitableTypesLabel: { en: 'Deep, rich Loamy to Medium Black Soils', mr: 'खोल, कसदार पोयट्याची व मध्यम काळी जमीन', hi: 'गहरी उपजाऊ दोमट व मध्यम काली मिट्टी' },
      phMin: 6.0,
      phMax: 7.0,
      soilPreparation: {
        en: 'Fine tilth with high organic manure; form ridges/beds at 45–60 cm.',
        mr: 'भरपूर शेणखत मिसळून ४५–६० सें.मी. वर सऱ्या किंवा गादीवाफे करा.',
        hi: 'गोबर खाद मिलाकर 45–60 सेमी पर मेड़ या क्यारियां बनाएं।'
      },
      drainage: {
        en: 'Requires clean drainage; avoid low pH (<5.5) where Molybdenum deficiency (whiptail) occurs.',
        mr: 'निचरा चांगला हवा; आम्लधर्मी जमिनीत मॉलिब्डेनमची कमतरता येते.',
        hi: 'उचित जल निकास आवश्यक; अम्लीय मिट्टी में मॉलिब्डेनम की कमी होती है।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Pusa Meghna / Early Kunwari', type: 'Early Group', durationDays: '60–70 DAT', traits: 'Tolerates 22–26°C early autumn' },
        { name: 'Pusa Sharad / Pusa Hybrid-2', type: 'Mid Group', durationDays: '75–85 DAT', traits: 'Compact white curd (16–20°C)' },
        { name: 'Pusa Snowball K-1', type: 'Late Snowball', durationDays: '90–105 DAT', traits: 'Snow-white curds in peak winter (10–16°C)' }
      ],
      quantityPerAcre: { en: '120–160 g/acre (F1 hybrids); 200–250 g/acre (OPV)', mr: '१२०–१६० ग्रॅम/एकर (संकरित); २००–२५० ग्रॅम (सुधारित)', hi: '120–160 ग्राम/एकड़ (संकर); 200–250 ग्राम (उन्नत)' },
      treatment: {
        en: 'Hot-water seed treatment (50°C, 25 min) + Trichoderma nursery drench.',
        mr: 'गरम पाण्याची बीजप्रक्रिया (५०°C, २५ मिनिटे) व रोपवाटिकेत ट्रायकोडर्मा वापरा.',
        hi: 'गर्म पानी बीजोपचार (50°C, 25 मिनट) व नर्सरी में ट्राइकोडर्मा उपयोग करें।'
      },
      spacing: { en: '60 × 45 cm or 45 × 45 cm', mr: '६० × ४५ सें.मी. किंवा ४५ × ४५ सें.मी.', hi: '60 × 45 सेमी या 45 × 45 सेमी' },
      depth: { en: '1 cm in nursery', mr: 'रोपवाटिकेत १ सें.मी.', hi: 'नर्सरी में 1 सेमी' },
      germinationDays: { min: 4, max: 6, label: '4–6 days (nursery); transplant at 25–30 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 3000,
        maxInrPerAcre: 6500,
        packNote: { en: 'Indicative F1 hybrid seed ~₹300–500 per 10 g pack (10–14 packs/acre)', mr: 'अंदाजे संकरित बियाणे ~₹३००–५०० प्रति १० ग्रॅम पॅक', hi: 'अनुमानित संकर बीज ~₹300–500 प्रति 10 ग्राम पैक' },
        retailPrices: [
          { variety: 'F1 Hybrid Cauliflower', packSize: '10 g packet', approxPriceInr: 420, unit: '₹/10 g pack', note: 'Indicative retail range' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'moderate',
      waterRequirementMm: '350–500 mm',
      waterLabel: { en: 'Moderate (350–500 mm; steady moisture prevents buttoning)', mr: 'मध्यम (३५०–५०० मि.मी.; नियमित पाण्याने गड्डा चांगला पोसतो)', hi: 'मध्यम (350–500 मिमी; नियमित नमी से फूल अच्छा बनता है)' },
      irrigationMethods: { en: 'Drip / Furrow / Micro-sprinkler (before curd emergence)', mr: 'ठिबक / सरी सिंचन', hi: 'ड्रिप / नाली सिंचाई' },
      fertilizerRecommendation: {
        en: 'ICAR guideline: ~50–60 kg N, 25–30 kg P2O5, 25–30 kg K2O per acre + Boron (prevents brown rot/hollow stem) & Molybdenum (whiptail). Adjust per Soil Health Card.',
        mr: 'ICAR शिफारस: ~५०–६० किलो नत्र, २५–३० किलो स्फुरद, २५–३० किलो पालाश प्रति एकर + बोरॉन व मॉलिब्डेनम.',
        hi: 'ICAR दिशानिर्देश: ~50–60 किग्रा N, 25–30 किग्रा P2O5, 25–30 किग्रा K2O/एकड़ + बोरॉन व मॉलिब्डेनम।'
      },
      organicOptions: { en: '8–10 tonnes FYM/acre + Azotobacter & PSB', mr: '८–१० टन शेणखत/एकर + अझोटोबॅक्टर', hi: '8–10 टन गोबर खाद/एकड़ + एजोटोबैक्टर' },
      importantNutrients: { en: 'Boron, Molybdenum, Nitrogen, Potassium, Phosphorus', mr: 'बोरॉन, मॉलिब्डेनम, नत्र, पालाश, स्फुरद', hi: 'बोरॉन, मॉलिब्डेनम, नाइट्रोजन, पोटाश, फास्फोरस' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Black Rot & Alternaria Leaf Spot', mr: 'काळा कुजवा व करपा', hi: 'काला सड़न व अल्टरनेरिया धब्बा' },
          symptoms: { en: 'V-shaped yellowing on leaf margins or dark concentric spots.', mr: 'पानांच्या कडेवर V आकाराचे पिवळे डाग.', hi: 'पत्तियों के किनारों पर V-आकार का पीलापन।' },
          prevention: { en: 'Hot-water seed treatment and crop rotation.', mr: 'गरम पाण्याची बीजप्रक्रिया व फेरपालट.', hi: 'गर्म पानी बीजोपचार व फसल चक्र।' },
          management: { en: 'Consult KVK for copper/fungicide guidance.', mr: 'लक्षणे दिसताच केव्हीके सल्ला घ्या.', hi: 'लक्षण दिखने पर KVK सलाह लें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Diamondback Moth & Tobacco Caterpillar', mr: 'चौकोनी ठिपक्याचा पतंग व पाने खाणारी अळी', hi: 'डायमंडबैक मॉथ व तंबाकू इल्ली' },
          symptoms: { en: 'Holes in wrapper leaves and soiled curds.', mr: 'पाने खाऊन गड्डे खराब करतात.', hi: 'पत्तियों में छेद कर फूल को गंदा करती हैं।' },
          prevention: { en: 'Mustard trap crop + pheromone traps.', mr: 'मोहरी सापळा पीक व कामगंध सापळे.', hi: 'सरसों ट्रैप फसल व फेरोमोन ट्रैप।' },
          management: { en: 'Spray Bt or 5% neem extract early; consult KVK.', mr: 'बीटी / ५% निंबोळी अर्क वापरा किंवा केव्हीके मार्गदर्शन घ्या.', hi: 'शुरुआत में Bt / 5% नीम अर्क या KVK सलाह।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 65, max: 110, label: '65–110 days after transplanting (group-dependent)' },
      indicators: { en: 'Curds are compact, bright white, and tight before florets begin separating (riciness).', mr: 'गड्डा घट्ट व पांढराशुभ्र असतानाच कापा (फुलोरा विस्कळीत होण्यापूर्वी).', hi: 'फूल ठोस व सफेद रहते ही कटाई करें (फैलने से पहले)।' },
      expectedYieldPerAcre: { en: '80–130 quintals/acre (8–13 tonnes/acre)', mr: '८०–१३० क्विंटल/एकर (८–१३ टन/एकर)', hi: '80–130 क्विंटल/एकड़ (8–13 टन/एकड़)', minQuintal: 80, maxQuintal: 130 },
      storageInstructions: { en: 'Blanch curds with outer wrapper leaves 3–4 days before harvest to preserve whiteness; retain outer leaves during transport.', mr: 'रंग पांढरा राहण्यासाठी काढणीपूर्वी ३–४ दिवस बाहेरील पानांनी गड्डा झाका व पानांसह बाजारात पाठवा.', hi: 'सफेदी बनाए रखने के लिए कटाई से 3–4 दिन पहले पत्तियों से ढकें और पत्तियों सहित मंडी भेजें।' }
    },
    suitabilityProfile: {
      suitableStates: ['West Bengal', 'Bihar', 'Uttar Pradesh', 'Madhya Pradesh', 'Maharashtra', 'Gujarat', 'Haryana', 'Odisha'],
      preferredIrrigation: ['drip', 'sprinkler', 'borewell'],
      minFarmSizeRecommendedAcres: 0.25
    },
    sourceReference: 'ICAR-IIVR Varanasi / MPKV Rahuri'
  },

  {
    slug: 'okra',
    category: 'vegetables',
    botanicalFamily: 'Malvaceae',
    image: '/assets/crops/okra.svg',
    names: { en: 'Okra (Lady Finger / Bhindi)', mr: 'भेंडी', hi: 'भिंडी' },
    aliases: ['bhindi', 'bhendi', 'lady finger', 'abelmoschus', 'arka anamika'],
    scientificName: 'Abelmoschus esculentus',
    shortDescription: {
      en: 'Fast-growing Kharif and Summer warm-season vegetable giving regular cash income every 2–3 days.',
      mr: 'उबदार हवामानात झपाट्याने वाढणारे व दर २–३ दिवसांनी उत्पन्न देणारे भाजीपाला पीक.',
      hi: 'गर्म मौसम में तेजी से बढ़ने वाली सब्जी फसल, जिससे हर 2–3 दिन में तुड़ाई मिलती है।'
    },
    season: {
      seasons: ['Kharif', 'Zaid'],
      bestSowingMonths: { en: 'June–July (Kharif); Feb–March (Summer)', mr: 'जून–जुलै (खरीप); फेब्रु–मार्च (उन्हाळी)', hi: 'जून–जुलाई (खरीफ); फरवरी–मार्च (गर्मी)' },
      temperatureC: { min: 22, max: 36, label: '22–36°C (seed fails to germinate <16°C)' },
      climate: { en: 'Warm humid climate; frost intolerant.', mr: 'उबदार व दमट हवामान; थंडीत वाढ थांबते.', hi: 'गर्म व आर्द्र जलवायु; पाले व ठंड में वृद्धि रुकती है।' },
      regionalVariations: {
        en: 'Grown across Maharashtra, Gujarat, WB, Bihar, UP, AP, and TN in Kharif and Summer.',
        mr: 'संपूर्ण महाराष्ट्रात खरीप व उन्हाळी हंगामात भेंडी घेतली जाते.',
        hi: 'महाराष्ट्र, गुजरात, बंगाल, बिहार और यूपी में खरीफ व गर्मी में उगाई जाती है।'
      }
    },
    soil: {
      suitableTypes: ['Black Soil', 'Medium Black', 'Sandy Loam', 'Alluvial Soil', 'Red Soil'],
      suitableTypesLabel: { en: 'Well-drained Sandy Loam to Medium Black Soils', mr: 'उत्तम निचऱ्याची हलकी ते मध्यम काळी जमीन', hi: 'अच्छी जल निकास वाली दोमट से मध्यम काली मिट्टी' },
      phMin: 6.0,
      phMax: 7.5,
      soilPreparation: {
        en: '1 ploughing + 2 harrowings; form ridges & furrows at 45–60 cm.',
        mr: '१ नांगरट व २ कुळवण्या करून ४५–६० सें.मी. वर सऱ्या पाडा.',
        hi: '1 जुताई व 2 हैरो चलाकर 45–60 सेमी पर मेड़ें बनाएं।'
      },
      drainage: {
        en: 'Avoid waterlogged patches.',
        mr: 'पाणी साचू देऊ नका.',
        hi: 'जलभराव से बचें।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Arka Anamika', type: 'YVMV Tolerant OPV', durationDays: '95–105', traits: 'Dark green tender fruits' },
        { name: 'Phule Utkarsha / Parbhani Kranti', type: 'OPV', durationDays: '95–105', traits: 'SAU Maharashtra YVMV tolerant varieties' },
        { name: 'Radhika / Samrat F1', type: 'Hybrid', durationDays: '100–115', traits: 'High yield, continuous picking' }
      ],
      quantityPerAcre: { en: '2–3 kg/acre (Summer/Hybrids); 4–5 kg/acre (Kharif OPV)', mr: '२–३ किलो/एकर (उन्हाळी/संकरित); ४–५ किलो (खरीप)', hi: '2–3 किग्रा/एकड़ (गर्मी/संकर); 4–5 किग्रा (खरीफ)' },
      treatment: {
        en: 'Soak seeds in lukewarm water for 12 hours for faster germination, shade-dry, and treat with Trichoderma (4 g/kg).',
        mr: 'लवकर उगवणीसाठी १२ तास कोमट पाण्यात भिजवून सावलीत सुकवा व ट्रायकोडर्मा लावा.',
        hi: 'शीघ्र अंकुरण हेतु 12 घंटे गुनगुने पानी में भिगोकर छाया में सुखाएं व ट्राइकोडर्मा उपचार करें।'
      },
      spacing: { en: '45 × 30 cm (Summer) or 60 × 30 cm (Kharif)', mr: '४५ × ३० सें.मी. (उन्हाळी) किंवा ६० × ३० सें.मी. (खरीप)', hi: '45 × 30 सेमी (गर्मी) या 60 × 30 सेमी (खरीफ)' },
      depth: { en: '2–3 cm', mr: '२–३ सें.मी.', hi: '2–3 सेमी' },
      germinationDays: { min: 5, max: 8, label: '5–8 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 1400,
        maxInrPerAcre: 4200,
        packNote: { en: 'Indicative OPV ~₹350–500/kg; F1 hybrids ~₹1,400–2,000/kg', mr: 'अंदाजे सुधारित बियाणे ~₹३५०–५००/किलो; संकरित ~₹१,४००–२,०००/किलो', hi: 'अनुमानित उन्नत बीज ~₹350–500/किग्रा; संकर ~₹1,400–2,000/किग्रा' },
        retailPrices: [
          { variety: 'Hybrid Okra (F1)', packSize: '500 g pack', approxPriceInr: 950, unit: '₹/500 g pack', note: 'Indicative retail range' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'moderate',
      waterRequirementMm: '400–550 mm',
      waterLabel: { en: 'Moderate (400–550 mm; every 4–6 days in Summer for tender pods)', mr: 'मध्यम (४००–५०० मि.मी.; उन्हाळ्यात दर ४–६ दिवसांनी पाणी)', hi: 'मध्यम (400–550 मिमी; गर्मी में हर 4–6 दिन सिंचाई)' },
      irrigationMethods: { en: 'Drip / Furrow', mr: 'ठिबक / सरी सिंचन', hi: 'ड्रिप / नाली सिंचाई' },
      fertilizerRecommendation: {
        en: 'ICAR guideline: ~40 kg N, 20 kg P2O5, 20 kg K2O per acre (50% N basal, 50% N at 30 DAS). Adjust per Soil Health Card.',
        mr: 'ICAR शिफारस: ~४० किलो नत्र, २० किलो स्फुरद, २० किलो पालाश प्रति एकर.',
        hi: 'ICAR दिशानिर्देश: ~40 किग्रा N, 20 किग्रा P2O5, 20 किग्रा K2O/एकड़।'
      },
      organicOptions: { en: '6 tonnes FYM/acre + Azospirillum & PSB', mr: '६ टन शेणखत/एकर + अझोस्पिरिलम व पीएसबी', hi: '6 टन गोबर खाद/एकड़ + एजोस्पिरिलम व PSB' },
      importantNutrients: { en: 'Nitrogen, Phosphorus, Potassium, Magnesium', mr: 'नत्र, स्फुरद, पालाश, मॅग्नेशियम', hi: 'नाइट्रोजन, फास्फोरस, पोटाश, मैग्नीशियम' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Yellow Vein Mosaic Virus (YVMV)', mr: 'पिवळा शिरा मोझॅक (केवडा)', hi: 'पीत शिरा मोजेक (YVMV)' },
          symptoms: { en: 'Yellowing of leaf veins turning entire leaf pale yellow; stunted yellowish fruits.', mr: 'पानांच्या शिरा पिवळ्या होऊन संपूर्ण पान व शेंगा पिवळसर होतात.', hi: 'पत्तियों की नसें पीली होकर पूरी पत्ती व फल पीले पड़ जाते हैं।' },
          prevention: { en: 'Grow YVMV-tolerant hybrids/OPVs and control whitefly from day 10.', mr: 'रोगप्रतिकारक वाण वापरा व पांढरी माशी नियंत्रित ठेवा.', hi: 'रोधी किस्में बोएं व सफेद मक्खी रोकें।' },
          management: { en: 'Uproot early affected plants and place yellow sticky traps.', mr: 'सुरुवातीची रोगट झाडे उपटून टाका व पिवळे सापळे लावा.', hi: 'प्रारंभिक रोगी पौधे उखाड़ें व पीले ट्रैप लगाएं।' }
        },
        {
          name: { en: 'Powdery Mildew', mr: 'भुरी रोग', hi: 'चूर्णिल आसिता' },
          symptoms: { en: 'White powdery patches on leaf undersides and upper surfaces.', mr: 'पानांवर पांढरी भुकटी जमा होते.', hi: 'पत्तियों पर सफेद पाउडर जैसी परत।' },
          prevention: { en: 'Proper spacing and avoiding dense shade.', mr: 'योग्य अंतर ठेवा.', hi: 'उचित पौध दूरी रखें।' },
          management: { en: 'Consult KVK for safe sulphur/bio-control between pickings.', mr: 'तोडणी सुरू असल्याने केव्हीके सल्ल्याने कमी अवशेष कालावधीचा उपाय करा.', hi: 'नियमित तुड़ाई के कारण KVK से सुरक्षित उपाय पूछें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Shoot & Fruit Borer (Earias spp.)', mr: 'शेंडा व फळ पोखरणारी अळी', hi: 'तना एवं फल छेदक' },
          symptoms: { en: 'Drooping shoots and curved/bored okra pods.', mr: 'शेंडे वाळतात व भेंडी वाकडी होऊन छिद्रे पडतात.', hi: 'टहनियां मुरझाती हैं व भिंडी टेढ़ी होकर छेद दिखते हैं।' },
          prevention: { en: 'Clip affected shoots, install pheromone traps (4–5/acre), remove wild Malvaceae weeds.', mr: 'वाकलेले शेंडे खुडून नष्ट करा व कामगंध सापळे लावा.', hi: 'मुरझाए सिरे नष्ट करें व फेरोमोन ट्रैप लगाएं।' },
          management: { en: 'Spray 5% neem extract after picking; strictly observe waiting period for any KVK spray.', mr: 'तोडणीनंतर ५% निंबोळी अर्क फवारा; केव्हीके सल्ल्यानेच प्रतीक्षा कालावधी पाळून औषध वापरा.', hi: 'तुड़ाई के बाद 5% नीम अर्क छिड़कें; प्रतीक्षा अवधि का ध्यान रखें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 90, max: 115, label: '90–115 days (picking starts 45–50 DAS)' },
      indicators: { en: 'Pick 7–10 cm long tender pods every 2–3 days before they turn fibrous.', mr: 'दर २–३ दिवसांनी ७–१० सें.मी. कोवळी भेंडी तोडा (जून होऊ देऊ नका).', hi: 'हर 2–3 दिन में 7–10 सेमी लंबी कोमल भिंडी तोड़ें (रेशेदार न होने दें)।' },
      expectedYieldPerAcre: { en: '40–60 quintals/acre (4–6 tonnes/acre)', mr: '४०–६० क्विंटल/एकर (४–६ टन/एकर)', hi: '40–60 क्विंटल/एकड़ (4–6 टन/एकड़)', minQuintal: 40, maxQuintal: 60 },
      storageInstructions: { en: 'Sort gently (avoid bruising), sprinkle light mist/keep in ventilated baskets, market same or next day.', mr: 'हवादार टोपलीत/क्रेटमध्ये भरून १–२ दिवसांत बाजारात पाठवा.', hi: 'हवादार टोकरियों में भरकर 1–2 दिन में मंडी भेजें।' }
    },
    suitabilityProfile: {
      suitableStates: ['West Bengal', 'Bihar', 'Odisha', 'Gujarat', 'Maharashtra', 'Andhra Pradesh', 'Uttar Pradesh', 'Assam'],
      preferredIrrigation: ['drip', 'borewell', 'canal'],
      minFarmSizeRecommendedAcres: 0.25
    },
    sourceReference: 'ICAR-IIVR / MPKV Rahuri'
  },

  {
    slug: 'watermelon',
    category: 'fruits',
    botanicalFamily: 'Cucurbitaceae',
    image: '/assets/crops/watermelon.svg',
    names: { en: 'Watermelon', mr: 'कलिंगड (टरबूज)', hi: 'तरबूज' },
    aliases: ['kalingad', 'tarbuj', 'tarbooz', 'citrullus', 'sugar baby'],
    scientificName: 'Citrullus lanatus',
    shortDescription: {
      en: 'Short-duration Summer/Zaid cucurbit fruit crop yielding high returns with drip & mulching.',
      mr: 'उन्हाळी हंगामात ठिबक व मल्चिंगवर कमी दिवसांत (७५–९० दिवस) भरपूर नफा देणारे पीक.',
      hi: 'गर्मी (जायद) में ड्रिप व मल्चिंग के साथ 75–90 दिनों में अच्छी आय देने वाली फल फसल।'
    },
    season: {
      seasons: ['Zaid', 'Kharif'],
      bestSowingMonths: { en: 'Dec–Feb (Summer peak); June–July (dry-zone Kharif)', mr: 'डिसें–फेब्रु (उन्हाळी मुख्य); जून–जुलै', hi: 'दिसंबर–फरवरी (गर्मी मुख्य); जून–जुलाई' },
      temperatureC: { min: 24, max: 36, label: '24–35°C (high sunshine increases sweetness Brix)' },
      climate: { en: 'Warm, dry, sunny climate; rains at ripening lower sweetness and cause fruit cracking.', mr: 'उबदार व कोरडे सूर्यप्रकाशित हवामान गोडव्यासाठी उत्तम.', hi: 'गर्म, शुष्क और धूप वाला मौसम मिठास (ब्रिक्स) बढ़ाता है।' },
      regionalVariations: {
        en: 'Maharashtra (Solapur/Nashik/Sangli), UP riverbeds, AP, Karnataka, and Rajasthan.',
        mr: 'सोलापूर, नाशिक, सांगली व नगर जिल्ह्यांत उन्हाळी कलिंगड मोठ्या प्रमाणावर घेतले जाते.',
        hi: 'यूपी, महाराष्ट्र, कर्नाटक, आंध्र और राजस्थान प्रमुख उत्पादक हैं।'
      }
    },
    soil: {
      suitableTypes: ['Sandy Loam', 'Alluvial Soil', 'Red Soil', 'Medium Black'],
      suitableTypesLabel: { en: 'Deep, well-drained Sandy Loam & Riverbed Alluvial Soils', mr: 'उत्तम निचऱ्याची वाळूमिश्रित पोयट्याची व नदीकाठची जमीन', hi: 'गहरी, अच्छी जल निकास वाली बलुई दोमट व नदी कछार मिट्टी' },
      phMin: 6.0,
      phMax: 7.2,
      soilPreparation: {
        en: 'Form raised beds at 2–2.5 m row spacing with inline drip and silver-black plastic mulch.',
        mr: '२ ते २.५ मीटर अंतरावर गादीवाफे, इनलाईन ठिबक व चंदेरी-काळे मल्चिंग वापरा.',
        hi: '2–2.5 मीटर दूरी पर बेड बनाकर ड्रिप व सिल्वर-ब्लैक मल्च बिछाएं।'
      },
      drainage: {
        en: 'Roots rot quickly under stagnant water; ensure thorough drainage.',
        mr: 'पाणी साचल्यास मुळे सडतात; निचरा ठेवा.',
        hi: 'जलभराव से जड़ें सड़ जाती हैं; उत्तम निकास आवश्यक।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Sugar Baby / Arka Manik', type: 'OPV', durationDays: '80–90', traits: 'Sweet dark-green / striped fruits' },
        { name: 'Kiran / Melody / Madhubala', type: 'F1 Icebox / Black', durationDays: '75–85', traits: 'High TSS (11–13% Brix), uniform 3–5 kg fruits' },
        { name: 'Namdhari NS 295 / Bahubali', type: 'F1 Striped Jumbo', durationDays: '80–90', traits: 'Long transport keeping quality' }
      ],
      quantityPerAcre: { en: '350–500 g/acre (F1 hybrids); 1–1.2 kg/acre (OPV)', mr: '३५०–५०० ग्रॅम/एकर (संकरित); १–१.२ किलो (सुधारित)', hi: '350–500 ग्राम/एकड़ (संकर); 1–1.2 किग्रा (उन्नत)' },
      treatment: {
        en: 'Pre-soak seeds 6–8 hours and treat with Trichoderma (4 g/kg) before direct dibbling or protray sowing.',
        mr: 'बियाणे ६–८ तास भिजवून ट्रायकोडर्मा प्रक्रिया करून टोकण किंवा रोप लागवड करा.',
        hi: 'बीजों को 6–8 घंटे भिगोकर ट्राइकोडर्मा उपचार के बाद बुवाई या प्रो-ट्रे में लगाएं।'
      },
      spacing: { en: '200–250 × 60–90 cm', mr: '२००–२५० × ६०–९० सें.मी.', hi: '200–250 × 60–90 सेमी' },
      depth: { en: '2–3 cm', mr: '२–३ सें.मी.', hi: '2–3 सेमी' },
      germinationDays: { min: 4, max: 7, label: '4–7 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 3500,
        maxInrPerAcre: 7500,
        packNote: { en: 'Indicative F1 hybrid seed ~₹450–850 per 50 g pouch (~8–10 pouches/acre)', mr: 'अंदाजे संकरित बियाणे ~₹४५०–८५० प्रति ५० ग्रॅम पाकीट', hi: 'अनुमानित संकर बीज ~₹450–850 प्रति 50 ग्राम पैकेट' },
        retailPrices: [
          { variety: 'F1 Hybrid Watermelon (Icebox/Striped)', packSize: '50 g packet', approxPriceInr: 650, unit: '₹/50 g pack', note: 'Indicative retail range' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'moderate',
      waterRequirementMm: '400–550 mm',
      waterLabel: { en: 'Moderate (400–550 mm; reduce/stop irrigation 7–10 days before harvest to boost sweetness)', mr: 'मध्यम (४००–५०० मि.मी.; काढणीपूर्वी ७–१० दिवस पाणी कमी करा म्हणजे गोडवा वाढेल)', hi: 'मध्यम (400–550 मिमी; कटाई से 7–10 दिन पहले सिंचाई कम करें ताकि मिठास बढ़े)' },
      irrigationMethods: { en: 'Drip + Mulch (strongly recommended)', mr: 'ठिबक + मल्चिंग पेपर', hi: 'ड्रिप + मल्चिंग' },
      fertilizerRecommendation: {
        en: 'ICAR guideline: ~40–48 kg N, 24 kg P2O5, 32–40 kg K2O per acre (potash & boron boost Brix/sweetness). Adjust per Soil Health Card.',
        mr: 'ICAR शिफारस: ~४०–४८ किलो नत्र, २४ किलो स्फुरद, ३२–४० किलो पालाश प्रति एकर (फळ पोसताना पालाश व बोरॉन उपयुक्त).',
        hi: 'ICAR दिशानिर्देश: ~40–48 किग्रा N, 24 किग्रा P2O5, 32–40 किग्रा K2O/एकड़।'
      },
      organicOptions: { en: '6–8 tonnes FYM/acre + Vermicompost + Neem cake + Azotobacter & PSB', mr: '६–८ टन शेणखत/एकर + गांडूळखत + निंबोळी पेंड', hi: '6–8 टन गोबर खाद/एकड़ + केंचुआ खाद + नीम खली' },
      importantNutrients: { en: 'Potassium, Boron, Calcium, Nitrogen, Phosphorus', mr: 'पालाश, बोरॉन, कॅल्शियम, नत्र, स्फुरद', hi: 'पोटाश, बोरॉन, कैल्शियम, नाइट्रोजन, फास्फोरस' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Downy Mildew & Powdery Mildew', mr: 'केवडा व भुरी रोग', hi: 'तुलासिता व चूर्णिल आसिता' },
          symptoms: { en: 'Yellow angular spots on upper leaves (Downy) or white powder (Powdery).', mr: 'पानांवर पिवळे कोनीय ठिपके (केवडा) किंवा पांढरी भुकटी (भुरी).', hi: 'पत्तियों पर पीले कोणीय धब्बे या सफेद चूर्ण।' },
          prevention: { en: 'Drip irrigation (keeps foliage dry) and good air circulation.', mr: 'ठिबक सिंचन वापरा (पाने ओली होऊ देऊ नका).', hi: 'ड्रिप सिंचाई से पत्तियों को सूखा रखें।' },
          management: { en: 'Consult KVK at first symptoms.', mr: 'सुरुवातीची लक्षणे दिसताच केव्हीके सल्ला घ्या.', hi: 'प्रारंभिक लक्षण पर KVK सलाह लें।' }
        },
        {
          name: { en: 'Bud Necrosis / Mosaic Virus', mr: 'बड नेक्रोसिस व मोझॅक विषाणू', hi: 'बड नेक्रोसिस व मोजेक वायरस' },
          symptoms: { en: 'Necrosis of growing tips, mottled curled leaves, misshapen fruits.', mr: 'शेंडे करपणे, पाने पिवळसर-चुरगळणे.', hi: 'कोमल सिरे सूखना, पत्तियां सिकुड़ना व फल टेढ़े होना।' },
          prevention: { en: 'Silver mulch + blue/yellow sticky traps for thrips/aphids.', mr: 'चंदेरी मल्चिंग व निळे/पिवळे सापळे.', hi: 'सिल्वर मल्च व नीले/पीले ट्रैप।' },
          management: { en: 'Uproot infected vines early.', mr: 'रोगट वेल सुरुवातीसच उपटून टाका.', hi: 'संक्रमित बेलें शुरुआत में ही उखाड़ दें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Fruit Fly & Red Pumpkin Beetle', mr: 'फळमाशी व तांबडा भुंगा', hi: 'फल मक्खी व लाल कद्दू भृंग' },
          symptoms: { en: 'Maggots rot fruits from inside after sting; beetles chew young cotyledons.', mr: 'फळमाशीच्या डंखाने फळ आत सडते; भुंगे कोवळी पाने खातात.', hi: 'फल मक्खी डंक मारकर फल सड़ाती है; भृंग नए पत्ते खाते हैं।' },
          prevention: { en: 'Install 6–8 Cue-lure fruit fly traps/acre at flowering! Keep honeybees safe during morning pollination.', mr: 'फुलोऱ्यापासून एकरी ६–८ क्यू-ल्युर फळमाशी सापळे लावा! सकाळी मधमाश्यांच्या वेळेत फवारणी टाळा.', hi: 'फूल आने पर 6–8 क्यू-ल्योर फल मक्खी ट्रैप लगाएं; सुबह परागण समय स्प्रे न करें।' },
          management: { en: 'Collect and bury stung fruits; use bait traps per KVK.', mr: 'डंख मारलेली फळे नष्ट करा व कामगंध/विषारी आमिष सापळे वापरा.', hi: 'संक्रमित फल दबाएं और KVK अनुसार ट्रैप उपयोग करें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 75, max: 95, label: '75–95 days' },
      indicators: { en: 'Tendril nearest fruit stalk dries brown, ground spot turns creamy-yellow, dull hollow sound on thumping.', mr: 'फळाजवळची दोरी (तंतू) वाळते, जमिनीला लागलेला भाग पिवळसर होतो व वाजवल्यास दबलेला आवाज येतो.', hi: 'फल के पास का तंतु सूख जाता है, जमीन से लगा हिस्सा पीला पड़ता है और थपथपाने पर भारी आवाज आती है।' },
      expectedYieldPerAcre: { en: '120–180 quintals/acre (12–18 tonnes/acre)', mr: '१२०–१८० क्विंटल/एकर (१२–१८ टन/एकर)', hi: '120–180 क्विंटल/एकड़ (12–18 टन/एकड़)', minQuintal: 120, maxQuintal: 180 },
      storageInstructions: { en: 'Harvest with 2–3 cm stalk; avoid sun-scald by covering harvested piles with paddy straw; transport cushioned.', mr: '२–३ सें.मी. देठ ठेवून कापा; पेंढ्याने झाकून थंड सावलीत ठेवा.', hi: '2–3 सेमी डंठल सहित तोड़ें, पुआल से ढकें व सुरक्षित परिवहन करें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Uttar Pradesh', 'Karnataka', 'Andhra Pradesh', 'Rajasthan', 'Gujarat', 'Madhya Pradesh', 'Odisha'],
      preferredIrrigation: ['drip', 'borewell'],
      minFarmSizeRecommendedAcres: 0.5
    },
    sourceReference: 'ICAR-IIHR Bengaluru / MPKV Rahuri'
  },

  {
    slug: 'garlic',
    category: 'spices',
    botanicalFamily: 'Amaryllidaceae',
    image: '/assets/crops/garlic.svg',
    names: { en: 'Garlic', mr: 'लसूण', hi: 'लहसुन' },
    aliases: ['lasun', 'lahsun', 'lehsun', 'allium sativum', 'godavari'],
    scientificName: 'Allium sativum',
    shortDescription: {
      en: 'High-value Rabi spice bulb crop propagated vegetatively from uniform healthy cloves.',
      mr: 'रब्बी हंगामातील फायदेशीर मसाला कंद पीक; निरोगी व टपोऱ्या पाकळ्यांपासून लागवड.',
      hi: 'रबी की उच्च मूल्य वाली मसाला फसल, जिसकी रोपाई स्वस्थ कलियों से की जाती है।'
    },
    season: {
      seasons: ['Rabi'],
      bestSowingMonths: { en: 'October to November', mr: 'ऑक्टोबर ते नोव्हेंबर', hi: 'अक्तूबर से नवंबर' },
      temperatureC: { min: 12, max: 25, label: '12–22°C vegetative; 25–28°C curing' },
      climate: { en: 'Cool, dry winter for bulb formation and dry weather at harvest.', mr: 'थंड व कोरडा हिवाळा कंद पोसण्यासाठी उत्तम.', hi: 'कंद बनने हेतु ठंडी और पकते समय शुष्क जलवायु।' },
      regionalVariations: {
        en: 'Madhya Pradesh (Mandsaur/Neemuch), Rajasthan, Gujarat, UP, and Maharashtra (Pune/Nashik/Satara).',
        mr: 'मध्य प्रदेश, राजस्थान व महाराष्ट्रात पुणे/नाशिक/सातारा जिल्ह्यांत रब्बी लसूण.',
        hi: 'मप्र (मंदसौर-नीमच), राजस्थान, गुजरात और यूपी प्रमुख उत्पादक हैं।'
      }
    },
    soil: {
      suitableTypes: ['Medium Black', 'Alluvial Soil', 'Sandy Loam', 'Black Soil'],
      suitableTypesLabel: { en: 'Friable, rich Loamy to Medium Black Soils', mr: 'भुसभुशीत, सेंद्रिय युक्त व निचऱ्याची मध्यम काळी जमीन', hi: 'भुरभुरी, उपजाऊ दोमट से मध्यम काली मिट्टी' },
      phMin: 6.0,
      phMax: 7.5,
      soilPreparation: {
        en: 'Fine tilth with raised beds or flat beds; avoid heavy clay that restricts bulb expansion.',
        mr: 'कंद चांगले पोसण्यासाठी माती अत्यंत भुसभुशीत करून गादीवाफे करा.',
        hi: 'कंद विकास हेतु मिट्टी को बारीक भुरभुरी कर उठे बेड बनाएं।'
      },
      drainage: {
        en: 'Good drainage essential to avoid basal rot.',
        mr: 'पाणी साचल्यास बुंधा सडतो; निचरा ठेवा.',
        hi: 'जलभराव से तना सड़न होती है; जल निकास रखें।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Godavari / Phule Baswant', type: 'Purple-Pink Bold', durationDays: '135–150', traits: 'MPKV Rahuri popular varieties' },
        { name: 'G-282 (Yamuna Safed-3)', type: 'White Extra Bold', durationDays: '140–150', traits: 'NHRDF high-yield bold cloves' },
        { name: 'Bhima Omkar / Bhima Purple', type: 'Improved (DOGR)', durationDays: '125–140', traits: 'Good storage & uniform cloves' }
      ],
      quantityPerAcre: { en: '200–250 kg cloves/acre (select outer bold cloves)', mr: '२००–२५० किलो निवडक टपोऱ्या पाकळ्या/एकर', hi: '200–250 किग्रा स्वस्थ बड़ी कलियां/एकड़' },
      treatment: {
        en: 'Dip cloves in Trichoderma / KVK-recommended carbendazim solution for 15–20 min before dibbling.',
        mr: 'लागवडीपूर्वी पाकळ्या ट्रायकोडर्मा किंवा केव्हीके सल्ल्याने प्रक्रिया करून लावा.',
        hi: 'रोपाई से पहले कलियों को ट्राइकोडर्मा या KVK सलाह से उपचारित करें।'
      },
      spacing: { en: '15 × 10 cm', mr: '१५ × १० सें.मी.', hi: '15 × 10 सेमी' },
      depth: { en: '3–4 cm (pointed tip upwards)', mr: '३–४ सें.मी. (टोकेरी भाग वर ठेवून)', hi: '3–4 सेमी (नुकीला सिरा ऊपर रखें)' },
      germinationDays: { min: 7, max: 12, label: '7–12 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 16000,
        maxInrPerAcre: 30000,
        packNote: { en: 'Indicative seed bulb cost fluctuates strongly with mandi rates (~₹80–130/kg; 200–250 kg/acre)', mr: 'अंदाजे बेणे लसूण खर्च बाजारभावावर अवलंबून असतो (~₹८०–१३०/किलो)', hi: 'अनुमानित बीज लहसुन लागत बाजार भाव पर निर्भर (~₹80–130/किग्रा)' },
        retailPrices: [
          { variety: 'G-282 / Phule Baswant Seed Bulbs', packSize: '50 kg bag', approxPriceInr: 5200, unit: '₹/50 kg bag', note: 'Indicative seasonal seed-bulb estimate' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'moderate',
      waterRequirementMm: '400–550 mm',
      waterLabel: { en: 'Moderate (400–550 mm; stop irrigation 15 days before harvest)', mr: 'मध्यम (४००–५०० मि.मी.; काढणीपूर्वी १५ दिवस पाणी बंद)', hi: 'मध्यम (400–550 मिमी; खुदाई से 15 दिन पहले सिंचाई बंद)' },
      irrigationMethods: { en: 'Drip / Micro-sprinkler / Check basin', mr: 'ठिबक / सूक्ष्म तुषार / वाफे', hi: 'ड्रिप / स्प्रिंकलर / क्यारी' },
      fertilizerRecommendation: {
        en: 'ICAR-DOGR guideline: ~40 kg N, 20 kg P2O5, 20 kg K2O + 15–20 kg Sulphur per acre. Adjust per Soil Health Card.',
        mr: 'ICAR-DOGR शिफारस: ~४० किलो नत्र, २० किलो स्फुरद, २० किलो पालाश + १५–२० किलो गंधक प्रति एकर.',
        hi: 'ICAR-DOGR दिशानिर्देश: ~40 किग्रा N, 20 किग्रा P2O5, 20 किग्रा K2O + 15–20 किग्रा सल्फर/एकड़।'
      },
      organicOptions: { en: '8 tonnes FYM/acre + Trichoderma + Sulphur', mr: '८ टन शेणखत/एकर + ट्रायकोडर्मा + गंधक', hi: '8 टन गोबर खाद/एकड़ + ट्राइकोडर्मा + सल्फर' },
      importantNutrients: { en: 'Sulphur (aroma & storability), Potassium, Nitrogen, Phosphorus, Boron', mr: 'गंधक, पालाश, नत्र, स्फुरद, बोरॉन', hi: 'सल्फर, पोटाश, नाइट्रोजन, फास्फोरस, बोरॉन' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Purple Blotch & Stemphylium Blight', mr: 'जांभळा करपा', hi: 'बैंगनी धब्बा व झुलसा' },
          symptoms: { en: 'Purplish-brown elliptical spots on leaves causing tip dieback.', mr: 'पानांवर जांभळट डाग पडून शेंडे करपतात.', hi: 'पत्तियों पर बैंगनी-भूरे धब्बे और सिरे सूखना।' },
          prevention: { en: 'Crop rotation, well-drained beds, balanced N.', mr: 'पीक फेरपालट व गादीवाफे.', hi: 'फसल चक्र व उठी क्यारियां।' },
          management: { en: 'Consult KVK for protective fungicide rotation.', mr: 'केव्हीके सल्ल्याने फवारणी करा.', hi: 'KVK सलाह से उपचार करें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Thrips', mr: 'फुलकिडे (थ्रिप्स)', hi: 'थ्रिप्स' },
          symptoms: { en: 'Silvery streaks on leaves and poor bulb size.', mr: 'पानांवर पांढरट चट्टे व गड्डा लहान राहतो.', hi: 'पत्तियों पर चांदी जैसी धारियां व छोटे कंद।' },
          prevention: { en: 'Blue sticky traps (10/acre) and micro-sprinkler/drip.', mr: 'निळे चिकट सापळे व सूक्ष्म तुषार.', hi: 'नीले चिपचिपे ट्रैप।' },
          management: { en: 'Neem extract or KVK IPM.', mr: 'निंबोळी अर्क किंवा केव्हीके सल्ला.', hi: 'नीम अर्क या KVK सलाह।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 130, max: 155, label: '130–155 days' },
      indicators: { en: 'Tops turn yellowish-brown and begin falling over.', mr: 'पात पिवळी पडून मानेजवळ वाकते.', hi: 'पत्तियां पीली-भूरी होकर झुकने लगती हैं।' },
      expectedYieldPerAcre: { en: '35–55 quintals/acre', mr: '३५–५५ क्विंटल/एकर', hi: '35–55 क्विंटल/एकड़', minQuintal: 35, maxQuintal: 55 },
      storageInstructions: { en: 'Cure bulbs in shade with tops for 10–15 days, tie bundles or trim tops leaving 2.5 cm, store in dry ventilated racks.', mr: 'सावलीत १०–१५ दिवस सुकवून पातीच्या जुड्या बांधून किंवा २.५ सें.मी. मान ठेवून हवादार खोलीत साठवा.', hi: 'छाया में 10–15 दिन सुखाकर 2.5 सेमी डंठल छोड़कर हवादार रैक में रखें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Madhya Pradesh', 'Rajasthan', 'Gujarat', 'Uttar Pradesh', 'Maharashtra', 'Punjab', 'Odisha'],
      preferredIrrigation: ['drip', 'sprinkler', 'borewell'],
      minFarmSizeRecommendedAcres: 0.25
    },
    sourceReference: 'ICAR-DOGR Pune / NHRDF'
  },

  {
    slug: 'turmeric',
    category: 'spices',
    botanicalFamily: 'Zingiberaceae',
    image: '/assets/crops/turmeric.svg',
    names: { en: 'Turmeric', mr: 'हळद', hi: 'हल्दी' },
    aliases: ['halad', 'haldi', 'curcuma longa', 'salem', 'waigaon', 'rajapuri'],
    scientificName: 'Curcuma longa',
    shortDescription: {
      en: 'High-value 8–9 month rhizome spice crop suited to well-drained red/black loams with raised-bed drip irrigation.',
      mr: '८–९ महिन्यांचे प्रमुख मसाला कंद पीक; गादीवाफे व ठिबकवर उत्तम उत्पादन व कुरकुमिन.',
      hi: '8–9 महीने की उच्च मूल्य वाली प्रकंद मसाला फसल, उठी क्यारी व ड्रिप पर उत्तम उपज।'
    },
    season: {
      seasons: ['Kharif'],
      bestSowingMonths: { en: 'May–June (on pre-monsoon/monsoon onset)', mr: 'मे अखेर ते जून (पूर्वमॉन्सून/मॉन्सून सुरुवातीस)', hi: 'मई अंत से जून' },
      temperatureC: { min: 20, max: 35, label: '20–35°C (warm & humid)' },
      climate: { en: 'Warm humid climate with 1,200+ mm moisture or assured drip.', mr: 'उबदार व दमट हवामान आणि खात्रीशीर पाणी.', hi: 'गर्म-आर्द्र मौसम और सुनिश्चित सिंचाई।' },
      regionalVariations: {
        en: 'Sangli/Satara/Hingoli/Nanded (MH), Erode (TN), Nizamabad (TS), and Odisha.',
        mr: 'सांगली, सातारा (वायगाव/राजापुरी), हिंगोली व नांदेड जिल्ह्यांत प्रसिद्ध सेलम हळद.',
        hi: 'महाराष्ट्र (सांगली), तेलंगाना (निजामाबाद), तमिलनाडु (इरोड) प्रमुख केंद्र हैं।'
      }
    },
    soil: {
      suitableTypes: ['Medium Black', 'Red Soil', 'Alluvial Soil', 'Sandy Loam'],
      suitableTypesLabel: { en: 'Friable, well-drained Red Loam & Medium Black Soils (avoid heavy calcareous clay)', mr: 'उत्तम निचऱ्याची भुसभुशीत तांबडी व मध्यम काळी जमीन (चोपण व चिकणमाती टाळा)', hi: 'अच्छी जल निकास वाली भुरभुरी लाल दोमट व मध्यम काली मिट्टी' },
      phMin: 5.5,
      phMax: 7.5,
      soilPreparation: {
        en: '3–4 deep ploughings + harrowings; form raised beds (120 cm wide, 25–30 cm high) with drip.',
        mr: '३–४ वेळा खोल नांगरट करून ४ फूट (१२० सें.मी.) रुंद व १ फूट उंच गादीवाफे तयार करा.',
        hi: '3–4 जुताई कर 120 सेमी चौड़ी व 25–30 सेमी ऊंची क्यारियां (बेड) बनाएं।'
      },
      drainage: {
        en: 'Crucial! Stagnant water causes catastrophic rhizome rot (gadda kuj).',
        mr: 'पाणी साचल्यास कंदकुज रोग वेगाने पसरतो; निचरा अत्यावश्यक!',
        hi: 'जलभराव से प्रकंद सड़न होती है; जल निकास अत्यंत आवश्यक!'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Salem', type: 'High Yielding Commercial', durationDays: '240–260', traits: 'Popular in Sangli/Marathwada, good curcumin' },
        { name: 'Phule Swarupa', type: 'Improved (MPKV)', durationDays: '240–255', traits: '5.1% curcumin, rhizome-rot tolerant' },
        { name: 'Pratibha / Waigaon', type: 'High Curcumin', durationDays: '225–240', traits: 'ICAR-IISR Pratibha & GI-tagged Waigaon (>5% curcumin)' }
      ],
      quantityPerAcre: { en: '800–1,000 kg healthy mother/finger rhizomes/acre (30–40 g pieces)', mr: '८००–१,००० किलो निरोगी मातृकंद/बगल गड्डे बेणे प्रति एकर', hi: '800–1,000 किग्रा स्वस्थ प्रकंद बीज/एकड़' },
      treatment: {
        en: 'Dip seed rhizomes for 30 min in Trichoderma + Pseudomonas or KVK-recommended fungicide + insecticide dip, then shade-dry.',
        mr: 'लागवडीपूर्वी बेणे ३० मिनिटे ट्रायकोडर्मा/सुडोमोनास किंवा केव्हीके सुचवलेल्या द्रावणात बुडवून सावलीत सुकवा.',
        hi: 'रोपाई से पहले कंदों को 30 मिनट ट्राइकोडर्मा/KVK अनुशंसित घोल में डुबोकर छाया में सुखाएं।'
      },
      spacing: { en: '30 × 22.5 cm (2–3 rows on 120 cm raised bed)', mr: '३० × २२.५ सें.मी. (गादीवाफ्यावर २ ते ३ ओळी)', hi: '30 × 22.5 सेमी (बेड पर 2–3 कतारें)' },
      depth: { en: '5–7 cm', mr: '५–७ सें.मी.', hi: '5–7 सेमी' },
      germinationDays: { min: 15, max: 25, label: '15–25 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 32000,
        maxInrPerAcre: 55000,
        packNote: { en: 'Indicative seed rhizome cost ~₹35–55/kg (800–1,000 kg/acre; highest initial investment crop)', mr: 'अंदाजे बेणे खर्च ~₹३५–५५/किलो (८००–१,००० किलो/एकर)', hi: 'अनुमानित बीज प्रकंद लागत ~₹35–55/किग्रा (800–1,000 किग्रा/एकड़)' },
        retailPrices: [
          { variety: 'Salem / Phule Swarupa Seed Rhizomes', packSize: '50 kg bag', approxPriceInr: 2200, unit: '₹/50 kg bag', note: 'Indicative seasonal seed-rhizome rate' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'high',
      waterRequirementMm: '1200–1500 mm',
      waterLabel: { en: 'High (1,200–1,500 mm across 8–9 months; light frequent drip keeps beds moist, never soggy)', mr: 'जास्त (१,२००–१,५०० मि.मी.; ठिबकद्वारे बेड ओलसर ठेवा, चिखल करू नका)', hi: 'अधिक (1,200–1,500 मिमी; ड्रिप से बेड नम रखें, कीचड़ न होने दें)' },
      irrigationMethods: { en: 'Drip + Organic/Straw Mulching (essential) / Sprinkler', mr: 'ठिबक + सेंद्रिय पालापाचोळा आच्छादन (अत्यावश्यक)', hi: 'ड्रिप + पुआल मल्चिंग (अत्यंत उपयोगी)' },
      fertilizerRecommendation: {
        en: 'MPKV/IISR guideline: ~80 kg N, 40 kg P2O5, 48 kg K2O per acre in splits (basal + 45, 90, 120 DAP) + Micronutrients (Fe, Zn, Mg). Adjust per Soil Health Card.',
        mr: 'MPKV/IISR शिफारस: ~८० किलो नत्र, ४० किलो स्फुरद, ४८ किलो पालाश प्रति एकर + लोह, झिंक, मॅग्नेशियम. माती परीक्षणानुसार द्या.',
        hi: 'ICAR-IISR दिशानिर्देश: ~80 किग्रा N, 40 किग्रा P2O5, 48 किग्रा K2O/एकड़ + सूक्ष्म पोषक तत्व।'
      },
      organicOptions: { en: '10–12 tonnes well-rotted FYM/acre + Neem cake (400 kg/acre) + Trichoderma & Azospirillum', mr: '१०–१२ टन कुजलेले शेणखत/एकर + निंबोळी पेंड (४०० किलो) + ट्रायकोडर्मा', hi: '10–12 टन गोबर खाद/एकड़ + नीम खली (400 किग्रा) + ट्राइकोडर्मा' },
      importantNutrients: { en: 'Potassium, Nitrogen, Phosphorus, Iron, Zinc, Magnesium', mr: 'पालाश, नत्र, स्फुरद, लोह, झिंक, मॅग्नेशियम', hi: 'पोटाश, नाइट्रोजन, फास्फोरस, आयरन, जिंक, मैग्नीशियम' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Rhizome Rot (Gadda Kuj)', mr: 'कंदकुज रोग', hi: 'प्रकंद सड़न (राइजोम रॉट)' },
          symptoms: { en: 'Yellowing of lower leaves, collar softening, and foul-smelling rotting rhizomes.', mr: 'खालची पाने पिवळी पडून बुंधा मऊ होतो व कंद सडतात.', hi: 'निचली पत्तियां पीली पड़कर तना मुलायम होता है और कंद सड़ते हैं।' },
          prevention: { en: 'Raised beds, healthy treated seed, Trichoderma in FYM, zero waterlogging.', mr: 'गादीवाफे, बेणे प्रक्रिया, शेणखतात ट्रायकोडर्मा व उत्तम निचरा.', hi: 'उठे बेड, बीजोपचार, गोबर खाद में ट्राइकोडर्मा व जल निकास।' },
          management: { en: 'Rogue affected clumps and drench neighboring beds per KVK advisory.', mr: 'रोगट बेटे काढून आजूबाजूच्या बेडवर केव्हीके सल्ल्याने आळवणी करा.', hi: 'प्रभावित पौधे निकालें व KVK सलाह से ड्रेंचिंग करें।' }
        },
        {
          name: { en: 'Leaf Blotch & Leaf Spot (Taphira / Karpa)', mr: 'करपा व पानांवरील ठिपके', hi: 'पत्ती धब्बा व झुलसा' },
          symptoms: { en: 'Reddish-brown spots coalescing and drying leaves prematurely.', mr: 'पानांवर तांबूस-तपकिरी ठिपके पडून पाने करपतात.', hi: 'पत्तियों पर लाल-भूरे धब्बे बनकर पत्तियां सूखती हैं।' },
          prevention: { en: 'Maintain airflow and balanced potash nutrition.', mr: 'संतुलित पालाश व खेळती हवा.', hi: 'संतुलित पोटाश और उचित वायु संचार।' },
          management: { en: 'Consult KVK at initial foliar spots.', mr: 'सुरुवातीस केव्हीके सल्ल्याने फवारणी करा.', hi: 'प्रारंभिक लक्षण पर KVK परामर्श लें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Rhizome Scale & Shoot Borer', mr: 'कंदावरील खवले कीड व खोडकीड', hi: 'प्रकंद शल्क कीट व तना छेदक' },
          symptoms: { en: 'Dead hearts in pseudostems or white scale crusts on stored/field rhizomes.', mr: 'पोंगा वाळणे किंवा कंदांवर पांढरट खवले.', hi: 'मध्य पत्ता सूखना या कंदों पर सफेद पपड़ी।' },
          prevention: { en: 'Seed treatment before planting and clean storage.', mr: 'लागवडीपूर्वी बेणे प्रक्रिया व स्वच्छ साठवणूक.', hi: 'रोपाई पूर्व बीजोपचार व साफ भंडारण।' },
          management: { en: 'Cut dead shoots and consult KVK.', mr: 'कीडग्रस्त कोंब कापून नष्ट करा; केव्हीके सल्ला घ्या.', hi: 'संक्रमित कल्ले काटें व KVK सलाह लें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 225, max: 270, label: '225–270 days (7.5–9 months)' },
      indicators: { en: 'Leaves turn yellow and dry completely down to ground level (Jan–March).', mr: 'पाने पूर्ण पिवळी पडून जमिनीपर्यंत वाळतात.', hi: 'पत्तियां पूरी तरह पीली पड़कर जमीन तक सूख जाती हैं।' },
      expectedYieldPerAcre: { en: '80–120 quintals/acre fresh (~18–25 quintals/acre cured dry turmeric)', mr: '८०–१२० क्विंटल/एकर ओली हळद (~१८–२५ क्विंटल वाळलेली हळद)', hi: '80–120 क्विंटल/एकड़ कच्ची (~18–25 क्विंटल सूखी हल्दी)', minQuintal: 18, maxQuintal: 25 },
      storageInstructions: { en: 'Boil/steam-cook fresh fingers within 7 days, sun-dry 10–15 days to <10% moisture, polish, and store in dry bags.', mr: '७ दिवसांत उकळून/वाफवून १०–१५ दिवस वाळवा, पॉलिश करा व कोरड्या पोत्यांत साठवा.', hi: '7 दिन में उबालकर/भाप देकर 10–15 दिन सुखाएं, पॉलिश कर सूखे बोरों में रखें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Telangana', 'Tamil Nadu', 'Andhra Pradesh', 'Karnataka', 'Odisha', 'Kerala', 'Assam'],
      preferredIrrigation: ['drip', 'sprinkler'],
      minFarmSizeRecommendedAcres: 0.5
    },
    sourceReference: 'ICAR-IISR Kozhikode / MPKV Rahuri Turmeric Research Station'
  },

  {
    slug: 'ginger',
    category: 'spices',
    botanicalFamily: 'Zingiberaceae',
    image: '/assets/crops/ginger.svg',
    names: { en: 'Ginger', mr: 'आले (अद्रक)', hi: 'अदरक' },
    aliases: ['adrak', 'aale', 'ale', 'zingiber officinale', 'mahim'],
    scientificName: 'Zingiber officinale',
    shortDescription: {
      en: 'High-value rhizome spice requiring well-drained fertile soils, heavy organic mulching, and strict disease sanitation.',
      mr: 'उत्तम निचरा व सेंद्रिय आच्छादन आवश्यक असणारे उच्च उत्पन्न देणारे मसाला पीक.',
      hi: 'अच्छी जल निकास वाली मिट्टी व जैविक मल्चिंग में उगने वाली उच्च मूल्य मसाला फसल।'
    },
    season: {
      seasons: ['Kharif'],
      bestSowingMonths: { en: 'May to June', mr: 'मे ते जून', hi: 'मई से जून' },
      temperatureC: { min: 20, max: 32, label: '20–32°C (warm & humid)' },
      climate: { en: 'Warm humid climate; partial shade (e.g., intercrop in coconut/areca or shade net) boosts summer survival.', mr: 'उबदार व दमट हवामान; उन्हात थोडी सावली फायदेशीर.', hi: 'गर्म-आर्द्र जलवायु; तेज धूप में हल्की छाया लाभदायक।' },
      regionalVariations: {
        en: 'Satara/Aurangabad (MH), Karnataka, Kerala, MP, and North-East India.',
        mr: 'सातारा व छत्रपती संभाजीनगर जिल्ह्यांत माहीम आले मोठ्या प्रमाणावर घेतले जाते.',
        hi: 'कर्नाटक, महाराष्ट्र, केरल, मप्र और पूर्वोत्तर भारत प्रमुख उत्पादक हैं।'
      }
    },
    soil: {
      suitableTypes: ['Red Soil', 'Laterite Soil', 'Sandy Loam', 'Medium Black'],
      suitableTypesLabel: { en: 'Deep, porous, well-drained Sandy Loam, Red & Laterite Soils', mr: 'अतिशय उत्तम निचऱ्याची भुसभुशीत तांबडी, जांभी किंवा पोयट्याची जमीन', hi: 'अच्छी जल निकास वाली भुरभुरी दोमट, लाल व लैटेराइट मिट्टी' },
      phMin: 5.5,
      phMax: 6.8,
      soilPreparation: {
        en: 'Raise 25–30 cm high beds (1 m wide) with deep drainage trenches between beds.',
        mr: '१ मीटर रुंद व २५–३० सें.मी. उंच गादीवाफे करून मधून खोल निचरा चारी ठेवा.',
        hi: '1 मीटर चौड़ी व 25–30 सेमी ऊंची क्यारियां और बीच में गहरी जल निकास नालियां बनाएं।'
      },
      drainage: {
        en: 'Zero tolerance for waterlogging; soft rot destroys entire beds rapidly.',
        mr: 'पाणी साचण्यास शून्य सहनशीलता; निचरा अत्यावश्यक.',
        hi: 'जलभराव बिल्कुल सहन नहीं होता; नरम सड़न तेजी से फैलती है।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Mahim / Nadia / Varada', type: 'Commercial / High Yield', durationDays: '210–240', traits: 'Low fibre, bold rhizomes' },
        { name: 'IISR Varada / Rejatha', type: 'Improved (IISR)', durationDays: '200–220', traits: 'High yield, good essential oil' }
      ],
      quantityPerAcre: { en: '600–800 kg healthy disease-free seed rhizomes/acre', mr: '६००–८०० किलो निरोगी मातृकंद बेणे/एकर', hi: '600–800 किग्रा स्वस्थ बीज प्रकंद/एकड़' },
      treatment: {
        en: 'Select rhizomes ONLY from soft-rot-free plots; dip 30 min per IISR/KVK protocol + Trichoderma/Pseudomonas, shade-dry.',
        mr: 'कंदकुज मुक्त शेतातीलच बेणे घ्या; ३० मिनिटे केव्हीके सुचवलेल्या द्रावणात प्रक्रिया करून सावलीत सुकवा.',
        hi: 'केवल रोगमुक्त खेत से बीज लें; KVK सलाह अनुसार 30 मिनट उपचार कर छाया में सुखाएं।'
      },
      spacing: { en: '25 × 25 cm on raised bed', mr: 'गादीवाफ्यावर २५ × २५ सें.मी.', hi: 'बेड पर 25 × 25 सेमी' },
      depth: { en: '4–5 cm', mr: '४–५ सें.मी.', hi: '4–5 सेमी' },
      germinationDays: { min: 14, max: 24, label: '14–24 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 36000,
        maxInrPerAcre: 68000,
        packNote: { en: 'Indicative seed rhizome cost ~₹60–90/kg (600–800 kg/acre; market-linked)', mr: 'अंदाजे बेणे खर्च ~₹६०–९०/किलो (बाजारभावावर अवलंबून)', hi: 'अनुमानित बीज प्रकंद लागत ~₹60–90/किग्रा (बाजार भाव अनुसार)' },
        retailPrices: [
          { variety: 'Mahim / Varada Seed Rhizomes', packSize: '50 kg bag', approxPriceInr: 3600, unit: '₹/50 kg bag', note: 'Indicative seasonal seed-rhizome rate' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'high',
      waterRequirementMm: '1200–1400 mm',
      waterLabel: { en: 'High (1,200–1,400 mm; frequent light drip + heavy straw mulching)', mr: 'जास्त (१,२००–१,४०० मि.मी.; हलके ठिबक + भरपूर पाचट आच्छादन)', hi: 'अधिक (1,200–1,400 मिमी; हल्का ड्रिप + भारी मल्चिंग)' },
      irrigationMethods: { en: 'Drip + Heavy Straw/Green-leaf Mulch', mr: 'ठिबक + हिरवा पाला/पाचट आच्छादन', hi: 'ड्रिप + पुआल/हरी पत्तियों की मल्चिंग' },
      fertilizerRecommendation: {
        en: 'ICAR-IISR guideline: ~40–50 kg N, 24 kg P2O5, 32–40 kg K2O per acre in splits. Adjust per Soil Health Card.',
        mr: 'ICAR-IISR शिफारस: ~४०–५० किलो नत्र, २४ किलो स्फुरद, ३२–४० किलो पालाश प्रति एकर.',
        hi: 'ICAR-IISR दिशानिर्देश: ~40–50 किग्रा N, 24 किग्रा P2O5, 32–40 किग्रा K2O/एकड़।'
      },
      organicOptions: { en: '10–12 tonnes FYM/acre + Neem cake (400 kg/acre) + Green leaf mulch (2–3 times) + Trichoderma', mr: '१०–१२ टन शेणखत/एकर + निंबोळी पेंड + २–३ वेळा हिरव्या पाल्याचे आच्छादन', hi: '10–12 टन गोबर खाद/एकड़ + नीम खली + हरी पत्ती मल्चिंग' },
      importantNutrients: { en: 'Potassium, Nitrogen, Phosphorus, Calcium, Zinc', mr: 'पालाश, नत्र, स्फुरद, कॅल्शियम, झिंक', hi: 'पोटाश, नाइट्रोजन, फास्फोरस, कैल्शियम, जिंक' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Soft Rot (Pythium) & Bacterial Wilt', mr: 'मऊ कंदकुज व जिवाणूजन्य मर', hi: 'नरम प्रकंद सड़न व जीवाणु मुरझान' },
          symptoms: { en: 'Water-soaked collar, foul odor, and yellowing leaves pulling out easily.', mr: 'बुंध्याजवळ पाणीदार कुजवा व दुर्गंध येऊन झाडे पिवळी पडतात.', hi: 'तना आधार पर बदबूदार सड़न और पत्तियां पीली होकर आसानी से निकल जाती हैं।' },
          prevention: { en: 'Disease-free seed, solarized beds, Trichoderma + Neem cake, zero waterlogging.', mr: 'रोगमुक्त बेणे, ट्रायकोडर्मा + निंबोळी पेंड व उत्कृष्ट निचरा.', hi: 'रोगमुक्त बीज, ट्राइकोडर्मा व उत्तम जल निकास।' },
          management: { en: 'Immediately uproot affected clumps with surrounding soil and consult KVK.', mr: 'रोगट बेटे मातीसह काढून नष्ट करा व केव्हीके सल्ल्याने आळवणी करा.', hi: 'प्रभावित पौधे मिट्टी सहित हटाएं व KVK से परामर्श लें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Shoot Borer (Conogethes) & White Grub', mr: 'खोडकीड व हुमणी अळी', hi: 'तना छेदक व सफेद लट' },
          symptoms: { en: 'Dead hearts with frass on shoots, or chewed rhizomes underground.', mr: 'कोंब वाळून विष्ठा दिसते किंवा जमिनीत कंद कुरतडतात.', hi: 'कल्ले सूखना या जमीन के अंदर कंद कटना।' },
          prevention: { en: 'Clean cultivation and neem cake incorporation.', mr: 'निंबोळी पेंड वापर व स्वच्छ बांध.', hi: 'नीम खली का प्रयोग व साफ खेत।' },
          management: { en: 'Cut bored shoots and follow KVK advisory.', mr: 'कीडग्रस्त कोंब कापा व केव्हीके सल्ला घ्या.', hi: 'संक्रमित कल्ले काटें व KVK सलाह लें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 200, max: 250, label: '200–250 days (7–8.5 months)' },
      indicators: { en: 'Leaves turn yellow and pseudostems dry and lodge.', mr: 'पाने पिवळी पडून खोड वाळते व खाली झुकते.', hi: 'पत्तियां पीली पड़कर तने सूख जाते हैं और झुक जाते हैं।' },
      expectedYieldPerAcre: { en: '60–100 quintals/acre (fresh ginger)', mr: '६०–१०० क्विंटल/एकर (ओले आले)', hi: '60–100 क्विंटल/एकड़ (ताजा अदरक)', minQuintal: 60, maxQuintal: 100 },
      storageInstructions: { en: 'Wash gently, air-dry in shade, and store seed ginger in ventilated pits/sand layers treated with bio-control.', mr: 'स्वच्छ धुवून सावलीत वाळवा; बेण्यासाठी वाळूच्या थरात व हवादार खड्ड्यात साठवा.', hi: 'धोकर छाया में सुखाएं; बीज अदरक को हवादार गड्ढों में रेत की परतों में रखें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Karnataka', 'Maharashtra', 'Kerala', 'Assam', 'Meghalaya', 'Madhya Pradesh', 'Odisha'],
      preferredIrrigation: ['drip', 'sprinkler'],
      minFarmSizeRecommendedAcres: 0.25
    },
    sourceReference: 'ICAR-IISR Kozhikode / MPKV Rahuri'
  },

  {
    slug: 'coriander',
    category: 'spices',
    botanicalFamily: 'Apiaceae',
    image: '/assets/crops/coriander.svg',
    names: { en: 'Coriander (Dhaniya)', mr: 'कोथिंबीर / धणे', hi: 'धनिया' },
    aliases: ['dhaniya', 'kothimbir', 'dhane', 'coriandrum'],
    scientificName: 'Coriandrum sativum',
    shortDescription: {
      en: 'Quick-return culinary herb (leaf harvest in 30–40 days) and Rabi seed spice crop (100–120 days).',
      mr: '३०–४० दिवसांत कोथिंबीर आणि १००–१२० दिवसांत धणे देणारे अल्प मुदतीचे नगदी पीक.',
      hi: 'हरी पत्ती (30–40 दिन) और साबुत मसाला बीज (100–120 दिन) दोनों के लिए प्रमुख फसल।'
    },
    season: {
      seasons: ['Kharif', 'Rabi', 'Zaid'],
      bestSowingMonths: { en: 'Oct–Nov (Grain/seed crop); Year-round staggered (Fresh Kothimbir)', mr: 'ऑक्टो–नोव्हें (धणे); वर्षभर टप्प्याटप्प्याने (कोथिंबीर)', hi: 'अक्तूबर–नवंबर (दाना धनिया); साल भर (हरी पत्ती)' },
      temperatureC: { min: 15, max: 28, label: '15–28°C (shade net helps in peak Summer)' },
      climate: { en: 'Cool dry weather ideal for seed; moderate temperature with partial shade in Summer for green leaf.', mr: 'धण्यासाठी थंड-कोरडे; उन्हाळी कोथिंबिरीसाठी ५०% शेडनेट उपयुक्त.', hi: 'दाने हेतु ठंडा-शुष्क मौसम; गर्मी में हरी पत्ती हेतु हल्की छाया लाभदायक।' },
      regionalVariations: {
        en: 'MP/Rajasthan/Gujarat lead seed coriander; peri-urban Maharashtra grows year-round fresh kothimbir.',
        mr: 'पुणे, नाशिक व मुंबई परिसरात कोथिंबिरीची बारमाही शेती.',
        hi: 'मप्र, राजस्थान व गुजरात में बीज धनिया; शहरों के पास हरी पत्ती वर्ष भर।'
      }
    },
    soil: {
      suitableTypes: ['Medium Black', 'Black Soil', 'Alluvial Soil', 'Sandy Loam'],
      suitableTypesLabel: { en: 'Well-drained Loamy to Medium Black Soils', mr: 'निचऱ्याची मध्यम काळी व पोयट्याची जमीन', hi: 'अच्छी जल निकास वाली दोमट व मध्यम काली मिट्टी' },
      phMin: 6.0,
      phMax: 7.5,
      soilPreparation: {
        en: 'Fine, level flat beds (2 × 1 m or 3 × 2 m) for uniform germination.',
        mr: 'सपाट वाफे तयार करून माती बारीक भुसभुशीत करा.',
        hi: 'समतल क्यारियां बनाकर मिट्टी भुरभुरी करें।'
      },
      drainage: {
        en: 'Avoid waterlogged soils to prevent stem gall and wilt.',
        mr: 'पाणी साचल्यास मर रोग लागतो; निचरा ठेवा.',
        hi: 'जलभराव से उकठा रोग होता है; जल निकास रखें।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Pant Haritima / Sadhana', type: 'Dual Purpose (Leaf + Seed)', durationDays: '110–125', traits: 'Rich aroma, tolerant to stem gall' },
        { name: 'ACr-1 (Ajmer Coriander-1)', type: 'Improved Seed/Leaf', durationDays: '115–125', traits: 'NRCSS Ajmer variety, powdery mildew tolerant' },
        { name: 'Surabhi / Local Kothimbir', type: 'Leafy', durationDays: '35–45', traits: 'Fast lush green foliage' }
      ],
      quantityPerAcre: { en: '6–8 kg/acre (seed crop); 10–12 kg/acre (dense leafy kothimbir)', mr: '६–८ किलो/एकर (धणे); १०–१२ किलो (कोथिंबीर)', hi: '6–8 किग्रा/एकड़ (दाना); 10–12 किग्रा (हरी पत्ती)' },
      treatment: {
        en: 'Rub whole fruits gently between wooden plank/palms to split into two mericarps (halves), soak 8–12 hours, and treat with Trichoderma (4 g/kg).',
        mr: 'पेरणीपूर्वी धणे हलकेच रगडून दोन भाग (डाळ) करा, ८–१२ तास पाण्यात भिजवा व ट्रायकोडर्मा चोळा.',
        hi: 'बुवाई से पहले साबुत धनिया को हल्के रगड़कर दो भाग करें, 8–12 घंटे भिगोएं व ट्राइकोडर्मा लगाएं।'
      },
      spacing: { en: '30 × 10 cm (seed); 15–20 cm rows or broadcast (leaf)', mr: '३० × १० सें.मी. (धणे); १५–२० सें.मी. (कोथिंबीर)', hi: '30 × 10 सेमी (दाना); 15–20 सेमी (पत्ती)' },
      depth: { en: '2–3 cm', mr: '२–३ सें.मी.', hi: '2–3 सेमी' },
      germinationDays: { min: 8, max: 14, label: '8–14 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 1200,
        maxInrPerAcre: 2400,
        packNote: { en: 'Indicative certified seed ~₹160–240/kg', mr: 'अंदाजे प्रमाणित बियाणे ~₹१६०–२४०/किलो', hi: 'अनुमानित प्रमाणित बीज ~₹160–240/किग्रा' },
        retailPrices: [
          { variety: 'ACr-1 / Pant Haritima (Certified)', packSize: '5 kg bag', approxPriceInr: 950, unit: '₹/5 kg bag', note: 'Indicative retail estimate' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'low',
      waterRequirementMm: '250–350 mm',
      waterLabel: { en: 'Low to Moderate (250–350 mm; light frequent sprinkler/drip for leafy crop)', mr: 'कमी ते मध्यम (२५०–३५० मि.मी.; कोथिंबिरीसाठी हलके तुषार सिंचन उत्तम)', hi: 'कम से मध्यम (250–350 मिमी; हरी पत्ती हेतु हल्की फव्वारा सिंचाई उत्तम)' },
      irrigationMethods: { en: 'Micro-sprinkler / Drip / Check basin', mr: 'सूक्ष्म तुषार / ठिबक / वाफे', hi: 'माइक्रो-स्प्रिंकलर / ड्रिप / क्यारी' },
      fertilizerRecommendation: {
        en: 'ICAR-NRCSS guideline: ~20–24 kg N, 12–16 kg P2O5, 8–12 kg K2O per acre. For leafy harvest, split N after germination.',
        mr: 'ICAR-NRCSS शिफारस: ~२०–२४ किलो नत्र, १२–१६ किलो स्फुरद, ८–१२ किलो पालाश प्रति एकर.',
        hi: 'ICAR-NRCSS दिशानिर्देश: ~20–24 किग्रा N, 12–16 किग्रा P2O5, 8–12 किग्रा K2O/एकड़।'
      },
      organicOptions: { en: '4 tonnes well-rotted FYM/vermicompost/acre + Azotobacter + PSB', mr: '४ टन कुजलेले शेणखत/गांडूळखत/एकर', hi: '4 टन गोबर खाद/केंचुआ खाद/एकड़' },
      importantNutrients: { en: 'Nitrogen (for lush foliage), Phosphorus, Potassium, Sulphur', mr: 'नत्र, स्फुरद, पालाश, गंधक', hi: 'नाइट्रोजन, फास्फोरस, पोटाश, सल्फर' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Powdery Mildew & Stem Gall', mr: 'भुरी रोग व खोडावरील गाठी', hi: 'चूर्णिल आसिता व तना पित्तिका' },
          symptoms: { en: 'White powdery coating on leaves/umbels or tumor-like galls on stems.', mr: 'पानांवर पांढरी भुकटी किंवा खोडावर गाठी.', hi: 'पत्तियों पर सफेद पाउडर या तनों पर गांठें।' },
          prevention: { en: 'Disease-free seed, crop rotation, avoid damp shade.', mr: 'रोगमुक्त बियाणे व पीक फेरपालट.', hi: 'स्वस्थ बीज व फसल चक्र।' },
          management: { en: 'For leafy crop avoid harsh chemicals; consult KVK for safe organic/wettable sulphur on seed crop.', mr: 'कोथिंबिरीवर रासायनिक औषधे टाळा; धणे पिकासाठी केव्हीके सल्ला घ्या.', hi: 'हरी पत्ती पर रसायन से बचें; दाने हेतु KVK सलाह लें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Aphids (Mava)', mr: 'मावा', hi: 'माहू' },
          symptoms: { en: 'Sticky honeydew and curled umbels during flowering.', mr: 'फुलोऱ्यात मावा चिकट स्त्राव सोडतो.', hi: 'फूल आने पर चिपचिपा पदार्थ व उपज में कमी।' },
          prevention: { en: 'Yellow sticky traps (6/acre).', mr: 'पिवळे चिकट सापळे.', hi: 'पीले चिपचिपे ट्रैप।' },
          management: { en: 'Spray neem soap/extract in evening; do not spray harsh insecticides during bee pollination.', mr: 'मधमाश्यांच्या संरक्षणासाठी सायंकाळी निंबोळी अर्क वापरा.', hi: 'शाम को नीम अर्क छिड़कें ताकि मधुमक्खियां सुरक्षित रहें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 35, max: 120, label: '35–45 days (green leaf); 100–120 days (dry seed)' },
      indicators: { en: 'Cut/pull tender 15–20 cm green shoots for leaf; harvest seed crop when 50% grains turn straw-yellow.', mr: 'कोथिंबिरीसाठी १५–२० सें.मी. उंचीवर उपटा/कापा; धण्यासाठी ५०% दाणे पिवळे होताच कापणी करा.', hi: 'हरी पत्ती 15–20 सेमी पर काटें; दाने के लिए 50% दाने पीले पड़ने पर कटाई करें।' },
      expectedYieldPerAcre: { en: '30–45 quintals/acre (green leaf) or 5–7 quintals/acre (dry seed)', mr: '३०–४५ क्विंटल/एकर (हिरवी कोथिंबीर) किंवा ५–७ क्विंटल (धणे)', hi: '30–45 क्विंटल/एकड़ (हरी पत्ती) या 5–7 क्विंटल (साबुत धनिया)', minQuintal: 5, maxQuintal: 45 },
      storageInstructions: { en: 'Tie leafy bunches in damp gunny cloth for cool morning market; dry seed crop in shade to retain green/golden aroma and store <9% moisture.', mr: 'कोथिंबिरीच्या जुड्या ओल्या बारदानात ठेवून पहाटे विक्रीस पाठवा; धणे सावलीत वाळवून हवाबंद ठेवा.', hi: 'हरी गड्डियां नम बोरी में रखकर सुबह मंडी भेजें; बीज धनिया छाया में सुखाकर रखें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Madhya Pradesh', 'Rajasthan', 'Gujarat', 'Maharashtra', 'Andhra Pradesh', 'Uttar Pradesh', 'Karnataka'],
      preferredIrrigation: ['sprinkler', 'drip', 'borewell'],
      minFarmSizeRecommendedAcres: 0.1
    },
    sourceReference: 'ICAR-NRCSS Ajmer / MPKV Rahuri'
  },

  {
    slug: 'banana',
    category: 'fruits',
    botanicalFamily: 'Musaceae',
    image: '/assets/crops/banana.svg',
    names: { en: 'Banana', mr: 'केळी', hi: 'केला' },
    aliases: ['keli', 'kela', 'grand naine', 'g9', 'musa'],
    scientificName: 'Musa acuminata',
    shortDescription: {
      en: 'High-yielding perennial-type fruit crop grown from tissue-culture Grand Naine (G-9) plantlets with drip fertigation.',
      mr: 'टिश्यू कल्चर ग्रँड नैन (G-9) रोपांद्वारे ठिबक व फर्टिगेशनवर घेतले जाणारे उच्च उत्पन्न देणारे फळपीक.',
      hi: 'टिशू कल्चर ग्रैंड नेन (G-9) पौध से ड्रिप व फर्टिगेशन पर उगाई जाने वाली उच्च उपज फल फसल।'
    },
    season: {
      seasons: ['Kharif', 'Year-round'],
      bestSowingMonths: { en: 'June–July (Mrig Bahar); Oct–Nov (Kande Bahar)', mr: 'जून–जुलै (मृग बहार); ऑक्टो–नोव्हें (कांदे बहार)', hi: 'जून–जुलाई (मृग बहार); अक्तूबर–नवंबर' },
      temperatureC: { min: 18, max: 35, label: '18–35°C (chilling injury <12°C)' },
      climate: { en: 'Warm, humid tropical climate; strong hot winds shred leaves—plant windbreak border.', mr: 'उबदार व दमट हवामान; वादळी वाऱ्यापासून बचावासाठी शेवरी/बांबूचे कुंपण लावा.', hi: 'गर्म-आर्द्र जलवायु; तेज हवा से बचाव हेतु मेड़ पर वायु-अवरोधक लगाएं।' },
      regionalVariations: {
        en: 'Jalgaon/Solapur/Nanded (MH), Gujarat (Bharuch/Surat), AP, TN, and Bihar.',
        mr: 'जळगाव, सोलापूर, नांदेड व कोल्हापूर जिल्ह्यांत केळीची प्रमुख लागवड.',
        hi: 'महाराष्ट्र (जलगांव-सोलापुर), गुजरात, तमिलनाडु और आंध्र प्रमुख उत्पादक हैं।'
      }
    },
    soil: {
      suitableTypes: ['Alluvial Soil', 'Medium Black', 'Black Soil', 'Clay Loam'],
      suitableTypesLabel: { en: 'Deep (>1 m), fertile, well-drained Alluvial & Medium Black Soils', mr: 'खोल (>१ मीटर), सुपीक व उत्तम निचऱ्याची गाळाची किंवा मध्यम काळी जमीन', hi: 'गहरी (>1 मीटर), उपजाऊ व अच्छी जल निकास वाली दोमट व काली मिट्टी' },
      phMin: 6.0,
      phMax: 7.5,
      soilPreparation: {
        en: 'Deep ploughing + subsoiling; dig 45 × 45 × 45 cm pits or deep furrows at 1.5 × 1.5 m or 1.8 × 1.5 m.',
        mr: 'खोल नांगरट करून ५×५ फूट किंवा ६×५ फूट अंतरावर सऱ्या किंवा ४५×४५×४५ सें.मी. खड्डे करा.',
        hi: 'गहरी जुताई कर 1.5 × 1.5 मीटर या 1.8 × 1.5 मीटर पर 45 सेमी गड्ढे/नालियां बनाएं।'
      },
      drainage: {
        en: 'Very sensitive to poor drainage & soil salinity; drain channels must prevent root suffocation.',
        mr: 'क्षारयुक्त जमीन व पाणी साचणे टाळा; निचरा अत्यावश्यक.',
        hi: 'लवणीयता व जलभराव सहन नहीं होता; उचित जल निकास रखें।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Grand Naine (G-9)', type: 'Tissue Culture Cavendish', durationDays: '330–365', traits: 'Export & domestic standard, uniform bunches' },
        { name: 'Shreemanti / Basrai', type: 'Dwarf Cavendish', durationDays: '340–380', traits: 'Wind-tolerant dwarf stature' },
        { name: 'Yelakki / Nendran', type: 'Regional Specialty', durationDays: '330–360', traits: 'Popular in Karnataka/Kerala' }
      ],
      quantityPerAcre: { en: '1,200–1,450 virus-indexed tissue culture plants/acre (at 1.8 × 1.5 m or 1.5 × 1.8 m)', mr: '१,२००–१,४५० टिश्यू कल्चर रोपे/एकर', hi: '1,200–1,450 टिशू कल्चर पौधे/एकड़' },
      treatment: {
        en: 'Procure DBT-certified virus-indexed hardened tissue culture plants; drench planting pits with Trichoderma + Neem cake.',
        mr: 'प्रमाणित प्रयोगशाळेतील विषाणूमुक्त टिश्यू कल्चर रोपे निवडा; खड्ड्यात ट्रायकोडर्मा + निंबोळी पेंड वापरा.',
        hi: 'प्रमाणित वायरस-मुक्त टिशू कल्चर पौधे लें; गड्ढों में ट्राइकोडर्मा व नीम खली मिलाएं।'
      },
      spacing: { en: '1.8 × 1.5 m (6 × 5 ft) or 1.5 × 1.5 m (5 × 5 ft)', mr: '६ × ५ फूट (१.८ × १.५ मी.) किंवा ५ × ५ फूट', hi: '1.8 × 1.5 मीटर (6 × 5 फीट)' },
      depth: { en: 'Root ball level in pit', mr: 'मुळ्यांचा गोळा जमिनीच्या पातळीवर', hi: 'जड़ बॉल भूमि स्तर पर' },
      germinationDays: { min: 7, max: 15, label: 'Hardened tissue-culture plantlets establish in 7–15 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 18000,
        maxInrPerAcre: 26000,
        packNote: { en: 'Indicative DBT-certified tissue culture G-9 plantlet ~₹14–18/plant (~1,300 plants/acre)', mr: 'अंदाजे टिश्यू कल्चर G-9 रोप ~₹१४–१८/रोप (~१,३०० रोपे/एकर)', hi: 'अनुमानित टिशू कल्चर G-9 पौधा ~₹14–18/पौधा (~1,300 पौधे/एकड़)' },
        retailPrices: [
          { variety: 'Grand Naine (G-9) Tissue Culture', packSize: 'Per hardened plantlet', approxPriceInr: 16, unit: '₹/plant', note: 'Indicative certified lab rate' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'very_high',
      waterRequirementMm: '1600–2000 mm',
      waterLabel: { en: 'Very High (1,600–2,000 mm; daily/alternate-day inline drip recommended)', mr: 'खूप जास्त (१,६००–२,००० मि.मी.; ठिबक सिंचन अत्यावश्यक)', hi: 'बहुत अधिक (1,600–2,000 मिमी; दैनिक/एकांतर ड्रिप आवश्यक)' },
      irrigationMethods: { en: 'Inline Drip + Fertigation (essential)', mr: 'इनलाईन ठिबक + विद्राव्य खते (फर्टिगेशन)', hi: 'इनलाइन ड्रिप + फर्टिगेशन' },
      fertilizerRecommendation: {
        en: 'ICAR-NRCB guideline: ~200 g N, 40–60 g P2O5, 250–300 g K2O per plant across 10 months (very high potash demand!). Adjust per Soil Health Card.',
        mr: 'ICAR-NRCB शिफारस: प्रति झाड ~२०० ग्रॅम नत्र, ४०–६० ग्रॅम स्फुरद, २५०–३०० ग्रॅम पालाश (पालाशची गरज सर्वाधिक).',
        hi: 'ICAR-NRCB दिशानिर्देश: ~200 ग्राम N, 40–60 ग्राम P2O5, 250–300 ग्राम K2O/पौधा (पोटाश की मांग अधिक)।'
      },
      organicOptions: { en: '10 kg FYM + 500 g Neem cake per pit + Azospirillum, PSB, VAM', mr: 'प्रति खड्डा १० किलो शेणखत + ५०० ग्रॅम निंबोळी पेंड + जीवाणू खते', hi: 'प्रति गड्ढा 10 किग्रा गोबर खाद + 500 ग्राम नीम खली' },
      importantNutrients: { en: 'Potassium, Nitrogen, Phosphorus, Magnesium, Boron, Zinc', mr: 'पालाश, नत्र, स्फुरद, मॅग्नेशियम, बोरॉन, झिंक', hi: 'पोटाश, नाइट्रोजन, फास्फोरस, मैग्नीशियम, बोरॉन, जिंक' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Sigatoka Leaf Spot (Karpa)', mr: 'सिगाटोका करपा', hi: 'सिगाटोका पत्ती धब्बा' },
          symptoms: { en: 'Yellow streaks turning rusty-brown necrotic patches along leaf veins.', mr: 'पानांवर पिवळसर रेषा पडून नंतर तपकिरी चट्टे होतात.', hi: 'पत्तियों की नसों के साथ पीली धारियां जो भूरे धब्बों में बदलती हैं।' },
          prevention: { en: 'Proper spacing, drainage, and pruning severely infected dried leaves.', mr: 'योग्य अंतर, निचरा व सुकलेली रोगट पाने कापून नष्ट करा.', hi: 'उचित दूरी, जल निकास व सूखी पत्तियां हटाएं।' },
          management: { en: 'Consult KVK/NRCB for preventive fungicide schedule in humid monsoon.', mr: 'पावसाळ्यात केव्हीके सल्ल्याने संरक्षक फवारणी करा.', hi: 'मानसून में KVK सलाह से सुरक्षित उपचार करें।' }
        },
        {
          name: { en: 'Fusarium Wilt (Panama) & Bunchy Top Virus', mr: 'पनामा मर व बंची टॉप विषाणू', hi: 'पनामा उकठा व गुच्छा शीर्ष विषाणु' },
          symptoms: { en: 'Yellowing of older leaves collapsing around pseudostem or choked rosette crown.', mr: 'जुनी पाने पिवळी पडून खोडाभोवती लोंबकळतात किंवा शेंडा गुच्छ होतो.', hi: 'पुरानी पत्तियां पीली पड़कर लटकती हैं या ऊपरी पत्ते गुच्छे जैसे हो जाते हैं।' },
          prevention: { en: 'Always buy certified virus-indexed tissue culture plants and rotate crops.', mr: 'प्रमाणित टिश्यू कल्चर रोपे वापरा व पीक फेरपालट करा.', hi: 'प्रमाणित टिशू कल्चर पौधे व फसल चक्र अपनाएं।' },
          management: { en: 'Rogue bunchy-top plants immediately; manage banana aphid vectors.', mr: 'बंची टॉप झाडे उपटून नष्ट करा.', hi: 'बंची टॉप पौधे तुरंत उखाड़कर नष्ट करें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Pseudostem Weevil & Rhizome Weevil', mr: 'खोड भुंगा व कंद भुंगा', hi: 'तना घुन व प्रकंद घुन' },
          symptoms: { en: 'Jelly-like sap oozing from bored pseudostem; toppling plants.', mr: 'खोडातून चिकट द्रव बाहेर येऊन झाड कमकुवत होते.', hi: 'तने से जेली जैसा स्राव निकलता है और पौधा गिर सकता है।' },
          prevention: { en: 'Clean field sanitation, remove dry leaf sheaths, set pseudostem traps.', mr: 'वाळलेले पोंगे काढा व सडलेल्या खोडाचे सापळे लावा.', hi: 'सूखे आवरण हटाएं व तना ट्रैप लगाएं।' },
          management: { en: 'Consult KVK for stem injection/biocontrol.', mr: 'केव्हीके सल्ल्याने खोड उपचार करा.', hi: 'KVK परामर्श से उपचार करें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 300, max: 365, label: '300–365 days (10–12 months)' },
      indicators: { en: 'Angles on fingers round out, floral remnants dry, and bunch fills uniformly (~75–80% maturity for transport).', mr: 'केळीच्या बोटांच्या धारा गोलाकार होतात व टोकाची फुले सुकतात (७५–८०% पक्वतेवर कापणी).', hi: 'फलों के कोने गोल हो जाते हैं और सिरे सूख जाते हैं (75–80% परिपक्वता पर कटाई)।' },
      expectedYieldPerAcre: { en: '250–380 quintals/acre (25–38 tonnes/acre)', mr: '२५०–३८० क्विंटल/एकर (२५–३८ टन/एकर)', hi: '250–380 क्विंटल/एकड़ (25–38 टन/एकड़)', minQuintal: 250, maxQuintal: 380 },
      storageInstructions: { en: 'Bag bunches on plant with perforated skirt bags to prevent sunburn/scars; transport cushioned in foam/crates without bruising.', mr: 'घडांवर हवादार पिशव्या (स्कर्टिंग) लावा; कापणीनंतर फोम व क्रेटमध्ये सुरक्षित वाहतूक करा.', hi: 'बगीचे में घारों को छिद्रित बैग से ढकें; कटाई के बाद फोम के साथ सुरक्षित परिवहन करें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Gujarat', 'Andhra Pradesh', 'Tamil Nadu', 'Karnataka', 'Madhya Pradesh', 'Uttar Pradesh', 'Bihar'],
      preferredIrrigation: ['drip'],
      minFarmSizeRecommendedAcres: 0.5
    },
    sourceReference: 'ICAR-NRC Banana Tiruchirappalli / MPKV Rahuri'
  },

  {
    slug: 'pomegranate',
    category: 'fruits',
    botanicalFamily: 'Lythraceae',
    image: '/assets/crops/pomegranate.svg',
    names: { en: 'Pomegranate', mr: 'डाळिंब', hi: 'अनार' },
    aliases: ['dalimb', 'anar', 'bhagwa', 'punica granatum'],
    scientificName: 'Punica granatum',
    shortDescription: {
      en: 'Drought-tolerant arid/semi-arid orchard crop prized for Bhagwa variety fruits and high export potential.',
      mr: 'दुष्काळी व कमी पावसाच्या भागात भगवा वाणाद्वारे उच्च उत्पन्न देणारे फळबाग पीक.',
      hi: 'कम वर्षा व अर्ध-शुष्क क्षेत्रों की प्रमुख फल फसल (भगवा किस्म अत्यंत लोकप्रिय)।'
    },
    season: {
      seasons: ['Year-round'],
      bestSowingMonths: { en: 'June–Aug or Dec–Jan planting; Bahar regulation: Mrig (June), Hast (Sept), Ambia (Jan)', mr: 'जून–ऑगस्ट किंवा डिसें–जाने लागवड; बहार नियोजन: मृग, हस्त किंवा आंबिया बहार', hi: 'जून–अगस्त या दिसंबर–जनवरी रोपाई; मृग/हस्त/अंबिया बहार' },
      temperatureC: { min: 15, max: 38, label: '15–38°C (semi-arid dry climate best)' },
      climate: { en: 'Semi-arid warm climate; dry weather during flowering & ripening reduces bacterial blight (Telya).', mr: 'निम-शुष्क कोरडे हवामान; तेल्या रोगापासून बचावासाठी हस्त/आंबिया बहार अधिक सुरक्षित.', hi: 'अर्ध-शुष्क जलवायु; फल पकते समय सूखा मौसम तेल्या रोग से बचाता है।' },
      regionalVariations: {
        en: 'Solapur, Nashik, Sangli, Ahmednagar (MH), Gujarat (Kutch), Rajasthan, and Karnataka.',
        mr: 'सोलापूर, नाशिक, सांगली व अहिल्यानगर डाळिंब उत्पादनाची प्रमुख केंद्रे.',
        hi: 'महाराष्ट्र (सोलापुर-नासिक), गुजरात, राजस्थान और कर्नाटक प्रमुख उत्पादक हैं।'
      }
    },
    soil: {
      suitableTypes: ['Red Soil', 'Medium Black', 'Sandy Loam', 'Laterite Soil'],
      suitableTypesLabel: { en: 'Well-drained Medium Loamy to Gravelly Soils (avoids heavy waterlogged black clay)', mr: 'निचऱ्याची मध्यम, मुरमाड व पोयट्याची जमीन (पाणी साचणारी भारी काळी जमीन टाळा)', hi: 'अच्छी जल निकास वाली मध्यम, कंकरीली दोमट मिट्टी' },
      phMin: 6.0,
      phMax: 7.8,
      soilPreparation: {
        en: 'Dig 60 × 60 × 60 cm pits at 4.5 × 3 m (or 4 × 3 m), fill with topsoil + FYM + Neem cake + Trichoderma.',
        mr: '४.५ × ३ मीटर अंतरावर ६०×६०×६० सें.मी. खड्डे खोदून माती + शेणखत + निंबोळी पेंड + ट्रायकोडर्मा भरा.',
        hi: '4.5 × 3 मीटर पर 60×60×60 सेमी गड्ढे खोदकर मिट्टी + गोबर खाद + नीम खली + ट्राइकोडर्मा भरें।'
      },
      drainage: {
        en: 'Strict drainage needed; waterlogging causes Wilt.',
        mr: 'पाणी साचल्यास मर रोग लागतो; उत्तम निचरा आवश्यक.',
        hi: 'जलभराव से उकठा रोग होता है; उचित जल निकास जरूरी।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Bhagwa (Shendri)', type: 'Clonal Air-layered / Tissue Culture', durationDays: '160–180 (bahar)', traits: 'Glossy saffron-red bold arils, benchmark export quality' },
        { name: 'Super Bhagwa / Solapur Lal', type: 'Improved NRCP Clonal', durationDays: '160–175', traits: 'Biofortified high Fe/Zn/Vitamin C (Solapur Lal)' },
        { name: 'Mridula / Ganesh', type: 'Soft-seeded', durationDays: '150–165', traits: 'Early maturing soft-seeded' }
      ],
      quantityPerAcre: { en: '300–330 certified air-layered/tissue-culture saplings/acre (at 4.5 × 3 m)', mr: '३००–३३० निरोगी गुटी कलम किंवा टिश्यू कल्चर रोपे/एकर (४.५ × ३ मी.)', hi: '300–330 स्वस्थ पौधे/एकड़ (4.5 × 3 मीटर दूरी)' },
      treatment: {
        en: 'Procure ONLY nematode-free and bacterial-blight-free certified saplings from NRCP/SAU-approved nurseries.',
        mr: 'फक्त NRCP/कृषी विद्यापीठ प्रमाणित रोगमुक्त व सूत्रकृमीमुक्त रोपवाटिकेतूनच रोपे घ्या.',
        hi: 'केवल NRCP/कृषि विश्वविद्यालय प्रमाणित रोग व निमेटोड-मुक्त नर्सरी से ही पौधे लें।'
      },
      spacing: { en: '4.5 × 3 m (15 × 10 ft) or 4 × 3 m', mr: '४.५ × ३ मी. (१५ × १० फूट)', hi: '4.5 × 3 मीटर (15 × 10 फीट)' },
      depth: { en: 'Root ball flush with ground level', mr: 'रोपाचा गोळा जमिनीच्या पातळीवर', hi: 'जड़ बॉल भूमि स्तर पर' },
      germinationDays: { min: 15, max: 30, label: 'Orchard planting: first commercial harvest at 18–24 months' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 12000,
        maxInrPerAcre: 22000,
        packNote: { en: 'Indicative certified Bhagwa air-layered/tissue culture sapling ~₹40–65/plant (~300–330 plants/acre)', mr: 'अंदाजे प्रमाणित भगवा रोप ~₹४०–६५/रोप (~३००–३३० रोपे/एकर)', hi: 'अनुमानित प्रमाणित भगवा पौधा ~₹40–65/पौधा (~300–330 पौधे/एकड़)' },
        retailPrices: [
          { variety: 'Bhagwa / Super Bhagwa Sapling', packSize: 'Per certified sapling', approxPriceInr: 50, unit: '₹/sapling', note: 'Indicative nursery rate' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'moderate',
      waterRequirementMm: '500–700 mm',
      waterLabel: { en: 'Moderate (500–700 mm; controlled drip moisture prevents fruit cracking)', mr: 'मध्यम (५००–७०० मि.मी.; ठिबकद्वारे नियमित पाणी दिल्यास फळे तडकणे टळते)', hi: 'मध्यम (500–700 मिमी; नियमित ड्रिप से फल फटना रुकता है)' },
      irrigationMethods: { en: 'Drip irrigation (double lateral)', mr: 'दुहेरी ठिबक सिंचन', hi: 'डबल लेटरल ड्रिप सिंचाई' },
      fertilizerRecommendation: {
        en: 'ICAR-NRCP bearing tree guideline (4+ yr): ~625 g N, 250 g P2O5, 500 g K2O per tree per bahar in splits + Boron/Calcium/Mg. Adjust per Soil Health Card.',
        mr: 'ICAR-NRCP (४+ वर्ष झाडासाठी): प्रति झाड प्रति बहार ~६२५ ग्रॅम नत्र, २५० ग्रॅम स्फुरद, ५०० ग्रॅम पालाश + बोरॉन व कॅल्शियम.',
        hi: 'ICAR-NRCP (4+ वर्ष वृक्ष): ~625 ग्राम N, 250 ग्राम P2O5, 500 ग्राम K2O प्रति वृक्ष/बहार।'
      },
      organicOptions: { en: '15–20 kg FYM + 1–2 kg Neem cake per tree + Trichoderma + VAM', mr: 'प्रति झाड १५–२० किलो शेणखत + १–२ किलो निंबोळी पेंड + ट्रायकोडर्मा', hi: '15–20 किग्रा गोबर खाद + 1–2 किग्रा नीम खली प्रति वृक्ष' },
      importantNutrients: { en: 'Potassium, Calcium, Boron (prevents fruit cracking), Nitrogen, Zinc', mr: 'पालाश, कॅल्शियम, बोरॉन (फळ तडकणे टाळण्यासाठी), नत्र', hi: 'पोटाश, कैल्शियम, बोरॉन (फल फटना रोकता है), नाइट्रोजन' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Bacterial Blight (Telya)', mr: 'तेल्या रोग (जिवाणूजन्य करपा)', hi: 'जीवाणु झुलसा (तेल्या)' },
          symptoms: { en: 'Oily water-soaked black spots on leaves, twigs, and fruits leading to fruit cracking.', mr: 'पाने, फांद्या व फळांवर तेलकट काळे डाग पडून फळे तडकतात.', hi: 'पत्तियों व फलों पर तेलिया काले धब्बे और फल फटना।' },
          prevention: { en: 'Sanitized pruning tools, strict rest period, Hast/Ambia bahar in blight zones, orchard sanitation.', mr: 'छाटणीची साधने निर्जंतुक करा, स्वच्छ बाग व तेल्याग्रस्त भागात हस्त बहार धरा.', hi: 'छंटाई के औजार कीटाणुरहित करें, साफ बगीचा व हस्त बहार चुनें।' },
          management: { en: 'Follow ICAR-NRCP Solapur bactericide + copper schedule; collect & burn fallen leaves/fruits.', mr: 'पडलेली पाने व फळे जाळून नष्ट करा; NRCP/केव्हीके वेळापत्रक पाळा.', hi: 'गिरी पत्तियां व फल नष्ट करें; NRCP/KVK समय-सारणी अपनाएं।' }
        },
        {
          name: { en: 'Pomegranate Wilt (Ceratocystis)', mr: 'डाळिंब मर रोग', hi: 'अनार उकठा रोग' },
          symptoms: { en: 'Sudden yellowing and wilting of one branch or entire tree; pinhole borer holes at collar.', mr: 'झाडाची एक फांदी किंवा संपूर्ण झाड पिवळे पडून वाळते.', hi: 'एक शाखा या पूरा पेड़ अचानक पीला पड़कर सूख जाता है।' },
          prevention: { en: 'Avoid waterlogging, manage shot-hole borer & root-knot nematodes.', mr: 'निचरा ठेवा, शॉट-होल बोरर व सूत्रकृमी नियंत्रण करा.', hi: 'जलभराव रोकें व निमेटोड प्रबंधन करें।' },
          management: { en: 'Drench root zone per NRCP protocol immediately on early branch yellowing.', mr: 'पहिल्या फांदीवर लक्षणे दिसताच NRCP/केव्हीके सल्ल्याने मुळाशी आळवणी करा.', hi: 'शुरुआती लक्षण पर तुरंत NRCP/KVK सलाह से ड्रेंचिंग करें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Fruit Borer (Anar Butterfly) & Thrips', mr: 'फळ पोखरणारी अळी व फुलकिडे', hi: 'अनार तितली (फल छेदक) व थ्रिप्स' },
          symptoms: { en: 'Bored holes in fruits with foul oozing; silvery/russet scars on rind from thrips.', mr: 'फळाला छिद्र पडून सडते; फुलकिड्यांमुळे सालीवर खरबरीत डाग पडतात.', hi: 'फल में छेद व सड़न; थ्रिप्स से छिलके पर खुरदरे धब्बे।' },
          prevention: { en: 'Paper/butter-paper fruit bagging, blue sticky traps.', mr: 'फळांवर बटर पेपर बॅगिंग व निळे चिकट सापळे.', hi: 'फलों पर बटर पेपर बैगिंग व नीले ट्रैप।' },
          management: { en: 'Remove bored fruits and follow KVK IPM.', mr: 'किडलेली फळे नष्ट करा व केव्हीके सल्ला घ्या.', hi: 'क्षतिग्रस्त फल हटाएं व KVK IPM अपनाएं।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 155, max: 185, label: '155–185 days from flowering (each bahar)' },
      indicators: { en: 'Deep red rind color, metallic ringing sound when tapped, flattened calyx crown.', mr: 'गडद भगवा रंग, वाजवल्यास धातूसारखा आवाज व फळाची बाजू चपटी होते.', hi: 'गहरा भगवा रंग, ठोकने पर धातु जैसी आवाज और सिरा चपटा होना।' },
      expectedYieldPerAcre: { en: '40–65 quintals/acre (4–6.5 tonnes/acre in bearing orchard)', mr: '४०–६५ क्विंटल/एकर (४–६.५ टन/एकर पूर्ण वाढलेल्या बागेत)', hi: '40–65 क्विंटल/एकड़ (4–6.5 टन/एकड़ पूर्ण बाग में)', minQuintal: 40, maxQuintal: 65 },
      storageInstructions: { en: 'Clip fruits with secateurs (never twist), shade-grade, and pack in corrugated boxes with liners.', mr: 'कात्रीने देठ कापून सावलीत प्रतवारी करा व कोरुगेटेड बॉक्समध्ये पॅक करा.', hi: 'कैंची से डंठल काटकर छाया में ग्रेडिंग कर कार्टन में पैक करें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Gujarat', 'Karnataka', 'Rajasthan', 'Andhra Pradesh', 'Madhya Pradesh'],
      preferredIrrigation: ['drip'],
      minFarmSizeRecommendedAcres: 0.5
    },
    sourceReference: 'ICAR-NRC on Pomegranate Solapur / MPKV Rahuri'
  },

  {
    slug: 'mango',
    category: 'fruits',
    botanicalFamily: 'Anacardiaceae',
    image: '/assets/crops/mango.svg',
    names: { en: 'Mango', mr: 'आंबा', hi: 'आम' },
    aliases: ['amba', 'aam', 'alphonso', 'hapus', 'kesar', 'dasheri', 'mangifera'],
    scientificName: 'Mangifera indica',
    shortDescription: {
      en: 'King of Indian fruits — long-term orchard tree grafted onto vigorous rootstocks (Alphonso, Kesar, Dasheri).',
      mr: 'दीर्घकालीन फळबाग पीक; हापूस, केशर, दशहरी यांसारख्या कलमी वाणांची लागवड.',
      hi: 'भारत का प्रमुख दीर्घकालीन फल वृक्ष; अल्फांसो, केसर, दशहरी आदि कलमी किस्में प्रसिद्ध।'
    },
    season: {
      seasons: ['Year-round'],
      bestSowingMonths: { en: 'June–August (monsoon planting of grafted saplings)', mr: 'जून–ऑगस्ट (पावसाळ्यात कलमांची लागवड)', hi: 'जून–अगस्त (मानसून में कलमी पौधों की रोपाई)' },
      temperatureC: { min: 20, max: 38, label: '22–35°C (cool dry Dec–Jan induces flowering)' },
      climate: { en: 'Tropical/subtropical climate with distinct dry cool winter before flowering and dry weather at fruit maturity.', mr: 'फुलोऱ्यापूर्वी थंड-कोरडा हिवाळा व फळ पक्वतेत कोरडे हवामान उत्तम.', hi: 'फूल आने से पहले ठंडा-शुष्क मौसम और पकते समय सूखी गर्मी उपयुक्त।' },
      regionalVariations: {
        en: 'Konkan (Alphonso/Ratnagiri/Devgad), Marathwada/Gujarat (Kesar), UP (Dasheri/Langra), AP (Banganapalli).',
        mr: 'कोकणात हापूस तर मराठवाडा व पश्चिम महाराष्ट्रात केशर आंबा प्रमुख.',
        hi: 'कोंकण में हापुस, गुजरात/मराठवाड़ा में केसर, यूपी में दशहरी व आंध्र में बैंगनपल्ली।'
      }
    },
    soil: {
      suitableTypes: ['Laterite Soil', 'Red Soil', 'Alluvial Soil', 'Medium Black'],
      suitableTypesLabel: { en: 'Deep (>1.5 m), well-drained Laterite, Red & Alluvial Soils (avoid deep calcareous/waterlogged black clay)', mr: 'खोल (>१.५ मी.), निचऱ्याची जांभी, तांबडी व गाळाची जमीन (चुनखडी व पाणी साचणारी भारी काळी टाळा)', hi: 'गहरी (>1.5 मीटर), अच्छी जल निकास वाली लैटेराइट, लाल व जलोढ़ मिट्टी' },
      phMin: 5.5,
      phMax: 7.5,
      soilPreparation: {
        en: 'Dig 1 × 1 × 1 m pits in April–May, solarize 15–20 days, refill with topsoil + 25–30 kg FYM + Neem cake.',
        mr: 'एप्रिल–मे मध्ये १×१×१ मीटर खड्डे खोदून उन्हात तापू द्या व माती + २५–३० किलो शेणखत + निंबोळी पेंडीने भरा.',
        hi: 'अप्रैल–मई में 1×1×1 मीटर गड्ढे खोदकर धूप दिखाएं व मिट्टी + गोबर खाद + नीम खली से भरें।'
      },
      drainage: {
        en: 'Deep water table (>2 m) and good drainage essential for orchard longevity.',
        mr: 'भूजल पातळी २ मीटरपेक्षा खाली व उत्तम निचरा हवा.',
        hi: 'जल स्तर 2 मीटर से नीचे और अच्छा जल निकास आवश्यक।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Alphonso (Hapus)', type: 'Stone-Grafted (Konkan)', durationDays: 'Bearing year 4+', traits: 'GI-tagged Konkan export king' },
        { name: 'Kesar', type: 'Grafted (Marathwada/Gujarat)', durationDays: 'Bearing year 3–4+', traits: 'Regular bearer, aromatic saffron pulp' },
        { name: 'Dasheri / Amrapali / Mallika', type: 'High-Density / North-South', durationDays: 'Bearing year 3+', traits: 'Amrapali suited to 2.5 × 2.5 m HDP' }
      ],
      quantityPerAcre: { en: '40 saplings/acre (10 × 10 m traditional) or 160 saplings/acre (5 × 5 m Kesar/HDP)', mr: '४० कलमे/एकर (१०×१० मी.) किंवा १६० कलमे/एकर (५×५ मी. केशर सघन लागवड)', hi: '40 कलमी पौधे/एकड़ (10×10 मी.) या 160 पौधे/एकड़ (5×5 मी. सघन)' },
      treatment: {
        en: 'Use certified stone-grafted or veneer-grafted saplings; ensure graft union stays 15–20 cm above ground level.',
        mr: 'प्रमाणित कोय/भेट कलम वापरा; कलमाचा जोड जमिनीपासून १५–२० सें.मी. वर ठेवा.',
        hi: 'प्रमाणित कलमी पौधे चुनें; कलम जोड़ जमीन से 15–20 सेमी ऊपर रखें।'
      },
      spacing: { en: '10 × 10 m (conventional) or 5 × 5 m (Kesar medium-density)', mr: '१० × १० मी. किंवा ५ × ५ मी. (केशर सघन)', hi: '10 × 10 मीटर या 5 × 5 मीटर (सघन)' },
      depth: { en: 'Pit collar level (keep graft union above soil)', mr: 'खड्ड्यात कलमाचा जोड वर राहील असा लावा', hi: 'कलम जोड़ मिट्टी से ऊपर रखें' },
      germinationDays: { min: 20, max: 40, label: 'Orchard crop: commercial bearing from Year 4–5' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 6000,
        maxInrPerAcre: 24000,
        packNote: { en: 'Indicative certified grafted sapling ~₹120–180/graft (depends on spacing 40 vs 160 plants/acre)', mr: 'अंदाजे प्रमाणित कलम ~₹१२०–१८०/कलम (४० ते १६० कलमे/एकर)', hi: 'अनुमानित प्रमाणित कलमी पौधा ~₹120–180/पौधा (40–160 पौधे/एकड़)' },
        retailPrices: [
          { variety: 'Kesar / Alphonso Certified Graft', packSize: 'Per grafted sapling', approxPriceInr: 150, unit: '₹/sapling', note: 'Indicative SAU/government nursery rate' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'low',
      waterRequirementMm: '600–900 mm',
      waterLabel: { en: 'Low-Moderate once established (young plants need irrigation 1–3 yrs; stop water Oct–Nov to induce flowering)', mr: 'वाढलेल्या झाडांस कमी (फुलोऱ्यापूर्वी ऑक्टो–नोव्हेंमध्ये पाणी बंद ठेवतात; फळ सेट झाल्यावर वाटाणा ते अंडे आकारात सिंचन फायदेशीर)', hi: 'स्थापित वृक्षों में कम (फूल से पहले अक्तूबर–नवंबर सिंचाई बंद; फल लगने पर हल्की सिंचाई)' },
      irrigationMethods: { en: 'Drip (ring basin) / Basin irrigation for young orchards', mr: 'ठिबक (रिंग पद्धत) / आळे पद्धत', hi: 'ड्रिप (रिंग प्रणाली) / थाला सिंचाई' },
      fertilizerRecommendation: {
        en: 'ICAR-CISH / BSKKV bearing tree (10+ yr): ~1 kg N, 0.5 kg P2O5, 1 kg K2O per tree in June + foliar micronutrients at marble stage. Adjust per Soil Health Card.',
        mr: 'ICAR/BSKKV (१०+ वर्ष झाडासाठी): जूनमध्ये प्रति झाड ~१ किलो नत्र, ०.५ किलो स्फुरद, १ किलो पालाश.',
        hi: 'ICAR-CISH (10+ वर्ष वृक्ष): जून में ~1 किग्रा N, 0.5 किग्रा P2O5, 1 किग्रा K2O प्रति वृक्ष।'
      },
      organicOptions: { en: '50 kg FYM/compost per bearing tree + Green manuring in monsoon inter-rows', mr: 'पूर्ण वाढलेल्या झाडास ५० किलो शेणखत + पावसाळ्यात हिरवळीचे खत', hi: 'प्रति वयस्क वृक्ष 50 किग्रा गोबर खाद + मानसून में हरी खाद' },
      importantNutrients: { en: 'Nitrogen, Phosphorus, Potassium, Boron, Zinc, Calcium', mr: 'नत्र, स्फुरद, पालाश, बोरॉन, झिंक, कॅल्शियम', hi: 'नाइट्रोजन, फास्फोरस, पोटाश, बोरॉन, जिंक, कैल्शियम' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Powdery Mildew & Anthracnose', mr: 'भुरी रोग व करपा (अँथ्रॅकनोज)', hi: 'चूर्णिल आसिता व एंथ्रेक्नोज' },
          symptoms: { en: 'White powdery coating on panicles causing flower drop; black spots on fruits during storage.', mr: 'मोहोरावर पांढरी भुकटी पडून मोहोर गळतो; फळांवर काळे डाग.', hi: 'बौर पर सफेद पाउडर से फूल झड़ना व फलों पर काले धब्बे।' },
          prevention: { en: 'Canopy pruning for sunlight & airflow after harvest.', mr: 'काढणीनंतर झाडाची हलकी छाटणी करून हवा खेळती ठेवा.', hi: 'कटाई के बाद छंटाई कर हवा व धूप प्रवेश सुनिश्चित करें।' },
          management: { en: 'Follow university/KVK panicle-emergence protection schedule (wettable sulphur etc.) while protecting pollinators.', mr: 'विद्यापीठ/केव्हीके वेळापत्रकानुसार मोहोर संरक्षण फवारणी करा.', hi: 'KVK समय-सारणी अनुसार बौर सुरक्षा प्रबंधन करें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Mango Hopper (Tudtude) & Fruit Fly', mr: 'तुडतुडे व फळमाशी', hi: 'आम का फुदका व फल मक्खी' },
          symptoms: { en: 'Honeydew and sooty mold on panicles/leaves; maggots inside ripe fruit.', mr: 'मोहोरावर चिकटा व काळी बुरशी (तुडतुडे); फळात अळी (फळमाशी).', hi: 'बौर पर चिपचिपा पदार्थ व काली फफूंद; फल में कीड़ा।' },
          prevention: { en: 'Methyl eugenol fruit fly traps (4–6/acre) 6 weeks before harvest!', mr: 'काढणीपूर्वी ६ आठवडे आधी एकरी ४–६ मिथाईल युजेनॉल फळमाशी सापळे लावा!', hi: 'कटाई से 6 सप्ताह पहले 4–6 मिथाइल यूजिनॉल फल मक्खी ट्रैप लगाएं!' },
          management: { en: 'Orchard floor ploughing & KVK hopper schedule before full bloom.', mr: 'पूर्ण फुलोऱ्यापूर्वी केव्हीके सल्ल्याने तुडतुडे नियंत्रण करा.', hi: 'पूर्ण फूल से पहले KVK सलाह अनुसार फुदका नियंत्रण करें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 110, max: 130, label: '110–130 days after fruit set (perennial tree)' },
      indicators: { en: 'Shoulders outgrow stem base ("tapka" / 14–16% TSS / specific gravity >1.01 in water).', mr: 'फळांचे खांदे देठापेक्षा वर येतात व पाण्यात टाकल्यास फळ बुडते (८५% पक्वता).', hi: 'फल के कंधे डंठल से ऊपर उठते हैं और पानी में डालने पर फल डूब जाता है।' },
      expectedYieldPerAcre: { en: '30–60 quintals/acre (3–6 tonnes/acre in mature bearing orchard)', mr: '३०–६० क्विंटल/एकर (पूर्ण वाढलेल्या बागेत ३–६ टन/एकर)', hi: '30–60 क्विंटल/एकड़ (वयस्क बाग में 3–6 टन/एकड़)', minQuintal: 30, maxQuintal: 60 },
      storageInstructions: { en: 'Harvest with 2 cm stalk (avoid sap burn), de-sap inverted, wash/hot-water dip if exporting, ripen in paddy-straw/crates.', mr: 'देठाचा चिक फळावर पडू देऊ नका; बास्केटमध्ये गवतावर पक्व करा.', hi: 'डंठल के रस (सैप) से फल को बचाएं; हवादार क्रेट या पुआल में पकाएं।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Uttar Pradesh', 'Andhra Pradesh', 'Telangana', 'Karnataka', 'Gujarat', 'Bihar', 'West Bengal', 'Tamil Nadu'],
      preferredIrrigation: ['drip', 'rainfed', 'borewell'],
      minFarmSizeRecommendedAcres: 1.0
    },
    sourceReference: 'ICAR-CISH Lucknow / Dr. BSKKV Dapoli / MPKV Rahuri'
  }
];
