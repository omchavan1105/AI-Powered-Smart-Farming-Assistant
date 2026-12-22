// Part 1 (16 Field Crops): Cereals, Millets, Pulses, Oilseeds, Cash Crops
// Sources: ICAR, IIMR, IIPR, DOR, CICR, MPKV Rahuri, TNAU Agritech Portal

export const CROPS_PART_A = [
  {
    slug: 'wheat',
    category: 'cereals',
    botanicalFamily: 'Poaceae',
    image: '/assets/crops/wheat.svg',
    names: { en: 'Wheat', mr: 'गहू', hi: 'गेहूं' },
    aliases: ['gehu', 'gahu', 'triticum', 'lokwan', 'sharbati'],
    scientificName: 'Triticum aestivum',
    shortDescription: {
      en: 'Major Rabi cereal crop grown across irrigated and timely-sown plains of India for grain and straw.',
      mr: 'रब्बी हंगामातील प्रमुख तृणधान्य पीक; सिंचन व वेळेवर पेरणीसाठी उत्तम.',
      hi: 'भारत की प्रमुख रबी अनाज फसल, जो सिंचित मैदानी क्षेत्रों में उगाई जाती है।'
    },
    season: {
      seasons: ['Rabi'],
      bestSowingMonths: { en: 'November (1st–3rd week)', mr: 'नोव्हेंबर (पहिला ते तिसरा आठवडा)', hi: 'नवंबर (पहला से तीसरा सप्ताह)' },
      temperatureC: { min: 10, max: 25, label: '10–25°C (cool vegetative, warm grain fill)' },
      climate: {
        en: 'Cool, dry winter during tillering; moderate warmth (20–25°C) at maturity.',
        mr: 'वाढीच्या काळात थंड व कोरडे हवामान; दाणे भरताना सौम्य उबदार वातावरण.',
        hi: 'कल्ले निकलते समय ठंडा व शुष्क मौसम तथा दाने पकते समय हल्की गर्मी उपयुक्त।'
      },
      regionalVariations: {
        en: 'Punjab/Haryana/UP sow by mid-Nov; Maharashtra/MP sow irrigated wheat in Nov and durum under restricted irrigation.',
        mr: 'महाराष्ट्रात बागायती गहू नोव्हेंबर पहिल्या पंधरवड्यात पेरतात; उत्तर भारतात १५ नोव्हेंबरपर्यंत.',
        hi: 'पंजाब, हरियाणा व यूपी में मध्य नवंबर तक; मध्य प्रदेश व महाराष्ट्र में नवंबर में बुवाई।'
      }
    },
    soil: {
      suitableTypes: ['Alluvial Soil', 'Black Soil', 'Medium Black', 'Clay Loam'],
      suitableTypesLabel: { en: 'Well-drained Clay Loam, Alluvial & Medium Black', mr: 'मध्यम ते भारी काळी व गाळाची कसदार जमीन', hi: 'दोमट, जलोढ़ व मध्यम काली मिट्टी' },
      phMin: 6.0,
      phMax: 7.5,
      soilPreparation: {
        en: 'Prepare fine, firm seedbed with good moisture conservation; avoid heavy clods.',
        mr: 'भुसभुशीत पण घट्ट वाफसा असलेली जमीन तयार करा; मोठे ढेकूळ फोडा.',
        hi: 'अच्छी नमी के साथ भुरभुरी व समतल क्यारियां तैयार करें।'
      },
      drainage: {
        en: 'Requires good surface drainage; waterlogging turns seedlings yellow.',
        mr: 'पाण्याचा उत्तम निचरा आवश्यक; पाणी साचल्यास पीक पिवळे पडते.',
        hi: 'उचित जल निकास आवश्यक; जलभराव से पौधे पीले पड़ते हैं।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'HD 2967', type: 'Irrigated Timely', durationDays: '135–145', traits: 'Rust resistant, high yield (North India)' },
        { name: 'MACS 6222', type: 'Irrigated Timely', durationDays: '115–125', traits: 'MPKV/ARI Pune variety for Maharashtra' },
        { name: 'Lok-1 (Lokwan)', type: 'Timely/Late', durationDays: '110–120', traits: 'Bold amber grain, widely preferred' },
        { name: 'NIDW 295 (Godavari)', type: 'Durum (Irrigated)', durationDays: '115–125', traits: 'Suitable for Peninsular India' }
      ],
      quantityPerAcre: { en: '40–45 kg/acre (timely); 50 kg/acre (late)', mr: '४०–४५ किलो/एकर (वेळेवर); ५० किलो (उशिरा)', hi: '40–45 किग्रा/एकड़ (समय पर); 50 किग्रा (पछेती)' },
      treatment: {
        en: 'Treat seed with Thiram/Carboxin or Trichoderma viride (4 g/kg) as per KVK/label before sowing to prevent loose smut and seed rot.',
        mr: 'काणी व मर रोगाच्या प्रतिबंधासाठी केव्हीके सल्ल्याने ट्रायकोडर्मा (४ ग्रॅम/किलो) किंवा शिफारस केलेले बुरशीनाशक लावा.',
        hi: 'कंडुआ और जड़ सड़न से बचाव हेतु KVK सलाह से ट्राइकोडर्मा या अनुशंसित बीजोपचार करें।'
      },
      spacing: { en: '20–22.5 cm row-to-row', mr: '२०–२२.५ सें.मी. ओळीतील अंतर', hi: '20–22.5 सेमी कतार से कतार' },
      depth: { en: '4–5 cm', mr: '४–५ सें.मी.', hi: '4–5 सेमी' },
      germinationDays: { min: 5, max: 8, label: '5–8 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 1600,
        maxInrPerAcre: 2400,
        packNote: { en: 'Indicative certified seed cost ~₹40–55/kg (40 kg bag ~₹1,600–2,200)', mr: 'अंदाजे प्रमाणित बियाणे दर ~₹४०–५५/किलो', hi: 'अनुमानित प्रमाणित बीज लागत ~₹40–55/किग्रा' },
        retailPrices: [
          { variety: 'HD 2967 / MACS 6222 (Certified)', packSize: '40 kg bag', approxPriceInr: 1850, unit: '₹/40 kg bag', note: 'Indicative NSC/state seed estimate' },
          { variety: 'Lokwan (Lok-1) Certified', packSize: '40 kg bag', approxPriceInr: 1950, unit: '₹/40 kg bag', note: 'Indicative retail estimate' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'moderate',
      waterRequirementMm: '400–500 mm',
      waterLabel: { en: 'Moderate (400–500 mm across 5–6 irrigations)', mr: 'मध्यम (४००–५०० मि.मी., ५–६ पाळ्या)', hi: 'मध्यम (400–500 मिमी, 5–6 सिंचाई)' },
      irrigationMethods: { en: 'Border strip / Check basin / Sprinkler', mr: 'सारा पद्धत / तुषार सिंचन', hi: 'क्यारी / स्प्रिंकलर सिंचाई' },
      fertilizerRecommendation: {
        en: 'ICAR general guideline: ~48 kg N, 24 kg P2O5, 16 kg K2O per acre (50% N + full P & K basal; 50% N at CRI stage 21 DAS). Adjust per Soil Health Card.',
        mr: 'ICAR सर्वसाधारण शिफारस: प्रति एकर ~४८ किलो नत्र, २४ किलो स्फुरद, १६ किलो पालाश (पेरणीवेळी अर्धे नत्र + पूर्ण स्फुरद/पालाश; उरलेले नत्र २१ दिवसांनी). माती परीक्षणानुसार बदल करा.',
        hi: 'ICAR सामान्य दिशानिर्देश: ~48 किग्रा N, 24 किग्रा P2O5, 16 किग्रा K2O/एकड़ (आधा N + पूरा P, K बुवाई पर; शेष N 21 दिन पर)। मृदा स्वास्थ्य कार्ड अनुसार समायोजित करें।'
      },
      organicOptions: { en: '4–5 tonnes FYM/acre + Azotobacter & PSB seed treatment', mr: '४–५ टन शेणखत/एकर + अझोटोबॅक्टर व पीएसबी', hi: '4–5 टन गोबर खाद/एकड़ + एजोटोबैक्टर व PSB' },
      importantNutrients: { en: 'Nitrogen, Phosphorus, Potassium, Zinc (where deficient)', mr: 'नत्र, स्फुरद, पालाश व झिंक', hi: 'नाइट्रोजन, फास्फोरस, पोटाश व जिंक' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Wheat Rust (Yellow/Brown/Black)', mr: 'तांबेरा रोग (पिवळा/तपकिरी)', hi: 'गेहूं का रतुआ (पीला/भूरा)' },
          symptoms: { en: 'Powdery yellow, orange, or brown pustules in stripes or scattered on leaves.', mr: 'पानांवर पिवळ्या किंवा तपकिरी रंगाच्या पुळ्या व पावडर.', hi: 'पत्तियों पर पीले या भूरे रंग के पाउडर जैसे धब्बे।' },
          prevention: { en: 'Grow rust-resistant varieties like HD 2967, MACS 6222.', mr: 'तांबेरा प्रतिकारक वाण (MACS 6222, HD 2967) वापरा.', hi: 'रतुआ रोधी किस्में (HD 2967) चुनें।' },
          management: { en: 'Consult KVK immediately if pustules appear before booting; avoid excess nitrogen.', mr: 'सुरुवातीलाच केव्हीके सल्ल्याने शिफारस केलेली फवारणी करा.', hi: 'प्रारंभिक लक्षण दिखने पर KVK की सलाह लें।' }
        },
        {
          name: { en: 'Loose Smut', mr: 'काणी रोग', hi: 'अनावृत कंडुआ' },
          symptoms: { en: 'Entire wheat ear turns into black powdery spore mass instead of grains.', mr: 'लोंबीमध्ये दाण्यांऐवजी काळी भुकटी तयार होते.', hi: 'बालियों में दानों की जगह काला चूर्ण बन जाता है।' },
          prevention: { en: 'Use certified disease-free seed and pre-sowing seed treatment.', mr: 'प्रमाणित बियाणे व बीजप्रक्रिया वापरा.', hi: 'प्रमाणित बीज और बीजोपचार अपनाएं।' },
          management: { en: 'Carefully uproot infected plants in paper bags and destroy away from field.', mr: 'रोगग्रस्त झाडे पिशवीत झाकून उपटून नष्ट करा.', hi: 'संक्रमित पौधों को थैली से ढककर उखाड़ें व नष्ट करें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Aphids (Mava)', mr: 'मावा (एफिड्स)', hi: 'माहू (चेपा)' },
          symptoms: { en: 'Colonies suck sap from earheads and flag leaves, secreting sticky honeydew.', mr: 'लोंबी व पानांतील रस शोषून चिकट स्त्राव सोडतात.', hi: 'बालियों व पत्तियों से रस चूसकर चिपचिपा पदार्थ छोड़ते हैं।' },
          prevention: { en: 'Timely sowing and conservation of ladybird beetles.', mr: 'वेळेवर पेरणी करा व मित्र कीटक (ढालकिडा) जपा.', hi: 'समय पर बुवाई और मित्र कीटों का संरक्षण।' },
          management: { en: 'Monitor threshold (10 aphids/earhead); use neem extract or KVK-advised spray.', mr: 'आर्थिक नुकसान पातळी ओलांडल्यास निंबोळी अर्क किंवा केव्हीके सल्ल्याने उपाय करा.', hi: 'प्रकोप बढ़ने पर नीम अर्क या KVK अनुशंसित उपचार करें।' }
        },
        {
          name: { en: 'Termites', mr: 'वाळवी', hi: 'दीमक' },
          symptoms: { en: 'Plants dry up in patches; roots eaten underground.', mr: 'झाडे पट्ट्यांमध्ये वाळतात व मुळे कुरतडलेली दिसतात.', hi: 'पौधे सूख जाते हैं और जड़ें कटी दिखती हैं।' },
          prevention: { en: 'Use only fully decomposed FYM; avoid raw crop residues.', mr: 'फक्त चांगले कुजलेले शेणखत वापरा.', hi: 'केवल अच्छी तरह सड़ी गोबर खाद ही प्रयोग करें।' },
          management: { en: 'Light irrigation helps suppress termite activity; follow KVK soil guidance.', mr: 'हलके पाणी दिल्याने वाळवी कमी होते; आवश्यकतेनुसार केव्हीके सल्ला घ्या.', hi: 'हल्की सिंचाई और KVK सलाह अनुसार प्रबंधन करें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 110, max: 145, label: '110–145 days' },
      indicators: { en: 'Straw turns golden yellow and grains harden (~14–16% moisture).', mr: 'काड सोनेरी पिवळे होऊन दाणे टणक होतात.', hi: 'फसल सुनहरी पीली होकर दाने सख्त हो जाते हैं।' },
      expectedYieldPerAcre: { en: '16–22 quintals/acre (irrigated)', mr: '१६–२२ क्विंटल/एकर (बागायती)', hi: '16–22 क्विंटल/एकड़ (सिंचित)', minQuintal: 16, maxQuintal: 22 },
      storageInstructions: { en: 'Sun-dry grains to <12% moisture and store in clean, dry airtight bins/bags.', mr: 'दाणे <१२% ओलाव्यापर्यंत वाळवून स्वच्छ कोरड्या पोत्यात/कोठीत साठवा.', hi: 'दानों को 12% से कम नमी तक सुखाकर साफ व सूखे भंडार में रखें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Punjab', 'Haryana', 'Uttar Pradesh', 'Madhya Pradesh', 'Rajasthan', 'Gujarat', 'Bihar'],
      preferredIrrigation: ['canal', 'borewell', 'sprinkler'],
      minFarmSizeRecommendedAcres: 0.5
    },
    sourceReference: 'ICAR-IIWBR Karnal / MPKV Rahuri Package of Practices'
  },

  {
    slug: 'rice',
    category: 'cereals',
    botanicalFamily: 'Poaceae',
    image: '/assets/crops/rice.svg',
    names: { en: 'Rice (Paddy)', mr: 'भात (तांदूळ)', hi: 'धान (चावल)' },
    aliases: ['paddy', 'dhan', 'chawal', 'bhat', 'indrayani', 'basmati', 'kolam', 'oryza'],
    scientificName: 'Oryza sativa',
    shortDescription: {
      en: 'Staple Kharif food grain crop suited to high-rainfall regions, coastal belts, and canal-irrigated plains.',
      mr: 'जास्त पावसाच्या व कालवा सिंचन भागातील प्रमुख खरीप अन्नधान्य पीक.',
      hi: 'अधिक वर्षा और सिंचित क्षेत्रों की प्रमुख खरीफ खाद्यान्न फसल।'
    },
    season: {
      seasons: ['Kharif', 'Rabi'],
      bestSowingMonths: { en: 'June–July (Kharif nursery); Dec–Jan (Summer/Rabi paddy)', mr: 'जून–जुलै (खरीप रोपवाटिका); डिसें–जाने (उन्हाळी भात)', hi: 'जून–जुलाई (खरीफ नर्सरी); दिसंबर–जनवरी (रबी/गर्मी धान)' },
      temperatureC: { min: 21, max: 35, label: '21–35°C (warm & humid)' },
      climate: { en: 'Hot and humid climate with assured water or 1,000+ mm monsoon rainfall.', mr: 'उष्ण व दमट हवामान आणि भरपूर पाऊस किंवा खात्रीशीर पाणी.', hi: 'गर्म एवं आर्द्र जलवायु व भरपूर जल उपलब्धता।' },
      regionalVariations: {
        en: 'Konkan/Western Ghats grow Indrayani & Sahyadri; Punjab/Haryana grow Basmati & PR varieties; Coastal South grows Rabi paddy.',
        mr: 'कोकण व मावळात इंद्रायणी, सह्याद्री वाण; पूर्व विदर्भात साकोली व सिंदखेड वाण.',
        hi: 'कोंकण में इंद्रायणी; पंजाब/हरियाणा में बासमती व PR किस्में; पूर्वी व दक्षिणी भारत में रबी धान।'
      }
    },
    soil: {
      suitableTypes: ['Clay Soil', 'Clay Loam', 'Alluvial Soil', 'Laterite Soil'],
      suitableTypesLabel: { en: 'Clayey, Clay Loam & Alluvial soils with good water retention', mr: 'पाणी धरून ठेवणारी चिकणमाती व गाळाची जमीन', hi: 'चिकनी, मटियार दोमट व जलोढ़ मिट्टी' },
      phMin: 5.5,
      phMax: 7.0,
      soilPreparation: {
        en: 'Puddle main field 2–3 times before transplanting to reduce percolation losses and suppress weeds.',
        mr: 'लागवडीपूर्वी चिखलणी (पडलिंग) करा जेणेकरून पाणी झिरपणे व तण कमी होईल.',
        hi: 'रोपाई से पहले 2–3 बार कद्दू (पडलिंग) करें ताकि पानी का रिसाव व खरपतवार कम हों।'
      },
      drainage: {
        en: 'Maintain 2–5 cm standing water during vegetative phase; drain before harvest.',
        mr: 'वाढीच्या काळात २–५ सें.मी. पाणी ठेवा; कापणीपूर्वी १०–१५ दिवस पाणी काढा.', hi: 'बढ़वार में 2–5 सेमी पानी रखें; कटाई से 10–15 दिन पहले खेत सुखाएं।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Indrayani', type: 'Scented Medium', durationDays: '130–135', traits: 'Popular aromatic Maharashtra variety' },
        { name: 'Sahyadri-4', type: 'Hybrid', durationDays: '115–120', traits: 'High-yielding hybrid for Konkan/Maval' },
        { name: 'Swarna (MTU 7029)', type: 'Long Duration', durationDays: '145–150', traits: 'Widely grown across Eastern & Southern India' },
        { name: 'Pusa Basmati 1121', type: 'Basmati', durationDays: '135–140', traits: 'Extra-long slender aromatic grain' }
      ],
      quantityPerAcre: { en: '12–15 kg/acre (transplanted); 6–8 kg/acre (hybrid/SRI)', mr: '१२–१५ किलो/एकर (रोप लागवड); ६–८ किलो (संकरित/चारसूत्री)', hi: '12–15 किग्रा/एकड़ (रोपाई); 6–8 किग्रा (संकर/SRI)' },
      treatment: {
        en: 'Soak seeds in 3% brine solution to remove chaffy floating grains, wash, then treat with Carbendazim/Trichoderma as advised by KVK.',
        mr: '३% मिठाच्या द्रावणात तरंगणारे हलके दाणे वेगळे करा, धुवा व केव्हीके सल्ल्याने बीजप्रक्रिया करा.',
        hi: '3% नमक के घोल से हल्के बीज अलग करें, धोएं और KVK सलाह अनुसार बीजोपचार करें।'
      },
      spacing: { en: '20 × 15 cm (conventional) or 25 × 25 cm (SRI)', mr: '२० × १५ सें.मी. किंवा २५ × २५ सें.मी. (चारसूत्री/SRI)', hi: '20 × 15 सेमी या 25 × 25 सेमी (SRI विधि)' },
      depth: { en: '2–3 cm transplanting depth', mr: '२–३ सें.मी. खोलीवर रोप लावा', hi: '2–3 सेमी गहराई पर रोपाई' },
      germinationDays: { min: 4, max: 7, label: '4–7 days (nursery); transplant at 21–25 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 900,
        maxInrPerAcre: 2400,
        packNote: { en: 'Indicative certified inbred ~₹60–80/kg; hybrids ~₹250–350/kg', mr: 'अंदाजे सुधारित वाण ~₹६०–८०/किलो; संकरित ~₹२५०–३५०/किलो', hi: 'अनुमानित उन्नत बीज ~₹60–80/किग्रा; संकर ~₹250–350/किग्रा' },
        retailPrices: [
          { variety: 'Indrayani / Swarna (Certified)', packSize: '10 kg bag', approxPriceInr: 700, unit: '₹/10 kg bag', note: 'Indicative state seed corporation rate' },
          { variety: 'Sahyadri / Hybrid Paddy', packSize: '3 kg pack', approxPriceInr: 950, unit: '₹/3 kg pack', note: 'Indicative hybrid retail range' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'very_high',
      waterRequirementMm: '1100–1400 mm',
      waterLabel: { en: 'Very High (1,100–1,400 mm; continuous moist/shallow submergence)', mr: 'खूप जास्त (१,१००–१,४०० मि.मी.)', hi: 'बहुत अधिक (1,100–1,400 मिमी)' },
      irrigationMethods: { en: 'Rainfed bunded / Flooded / Alternate Wetting & Drying (AWD)', mr: 'बांधबंदिस्ती / खाचरातील पाणी नियंत्रण', hi: 'मेड़बंदी जल संचयन / नहर सिंचाई / AWD' },
      fertilizerRecommendation: {
        en: 'ICAR general range: ~40–48 kg N, 20 kg P2O5, 20 kg K2O per acre in 3 N splits (basal, active tillering, panicle initiation). Adjust per Soil Health Card.',
        mr: 'ICAR सर्वसाधारण शिफारस: ~४०–४८ किलो नत्र, २० किलो स्फुरद, २० किलो पालाश प्रति एकर (नत्र ३ हप्त्यांत). माती परीक्षणानुसार वापरा.',
        hi: 'ICAR सामान्य दिशानिर्देश: ~40–48 किग्रा N, 20 किग्रा P2O5, 20 किग्रा K2O/एकड़ (N तीन किस्तों में)। मृदा जांच अनुसार सुधार करें।'
      },
      organicOptions: { en: 'Green manuring (Dhaincha/Sunhemp), Glyricidia incorporation, Azospirillum & Blue Green Algae', mr: 'धैंचा/ताग हिरवळीचे खत, गिरिपुष्प पाला व अझोस्पिरिलम', hi: 'ढैंचा/सनई की हरी खाद व नील हरित शैवाल (BGA)' },
      importantNutrients: { en: 'Nitrogen, Phosphorus, Potassium, Zinc Sulphate (for Khaira)', mr: 'नत्र, स्फुरद, पालाश व झिंक सल्फेट', hi: 'नाइट्रोजन, फास्फोरस, पोटाश व जिंक सल्फेट' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Rice Blast (Karpa)', mr: 'करपा (ब्लास्ट)', hi: 'धान का झोंका (ब्लास्ट)' },
          symptoms: { en: 'Spindle/diamond-shaped grey-centered lesions with brown margins on leaves and neck.', mr: 'पानांवर व लोंबीच्या मानेवर होडीच्या आकाराचे करडे डाग.', hi: 'पत्तियों पर नाव के आकार के भूरे किनारे वाले धब्बे।' },
          prevention: { en: 'Avoid excess nitrogen; maintain proper spacing and use resistant varieties.', mr: 'जास्त नत्र टाळा; प्रतिकारक वाण वापरा.', hi: 'अधिक नाइट्रोजन से बचें और रोगरोधी किस्म बोएं।' },
          management: { en: 'Consult local KVK for timely fungicide protection at neck emergence.', mr: 'लोंबी बाहेर पडताना लक्षणे दिसल्यास केव्हीके सल्ल्याने उपाय करा.', hi: 'लक्षण दिखने पर KVK की सलाह से उपचार करें।' }
        },
        {
          name: { en: 'Bacterial Leaf Blight', mr: 'जिवाणूजन्य करपा', hi: 'जीवाणु झुलसा' },
          symptoms: { en: 'Water-soaked yellow stripes starting from leaf tips and margins, drying to straw color.', mr: 'पानांच्या कडा पिवळ्या होऊन करपतात.', hi: 'पत्तियों के किनारों से पीली धारियां सूखती हैं।' },
          prevention: { en: 'Drain excess water; avoid clipping seedling tips during transplanting.', mr: 'शेतात जास्त पाणी साचू देऊ नका.', hi: 'जल निकास सुधारें और संतुलित उर्वरक दें।' },
          management: { en: 'Withhold nitrogen top-dressing temporarily and seek KVK guidance.', mr: 'तात्पुरते नत्र देणे थांबवा व केव्हीके सल्ला घ्या.', hi: 'कुछ समय के लिए नाइट्रोजन रोकें व KVK से परामर्श लें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Yellow Stem Borer', mr: 'खोडकिडा', hi: 'पीला तना छेदक' },
          symptoms: { en: 'Dead hearts in vegetative stage; white empty panicles ("white ears") at heading.', mr: 'गाभा वाळणे (डेड हार्ट) व पांढरी पोचट लोंबी.', hi: 'कल्ले सूखना (डेड हार्ट) व सफेद खाली बालियां।' },
          prevention: { en: 'Clip leaf tips of nursery seedlings before transplanting; install pheromone traps (3–4/acre).', mr: 'रोपांची टोके कापून लावा; कामगंध सापळे लावा.', hi: 'रोपाई से पहले नर्सरी के पत्तों के सिरे काटें व फेरोमोन ट्रैप लगाएं।' },
          management: { en: 'Release Trichogramma egg cards or consult KVK above 5% dead heart threshold.', mr: 'ट्रायकोकार्ड वापरा किंवा केव्हीके सल्ल्याने नियंत्रण करा.', hi: 'ट्राइकोग्रामा कार्ड या KVK सलाह अनुसार नियंत्रण करें।' }
        },
        {
          name: { en: 'Brown Planthopper (BPH)', mr: 'तपकिरी तुडतुडे', hi: 'भूरा फुदका (BPH)' },
          symptoms: { en: 'Circular patches of dried plants ("hopper burn") near water level.', mr: 'बांधापासून गोलाकार पट्ट्यांत भात वाळणे (हॉपर बर्न).', hi: 'पौधे गोल चकत्तों में सूख जाते हैं (हॉपर बर्न)।' },
          prevention: { en: 'Leave alleyways (30 cm path every 2 m) for sunlight and airflow.', mr: 'प्रत्येक २ मीटरवर ३० सें.मी. मोकळी वाट सोडा.', hi: 'हर 2 मीटर पर हवा व धूप के लिए गली छोड़ें।' },
          management: { en: 'Drain field for 3–4 days and consult KVK for targeted control.', mr: '३–४ दिवस पाणी काढा व केव्हीके मार्गदर्शन घ्या.', hi: '3–4 दिन खेत से पानी निकालें और KVK सलाह लें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 115, max: 150, label: '115–150 days' },
      indicators: { en: '80–85% of panicles turn golden straw-colored and lower grains are firm.', mr: '८०–८५% लोंब्या सोनेरी पिवळ्या होतात व दाणे टणक होतात.', hi: '80–85% बालियां सुनहरी हो जाती हैं और दाने सख्त हो जाते हैं।' },
      expectedYieldPerAcre: { en: '18–26 quintals/acre (paddy)', mr: '१८–२६ क्विंटल/एकर (भात)', hi: '18–26 क्विंटल/एकड़ (धान)', minQuintal: 18, maxQuintal: 26 },
      storageInstructions: { en: 'Dry paddy to 12–13% moisture before milling or airtight storage.', mr: 'साठवणुकीपूर्वी भात १२–१३% ओलाव्यापर्यंत वाळवा.', hi: 'भंडारण से पहले धान को 12–13% नमी तक सुखाएं।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Punjab', 'Haryana', 'West Bengal', 'Uttar Pradesh', 'Odisha', 'Andhra Pradesh', 'Telangana', 'Tamil Nadu', 'Chhattisgarh', 'Assam'],
      preferredIrrigation: ['canal', 'borewell', 'rainfed'],
      minFarmSizeRecommendedAcres: 0.5
    },
    sourceReference: 'ICAR-IIRR Hyderabad / Dr. BSKKV Dapoli / MPKV Rahuri'
  },

  {
    slug: 'maize',
    category: 'cereals',
    botanicalFamily: 'Poaceae',
    image: '/assets/crops/maize.svg',
    names: { en: 'Maize (Corn)', mr: 'मका', hi: 'मक्का' },
    aliases: ['corn', 'makka', 'maka', 'zea mays', 'sweet corn', 'bhutta'],
    scientificName: 'Zea mays',
    shortDescription: {
      en: 'Versatile Kharif/Rabi/Spring cereal grown for grain, poultry feed, silage, and sweet corn.',
      mr: 'दाणे, मुरघास (सायलेज) आणि स्वीट कॉर्नसाठी तिन्ही हंगामात घेता येणारे बहुपयोगी पीक.',
      hi: 'दाना, चारा (साइलेज) और स्वीट कॉर्न के लिए उगाई जाने वाली बहुपयोगी फसल।'
    },
    season: {
      seasons: ['Kharif', 'Rabi', 'Zaid'],
      bestSowingMonths: { en: 'June–July (Kharif); Oct–Nov (Rabi); Feb–Mar (Spring)', mr: 'जून–जुलै (खरीप); ऑक्टो–नोव्हें (रब्बी); फेब्रु–मार्च (उन्हाळी)', hi: 'जून–जुलाई (खरीफ); अक्तूबर–नवंबर (रबी); फरवरी–मार्च (जायद)' },
      temperatureC: { min: 18, max: 32, label: '18–32°C (frost-sensitive)' },
      climate: { en: 'Warm sunny weather with well-distributed rainfall or irrigation.', mr: 'उबदार व भरपूर सूर्यप्रकाश असलेले हवामान.', hi: 'गर्म और धूप वाला मौसम; पाला सहन नहीं।' },
      regionalVariations: {
        en: 'Maharashtra/MP/Karnataka grow largely Kharif maize; Bihar/AP achieve high yields in Rabi maize.',
        mr: 'महाराष्ट्र व कर्नाटकात खरीप मका प्रमुख; तर बिहारमध्ये रब्बी मका जास्त उत्पादन देतो.',
        hi: 'महाराष्ट्र, मप्र व कर्नाटक में खरीफ मक्का; बिहार व आंध्र में रबी मक्का अधिक उपज देता है।'
      }
    },
    soil: {
      suitableTypes: ['Alluvial Soil', 'Black Soil', 'Medium Black', 'Red Soil', 'Sandy Loam'],
      suitableTypesLabel: { en: 'Deep, fertile, well-drained Loamy to Medium Black soils', mr: 'चांगला निचरा होणारी सुपीक मध्यम काळी व गाळाची जमीन', hi: 'उपजाऊ, अच्छी जल निकास वाली दोमट व मध्यम काली मिट्टी' },
      phMin: 5.8,
      phMax: 7.5,
      soilPreparation: {
        en: 'Plough and harrow to deep tilth; form ridges and furrows at 60–75 cm spacing.',
        mr: 'खोल नांगरट व वखरणी करून ६०–७५ सें.मी. अंतरावर सरी-वरंबे पाडा.',
        hi: 'गहरी जुताई कर मिट्टी भुरभुरी बनाएं और 60–75 सेमी पर मेड़-नाली तैयार करें।'
      },
      drainage: {
        en: 'Highly sensitive to waterlogging; always keep drainage channels clear.',
        mr: 'पाणी साचण्यास अत्यंत संवेदनशील; निचरा चारी ठेवा.',
        hi: 'जलभराव के प्रति बहुत संवेदनशील; जल निकास नालियां बनाएं।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'DHM 117', type: 'Single-cross Hybrid', durationDays: '95–100', traits: 'High grain yield, tolerant to lodging' },
        { name: 'Rajarshi (Kharif/Rabi)', type: 'Hybrid', durationDays: '100–110', traits: 'Widely adapted MPKV/ICAR hybrid' },
        { name: 'HQPM-1', type: 'Quality Protein Maize', durationDays: '100–110', traits: 'Rich in lysine and tryptophan' },
        { name: 'Madhuri / Sugar-75', type: 'Sweet Corn', durationDays: '75–85', traits: 'Fresh cob market variety' }
      ],
      quantityPerAcre: { en: '7–8 kg/acre (grain hybrids); 3–4 kg/acre (sweet corn)', mr: '७–८ किलो/एकर (दाणे मका); ३–४ किलो (स्वीट कॉर्न)', hi: '7–8 किग्रा/एकड़ (दाना मक्का); 3–4 किग्रा (स्वीट कॉर्न)' },
      treatment: {
        en: 'Treat seeds with Trichoderma or KVK-recommended seed protectant against downy mildew and soil-borne pests.',
        mr: 'केवडा व बुरशीजन्य रोगांपासून बचावासाठी केव्हीके सल्ल्याने बीजप्रक्रिया करा.',
        hi: 'तुलासिता व मिट्टी जनित कीटों से बचाव हेतु KVK सलाह से बीजोपचार करें।'
      },
      spacing: { en: '60 × 20 cm or 75 × 20 cm', mr: '६० × २० सें.मी. किंवा ७५ × २० सें.मी.', hi: '60 × 20 सेमी या 75 × 20 सेमी' },
      depth: { en: '3–5 cm', mr: '३–५ सें.मी.', hi: '3–5 सेमी' },
      germinationDays: { min: 4, max: 6, label: '4–6 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 1600,
        maxInrPerAcre: 3200,
        packNote: { en: 'Indicative hybrid maize seed ~₹250–400/kg (4 kg pack ~₹1,000–1,600)', mr: 'अंदाजे संकरित मका बियाणे ~₹२५०–४००/किलो', hi: 'अनुमानित संकर मक्का बीज ~₹250–400/किग्रा' },
        retailPrices: [
          { variety: 'Grain Hybrid Maize', packSize: '4 kg bag', approxPriceInr: 1350, unit: '₹/4 kg bag', note: 'Indicative retail hybrid range' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'moderate',
      waterRequirementMm: '500–700 mm',
      waterLabel: { en: 'Moderate (500–700 mm; critical at knee-high, tasseling & silking)', mr: 'मध्यम (५००–७०० मि.मी.; गुडघा उंची, तुरा व कणीस अवस्था महत्त्वाच्या)', hi: 'मध्यम (500–700 मिमी; घुटने तक ऊंचाई, नर मंजरी व रेशे निकलते समय जरूरी)' },
      irrigationMethods: { en: 'Furrow / Drip / Sprinkler', mr: 'सरी सिंचन / ठिबक / तुषार', hi: 'नाली / ड्रिप / स्प्रिंकलर सिंचाई' },
      fertilizerRecommendation: {
        en: 'ICAR general guideline: ~48–60 kg N, 24 kg P2O5, 16–20 kg K2O per acre (N in 3 splits: basal, knee-high, pre-tasseling). Adjust per Soil Health Card.',
        mr: 'ICAR सर्वसाधारण शिफारस: ~४८–६० किलो नत्र, २४ किलो स्फुरद, १६–२० किलो पालाश प्रति एकर (नत्र ३ हप्त्यांत).',
        hi: 'ICAR सामान्य दिशानिर्देश: ~48–60 किग्रा N, 24 किग्रा P2O5, 16–20 किग्रा K2O/एकड़ (N तीन भागों में)।'
      },
      organicOptions: { en: '4–5 tonnes FYM/acre + Azotobacter & PSB', mr: '४–५ टन शेणखत/एकर + अझोटोबॅक्टर व पीएसबी', hi: '4–5 टन गोबर खाद/एकड़ + एजोटोबैक्टर व PSB' },
      importantNutrients: { en: 'Nitrogen, Phosphorus, Potassium, Zinc Sulphate', mr: 'नत्र, स्फुरद, पालाश व झिंक', hi: 'नाइट्रोजन, फास्फोरस, पोटाश व जिंक' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Turcicum Leaf Blight & Common Rust', mr: 'पानांवरील करपा व तांबेरा', hi: 'पत्ती झुलसा एवं रतुआ' },
          symptoms: { en: 'Cigar-shaped greyish-tan lesions or orange-brown powdery pustules on leaves.', mr: 'पानांवर लांबट करडे डाग किंवा तपकिरी पुरळ.', hi: 'पत्तियों पर लंबे धूसर धब्बे या नारंगी-भूरे दाने।' },
          prevention: { en: 'Grow resistant hybrids and practice crop rotation.', mr: 'रोगप्रतिकारक संकरित वाण व पीक फेरपालट वापरा.', hi: 'रोगरोधी संकर किस्में व फसल चक्र अपनाएं।' },
          management: { en: 'Remove severely infected lower leaves and consult KVK if spread occurs before silking.', mr: 'प्रादुर्भाव वाढल्यास केव्हीके सल्ल्याने नियंत्रण करा.', hi: 'फैलाव होने पर KVK की सलाह लें।' }
        },
        {
          name: { en: 'Downy Mildew (Kevda)', mr: 'केवडा रोग', hi: 'तुलासिता (डाउनी मिल्ड्यू)' },
          symptoms: { en: 'Chlorotic yellow streaks on leaves with white downy growth on undersides.', mr: 'पानांवर फिकट पिवळ्या पट्ट्या व खाली पांढरी बुरशी.', hi: 'पत्तियों पर पीली धारियां और नीचे सफेद फफूंद।' },
          prevention: { en: 'Timely sowing and proper drainage.', mr: 'वेळेवर पेरणी व उत्तम निचरा.', hi: 'समय पर बुवाई व अच्छा जल निकास।' },
          management: { en: 'Rogue out infected plants early and follow KVK seed-treatment advisory.', mr: 'सुरुवातीला रोगग्रस्त रोपे काढून टाका.', hi: 'प्रारंभिक संक्रमित पौधे उखाड़कर नष्ट करें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Fall Armyworm (FAW)', mr: 'लष्करी अळी (फॉल आर्मीवर्म)', hi: 'फॉल आर्मीवर्म (सैनिक कीट)' },
          symptoms: { en: 'Window-pane feeding on whorl leaves, ragged holes, and sawdust-like frass inside whorl.', mr: 'पोंग्यातील पानांवर खिडकीसारखी छिद्रे व भुसा दिसतो.', hi: 'गोभ की पत्तियों में छेद और बुरादे जैसी विष्ठा।' },
          prevention: { en: 'Install 4–5 pheromone traps/acre immediately after germination; intercrop with pulses.', mr: 'उगवणीनंतर लगेच कामगंध सापळे लावा; कडधान्य आंतरपीक घ्या.', hi: 'अंकुरण के तुरंत बाद फेरोमोन ट्रैप लगाएं।' },
          management: { en: 'Apply sand + lime or neem formulation into whorl early; consult KVK for CIBRC-approved larvicides.', mr: 'सुरुवातीला पोंग्यात निंबोळी अर्क किंवा केव्हीके सुचवलेले जैविक उपाय करा.', hi: 'शुरुआत में गोभ में नीम अर्क डालें और KVK सलाह लें।' }
        },
        {
          name: { en: 'Stem Borer', mr: 'खोडकिडा', hi: 'तना छेदक' },
          symptoms: { en: 'Pinholes on young leaves and drying of central shoot.', mr: 'कोवळ्या पानांवर छिद्रे व मधला कोंब वाळणे.', hi: 'नई पत्तियों में छोटे छेद और मध्य कल्ला सूखना।' },
          prevention: { en: 'Destroy stubbles after harvest and sow on time.', mr: 'कापणीनंतर धसकटे नष्ट करा.', hi: 'कटाई के बाद ठूंठ नष्ट करें।' },
          management: { en: 'Release Trichogramma chilonis cards or consult KVK.', mr: 'ट्रायकोकार्ड वापरा किंवा केव्हीके सल्ला घ्या.', hi: 'ट्राइकोग्रामा कार्ड या KVK परामर्श का उपयोग करें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 90, max: 115, label: '90–115 days (grain); 75–85 days (sweet corn)' },
      indicators: { en: 'Cob husks dry and turn straw-colored; black layer forms at kernel base.', mr: 'कणसाची टरफले वाळतात व दाण्याच्या तळाशी काळा ठिपका दिसतो.', hi: 'भुट्टे के छिलके सूख जाते हैं और दाने सख्त हो जाते हैं।' },
      expectedYieldPerAcre: { en: '20–28 quintals/acre (hybrid grain)', mr: '२०–२८ क्विंटल/एकर (संकरित दाणे)', hi: '20–28 क्विंटल/एकड़ (संकर दाना)', minQuintal: 20, maxQuintal: 28 },
      storageInstructions: { en: 'Shell cobs and sun-dry grain to <12% moisture before storage.', mr: 'दाणे काढून १२% पेक्षा कमी ओलाव्यापर्यंत वाळवून साठवा.', hi: 'दाने निकालकर 12% से कम नमी तक सुखाकर भंडारित करें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Karnataka', 'Madhya Pradesh', 'Bihar', 'Andhra Pradesh', 'Telangana', 'Rajasthan', 'Uttar Pradesh', 'Tamil Nadu'],
      preferredIrrigation: ['drip', 'sprinkler', 'canal', 'borewell', 'rainfed'],
      minFarmSizeRecommendedAcres: 0.5
    },
    sourceReference: 'ICAR-IIMR Ludhiana / MPKV Rahuri Package of Practices'
  },

  {
    slug: 'sorghum',
    category: 'cereals',
    botanicalFamily: 'Poaceae',
    image: '/assets/crops/sorghum.svg',
    names: { en: 'Jowar (Sorghum)', mr: 'ज्वारी', hi: 'ज्वार' },
    aliases: ['jowar', 'jwari', 'sorghum', 'maldandi', 'shalu'],
    scientificName: 'Sorghum bicolor',
    shortDescription: {
      en: 'Drought-resilient millet crop prized across Maharashtra and Deccan Plateau for grain and nutritious fodder.',
      mr: 'दुष्काळ सहन करणारे प्रमुख भरडधान्य पीक; धान्य व कडब्यासाठी (चारा) अत्यंत उपयुक्त.',
      hi: 'सूखा-सहिष्णु प्रमुख मोटा अनाज, जो दाने और पौष्टिक चारे दोनों के लिए उगाया जाता है।'
    },
    season: {
      seasons: ['Kharif', 'Rabi'],
      bestSowingMonths: { en: 'June–July (Kharif); Sept–Oct (Rabi Shalu)', mr: 'जून–जुलै (खरीप); सप्टें–ऑक्टो (रब्बी शाळू ज्वारी)', hi: 'जून–जुलाई (खरीफ); सितंबर–अक्तूबर (रबी ज्वार)' },
      temperatureC: { min: 20, max: 35, label: '20–35°C (drought-tolerant)' },
      climate: { en: 'Semi-arid warm climate; thrives with 400–750 mm rainfall or residual soil moisture.', mr: 'निम-शुष्क उबदार हवामान; कमी पावसाच्या भागातही उत्तम.', hi: 'अर्ध-शुष्क गर्म जलवायु; कम वर्षा में भी अच्छी उपज।' },
      regionalVariations: {
        en: 'Solapur/Marathwada specialize in Rabi Maldandi (M 35-1) jowar; Vidarbha/MP grow Kharif hybrids.',
        mr: 'पश्चिम महाराष्ट्र व मराठवाड्यात रब्बी मालदांडी (M 35-1) प्रसिद्ध; विदर्भात खरीप संकरित ज्वारी.',
        hi: 'महाराष्ट्र में रबी मालदांडी (M 35-1) प्रसिद्ध; मप्र व विदर्भ में खरीफ ज्वार प्रमुख।'
      }
    },
    soil: {
      suitableTypes: ['Black Soil', 'Medium Black', 'Clay Loam', 'Red Soil'],
      suitableTypesLabel: { en: 'Medium to Deep Black Cotton Soils & Clay Loam', mr: 'मध्यम ते भारी काळी कसदार जमीन', hi: 'मध्यम से गहरी काली व दोमट मिट्टी' },
      phMin: 6.0,
      phMax: 8.0,
      soilPreparation: {
        en: '2–3 harrowings and bunding/compartmental bunding in Rabi areas to conserve monsoon moisture.',
        mr: 'रब्बी ज्वारीसाठी सरी-वाफे / बंदिस्त वाफे करून पावसाचे पाणी जमिनीत मुरवा.',
        hi: 'रबी ज्वार क्षेत्रों में नमी संरक्षण हेतु खेत में मेड़बंदी और समतलीकरण करें।'
      },
      drainage: {
        en: 'Avoid standing water in early seedling stage.',
        mr: 'सुरुवातीला पाणी साचू देऊ नका.',
        hi: 'प्रारंभिक अवस्था में जलभराव से बचें।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'M 35-1 (Maldandi)', type: 'Rabi Pureline', durationDays: '120–130', traits: 'Benchmark grain & sweet fodder quality' },
        { name: 'Phule Vasudha / Phule Revati', type: 'Rabi Improved', durationDays: '115–125', traits: 'MPKV Rahuri high-yielding Rabi varieties' },
        { name: 'CSH 16 / CSH 25', type: 'Kharif Hybrid', durationDays: '105–115', traits: 'High yield & grain mold tolerance' }
      ],
      quantityPerAcre: { en: '4–5 kg/acre', mr: '४–५ किलो/एकर', hi: '4–5 किग्रा/एकड़' },
      treatment: {
        en: 'Treat with Sulphur (4 g/kg) or Thiram/bio-agent as per KVK against grain smut and shoot fly.',
        mr: 'दाणी काणी रोगासाठी गंधक (४ ग्रॅम/किलो) किंवा केव्हीके सल्ल्याने बीजप्रक्रिया करा.',
        hi: 'कंडुआ रोग से बचाव हेतु गंधक (4 ग्राम/किग्रा) या KVK सलाह से बीजोपचार करें।'
      },
      spacing: { en: '45 × 15 cm', mr: '४५ × १५ सें.मी.', hi: '45 × 15 सेमी' },
      depth: { en: '3–4 cm', mr: '३–४ सें.मी.', hi: '3–4 सेमी' },
      germinationDays: { min: 4, max: 6, label: '4–6 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 350,
        maxInrPerAcre: 900,
        packNote: { en: 'Indicative improved varieties ~₹80–120/kg; hybrids ~₹180–240/kg', mr: 'अंदाजे सुधारित वाण ~₹८०–१२०/किलो; संकरित ~₹१८०–२४०/किलो', hi: 'अनुमानित उन्नत बीज ~₹80–120/किग्रा; संकर ~₹180–240/किग्रा' },
        retailPrices: [
          { variety: 'M 35-1 / Phule Vasudha', packSize: '5 kg bag', approxPriceInr: 480, unit: '₹/5 kg bag', note: 'Indicative SAU/certified seed estimate' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'low',
      waterRequirementMm: '350–500 mm',
      waterLabel: { en: 'Low to Moderate (350–500 mm; thrives rainfed or with 1–2 protective irrigations)', mr: 'कमी ते मध्यम (३५०–५०० मि.मी.; जिरायती किंवा १–२ संरक्षित पाळ्या)', hi: 'कम से मध्यम (350–500 मिमी; वर्षा आधारित या 1–2 सिंचाई)' },
      irrigationMethods: { en: 'Rainfed / Protective Furrow / Sprinkler', mr: 'जिरायती / सरी किंवा तुषार सिंचन', hi: 'वर्षा आधारित / फव्वारा सिंचाई' },
      fertilizerRecommendation: {
        en: 'ICAR/MPKV rainfed Rabi guideline: ~20 kg N, 10 kg P2O5/acre; irrigated/Kharif hybrid: ~32–40 kg N, 16 kg P2O5, 16 kg K2O/acre. Adjust per Soil Health Card.',
        mr: 'जिरायती रब्बीसाठी: ~२० किलो नत्र, १० किलो स्फुरद/एकर; बागायतीसाठी: ~३२–४० किलो नत्र, १६ किलो स्फुरद, १६ किलो पालाश/एकर.',
        hi: 'बारानी रबी: ~20 किग्रा N, 10 किग्रा P2O5/एकड़; सिंचित: ~32–40 किग्रा N, 16 किग्रा P2O5, 16 किग्रा K2O/एकड़।'
      },
      organicOptions: { en: '2–3 tonnes FYM/acre + Azospirillum & PSB', mr: '२–३ टन शेणखत/एकर + अझोस्पिरिलम व पीएसबी', hi: '2–3 टन गोबर खाद/एकड़ + एजोस्पिरिलम व PSB' },
      importantNutrients: { en: 'Nitrogen, Phosphorus, Potassium, Sulphur', mr: 'नत्र, स्फुरद, पालाश व गंधक', hi: 'नाइट्रोजन, फास्फोरस, पोटाश व सल्फर' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Grain Mold (Kharif)', mr: 'कणसावरील बुरशी', hi: 'दाना सड़न (ग्रेन मोल्ड)' },
          symptoms: { en: 'Pink, white, or black fungal growth on maturing grains during late rains.', mr: 'पावसामुळे परिपक्व कणसातील दाण्यांवर काळी-गुलाबी बुरशी.', hi: 'पकते दानों पर गुलाबी या काली फफूंद लगना।' },
          prevention: { en: 'Grow mold-tolerant hybrids and harvest promptly at physiological maturity.', mr: 'बुरशी प्रतिकारक वाण निवडा व वेळेवर काढणी करा.', hi: 'सहिष्णु किस्म चुनें और समय पर कटाई करें।' },
          management: { en: 'Dry harvested earheads rapidly before threshing.', mr: 'कणसे तात्काळ उन्हात वाळवून मळणी करा.', hi: 'बालियों को तुरंत सुखाकर मड़ाई करें।' }
        },
        {
          name: { en: 'Charcoal Rot (Rabi)', mr: 'खोडकुज (चारकोल रॉट)', hi: 'चारकोल सड़न' },
          symptoms: { en: 'Lodging of stalks at maturity; shredded pith inside lower stem.', mr: 'पक्वतेच्या वेळी ताटे वाकून पडतात व खोड पोकळ होते.', hi: 'पकने पर तने गिर जाते हैं और अंदर का भाग खोखला दिखता है।' },
          prevention: { en: 'Moisture conservation and avoiding excess plant population.', mr: 'ओलावा टिकवणे व शिफारस केलेले रोपांचे अंतर राखणे.', hi: 'नमी संरक्षण व उचित पौध संख्या बनाए रखना।' },
          management: { en: 'Provide protective irrigation at boot/grain-filling if available.', mr: 'शक्य असल्यास दाणे भरताना संरक्षित पाणी द्या.', hi: 'संभव हो तो दाने भरते समय हल्की सिंचाई दें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Shoot Fly', mr: 'खोडमाशी', hi: 'तना मक्खी' },
          symptoms: { en: 'Drying of central shoot ("dead heart") in 1–4 week old seedlings.', mr: '१ ते ४ आठवड्यांच्या पिकाचा मधला कोंब वाळतो.', hi: '1–4 सप्ताह के पौधों का मध्य भाग सूखना (डेड हार्ट)।' },
          prevention: { en: 'Sow early within 7 days of monsoon onset (Kharif) or timely in Rabi.', mr: 'पेरणी वेळेवर करा; उशिरा पेरणी टाळा.', hi: 'समय पर बुवाई करें; देरी से बुवाई बचें।' },
          management: { en: 'Remove dead-heart plants and use fish-meal traps or KVK-guided seed treatment.', mr: 'कीडग्रस्त रोपे काढा व कामगंध/मासा सापळे वापरा.', hi: 'प्रभावित पौधे निकालें व ट्रैप या KVK सलाह अपनाएं।' }
        },
        {
          name: { en: 'Sugarcane Aphid / Earhead Bug', mr: 'मावा / चिका', hi: 'माहू / बाली बग' },
          symptoms: { en: 'Sticky honeydew on leaves and shriveled grains.', mr: 'पानांवर चिकटा व दाणे पोचट होणे.', hi: 'पत्तियों पर चिपचिपा पदार्थ व सिकुड़े दाने।' },
          prevention: { en: 'Encourage natural predators and avoid moisture stress.', mr: 'मित्र कीटकांचे संवर्धन करा.', hi: 'मित्र कीटों को बचाएं।' },
          management: { en: 'Spray neem seed kernel extract (5%) or seek KVK guidance if severe.', mr: '५% निंबोळी अर्क फवारणी किंवा केव्हीके सल्ला घ्या.', hi: '5% नीम अर्क छिड़काव या KVK परामर्श लें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 105, max: 130, label: '105–130 days' },
      indicators: { en: 'Grains become hard and show black layer at base; leaves start yellowing.', mr: 'दाणे टणक होऊन तळाशी काळा थर तयार होतो.', hi: 'दाने सख्त हो जाते हैं और निचले हिस्से में काला धब्बा दिखता है।' },
      expectedYieldPerAcre: { en: '8–14 quintals/acre (Rabi rainfed); 15–20 quintals/acre (Kharif/irrigated)', mr: '८–१४ क्विंटल/एकर (रब्बी जिरायती); १५–२० क्विंटल (बागायती)', hi: '8–14 क्विंटल/एकड़ (रबी बारानी); 15–20 क्विंटल (सिंचित)', minQuintal: 8, maxQuintal: 20 },
      storageInstructions: { en: 'Dry threshed grain to <11% moisture; store in gunny bags or metal bins with dried neem leaves.', mr: 'दाणे ११% पेक्षा कमी ओलाव्यापर्यंत वाळवून कोरड्या जागी साठवा.', hi: 'दानों को 11% से कम नमी तक सुखाकर सूखे भंडार में रखें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Karnataka', 'Madhya Pradesh', 'Rajasthan', 'Telangana', 'Andhra Pradesh', 'Tamil Nadu', 'Gujarat'],
      preferredIrrigation: ['rainfed', 'sprinkler', 'canal', 'borewell'],
      minFarmSizeRecommendedAcres: 0.5
    },
    sourceReference: 'ICAR-IIMR Hyderabad / MPKV Rahuri Dryland Bulletin'
  },

  {
    slug: 'pearl-millet',
    category: 'cereals',
    botanicalFamily: 'Poaceae',
    image: '/assets/crops/pearl-millet.svg',
    names: { en: 'Bajra (Pearl Millet)', mr: 'बाजरी', hi: 'बाजरा' },
    aliases: ['bajra', 'bajri', 'pearl millet', 'pennisetum', 'kambu'],
    scientificName: 'Cenchrus americanus (Pennisetum glaucum)',
    shortDescription: {
      en: 'Fast-maturing, heat- and drought-tolerant nutri-cereal suited for light sandy to medium soils.',
      mr: 'कमी पावसाच्या हलक्या ते मध्यम जमिनीत येणारे पोषक तृणधान्य पीक.',
      hi: 'कम वर्षा और हल्की से मध्यम मिट्टी में उगने वाली सूखा-रोधी पोषक अनाज फसल।'
    },
    season: {
      seasons: ['Kharif', 'Zaid'],
      bestSowingMonths: { en: 'June–July (Kharif); Feb–Mar (Summer irrigated)', mr: 'जून–जुलै (खरीप); फेब्रु–मार्च (उन्हाळी)', hi: 'जून–जुलाई (खरीफ); फरवरी–मार्च (ग्रीष्म)' },
      temperatureC: { min: 24, max: 38, label: '24–38°C (heat tolerant)' },
      climate: { en: 'Warm, dry to semi-arid climate; ideal for 300–600 mm rainfall zones.', mr: 'उबदार व कोरडे हवामान; कमी पावसाच्या भागासाठी उत्तम.', hi: 'गर्म व अर्ध-शुष्क जलवायु; 300–600 मिमी वर्षा क्षेत्र के लिए उपयुक्त।' },
      regionalVariations: {
        en: 'Rajasthan, Gujarat, Haryana, Maharashtra (Nashik, Ahmednagar, Beed) lead production.',
        mr: 'नाशिक, नगर, बीड व धुळे जिल्ह्यांत मोठ्या प्रमाणावर लागवड.',
        hi: 'राजस्थान, गुजरात, हरियाणा और महाराष्ट्र प्रमुख उत्पादक राज्य हैं।'
      }
    },
    soil: {
      suitableTypes: ['Sandy Soil', 'Red Soil', 'Medium Black', 'Alluvial Soil'],
      suitableTypesLabel: { en: 'Light Sandy Loam to Medium Well-drained Soils', mr: 'हलकी ते मध्यम निचऱ्याची जमीन', hi: 'हल्की बलुई दोमट से मध्यम जल-निकास वाली मिट्टी' },
      phMin: 6.0,
      phMax: 8.0,
      soilPreparation: {
        en: '1 ploughing + 2 harrowings; avoid heavy compaction so fine seeds emerge uniformly.',
        mr: '१ नांगरट व २ कुळवण्या करून जमीन भुसभुशीत ठेवा.',
        hi: '1 जुताई व 2 हैरो चलाकर बारीक व समतल खेत तैयार करें।'
      },
      drainage: {
        en: 'Does not tolerate standing water; provide gentle field slope drainage.',
        mr: 'पाणी साचणे सहन होत नाही; उतारानुसार निचरा ठेवा.',
        hi: 'जलभराव सहन नहीं होता; उचित निकास बनाए रखें।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Dhanashakti', type: 'Biofortified OPV', durationDays: '80–85', traits: 'High iron & zinc, ICRISAT/MPKV' },
        { name: 'Adishakti (DHBH 9071)', type: 'Hybrid', durationDays: '80–85', traits: 'Downy mildew tolerant, bold grain' },
        { name: 'HHB 67 Improved', type: 'Extra Early Hybrid', durationDays: '65–70', traits: 'Ideal for arid Rajasthan/low rainfall' }
      ],
      quantityPerAcre: { en: '1.5–2 kg/acre', mr: '१.५–२ किलो/एकर', hi: '1.5–2 किग्रा/एकड़' },
      treatment: {
        en: 'Treat with 20% brine to remove ergot sclerotia, wash thoroughly, and apply bio-fungicide/KVK-advised seed treatment.',
        mr: 'अरगट टाळण्यासाठी २०% मिठाच्या द्रावणाची प्रक्रिया करून स्वच्छ धुवा व केव्हीके सल्ल्याने बीजप्रक्रिया करा.',
        hi: 'अरगट से बचाव हेतु 20% नमक घोल से बीज साफ कर KVK सलाह से उपचार करें।'
      },
      spacing: { en: '45 × 12–15 cm', mr: '४५ × १२–१५ सें.मी.', hi: '45 × 12–15 सेमी' },
      depth: { en: '2–3 cm (shallow sowing)', mr: '२–३ सें.मी. (उथळ पेरणी)', hi: '2–3 सेमी (उथली बुवाई)' },
      germinationDays: { min: 3, max: 5, label: '3–5 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 250,
        maxInrPerAcre: 700,
        packNote: { en: 'Indicative hybrid packs ~₹250–350 per 1.5 kg packet', mr: 'अंदाजे संकरित बियाणे ~₹२५०–३५० प्रति १.५ किलो पॅकेट', hi: 'अनुमानित संकर बीज ~₹250–350 प्रति 1.5 किग्रा पैकेट' },
        retailPrices: [
          { variety: 'Dhanashakti / Hybrid Bajra', packSize: '1.5 kg packet', approxPriceInr: 320, unit: '₹/1.5 kg pack', note: 'Indicative retail estimate' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'low',
      waterRequirementMm: '300–450 mm',
      waterLabel: { en: 'Low (300–450 mm; drought hardy, 1–2 irrigations boost grain filling)', mr: 'कमी (३००–४५० मि.मी.; टिकाऊ पीक)', hi: 'कम (300–450 मिमी; सूखा सहिष्णु)' },
      irrigationMethods: { en: 'Rainfed / Sprinkler', mr: 'जिरायती / तुषार सिंचन', hi: 'वर्षा आधारित / फव्वारा सिंचाई' },
      fertilizerRecommendation: {
        en: 'ICAR rainfed guideline: ~20–24 kg N, 10–12 kg P2O5/acre (irrigated up to 36 kg N). Apply half N + full P basal and remaining N at 25–30 DAS.',
        mr: 'जिरायती: ~२०–२४ किलो नत्र, १०–१२ किलो स्फुरद/एकर; बागायतीसाठी नत्राची मात्रा ३६ किलोपर्यंत वाढवा.',
        hi: 'बारानी: ~20–24 किग्रा N, 10–12 किग्रा P2O5/एकड़; सिंचित में 36 किग्रा N तक दें।'
      },
      organicOptions: { en: '2–3 tonnes FYM/acre + Azospirillum', mr: '२–३ टन शेणखत/एकर + अझोस्पिरिलम', hi: '2–3 टन गोबर खाद/एकड़ + एजोस्पिरिलम' },
      importantNutrients: { en: 'Nitrogen, Phosphorus, Iron, Zinc', mr: 'नत्र, स्फुरद, लोह व झिंक', hi: 'नाइट्रोजन, फास्फोरस, आयरन व जिंक' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Downy Mildew (Gosavi)', mr: 'गोसावी रोग (डाऊनी मिल्ड्यू)', hi: 'जोगिया रोग (तुलासिता)' },
          symptoms: { en: 'Yellow leaves and earheads transformed into leafy green structures ("green ear").', mr: 'कणसाऐवजी हिरवे पानांसारखे घोस तयार होतात.', hi: 'बालियों के स्थान पर हरी पत्तियों जैसे गुच्छे बनते हैं।' },
          prevention: { en: 'Use resistant hybrids (Adishakti/Dhanashakti) and rogue affected plants early.', mr: 'प्रतिकारक वाण वापरा व रोगग्रस्त झाडे उपटून टाका.', hi: 'रोधी संकर किस्में बोएं व रोगी पौधे उखाड़ें।' },
          management: { en: 'Consult KVK for seed treatment and early field sanitation.', mr: 'बीजप्रक्रिया व शेत स्वच्छतेसाठी केव्हीके सल्ला घ्या.', hi: 'बीजोपचार और स्वच्छता हेतु KVK परामर्श लें।' }
        },
        {
          name: { en: 'Ergot', mr: 'अरगट रोग', hi: 'अरगट रोग' },
          symptoms: { en: 'Pinkish sticky honeydew droplets on florets turning into dark hard sclerotia.', mr: 'कणसावर गुलाबी चिकट थेंब व नंतर काळे कठीण दाणे.', hi: 'बालियों पर गुलाबी चिपचिपा द्रव व काले कठोर कण।' },
          prevention: { en: 'Brine-float seeds before sowing and sow early.', mr: 'मिठाच्या पाण्यात बियाणे निवडून वेळेवर पेरणी करा.', hi: 'नमक के घोल से बीज शोधन और समय पर बुवाई।' },
          management: { en: 'Remove infected earheads before harvesting to avoid toxic contamination.', mr: 'कापणीपूर्वी रोगग्रस्त कणसे वेगळी काढा.', hi: 'कटाई से पहले संक्रमित बालियां अलग नष्ट करें।' }
        }
      ],
      pests: [
        {
          name: { en: 'White Grub', mr: 'हुमणी अळी', hi: 'सफेद लट (व्हाइट ग्रब)' },
          symptoms: { en: 'Seedlings wilt and pull out easily because roots are chewed off.', mr: 'रोपे वाळून सहजासहजी उपटून येतात.', hi: 'पौधे सूख जाते हैं और जड़ कटने से आसानी से उखड़ जाते हैं।' },
          prevention: { en: 'Deep summer ploughing and light traps after first monsoon showers.', mr: 'उन्हाळी खोल नांगरट व पहिल्या पावसानंतर प्रकाश सापळे लावा.', hi: 'गर्मियों में गहरी जुताई व पहली बारिश के बाद प्रकाश प्रपंच लगाएं।' },
          management: { en: 'Apply Metarhizium anisopliae or consult KVK for soil drenching.', mr: 'मेटारायझियम जैविक बुरशी किंवा केव्हीके सल्ल्याने उपाय करा.', hi: 'मेटाराइजियम या KVK अनुशंसित मिट्टी उपचार करें।' }
        },
        {
          name: { en: 'Blister Beetle', mr: 'भुंगेरे (ब्लिस्टर बीटल)', hi: 'फफोला भृंग' },
          symptoms: { en: 'Beetles feed on pollen and flowers during peak flowering.', mr: 'फुलोऱ्याच्या वेळी परागकण खाऊन दाणे भरू देत नाहीत.', hi: 'फूल अवस्था में परागकण खाकर दाने बनने से रोकते हैं।' },
          prevention: { en: 'Synchronous sowing across neighboring fields.', mr: 'परिसरात एकाच वेळी पेरणी करा.', hi: 'क्षेत्र में एक साथ समय पर बुवाई।' },
          management: { en: 'Collect beetles manually or use neem spray/KVK advice during heavy swarm.', mr: 'निंबोळी अर्क फवारणी किंवा केव्हीके सल्ला घ्या.', hi: 'नीम स्प्रे या प्रकोप अधिक होने पर KVK सलाह लें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 70, max: 90, label: '70–90 days' },
      indicators: { en: 'Grains become hard and dry; leaves turn yellowish-brown.', mr: 'दाणे कठीण होऊन पाने पिवळसर तपकिरी होतात.', hi: 'दाने कड़े हो जाते हैं और पत्तियां पीली-भूरी पड़ती हैं।' },
      expectedYieldPerAcre: { en: '7–12 quintals/acre (rainfed); 13–18 quintals/acre (irrigated)', mr: '७–१२ क्विंटल/एकर (जिरायती); १३–१८ क्विंटल (बागायती)', hi: '7–12 क्विंटल/एकड़ (बारानी); 13–18 क्विंटल (सिंचित)', minQuintal: 7, maxQuintal: 18 },
      storageInstructions: { en: 'Dry grain below 11% moisture and keep in moisture-proof bins.', mr: '११% पेक्षा कमी ओलाव्यावर हवाबंद कोठीत साठवा.', hi: '11% से कम नमी तक सुखाकर नमी-रोधी भंडार में रखें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Rajasthan', 'Gujarat', 'Haryana', 'Uttar Pradesh', 'Karnataka', 'Madhya Pradesh'],
      preferredIrrigation: ['rainfed', 'sprinkler'],
      minFarmSizeRecommendedAcres: 0.5
    },
    sourceReference: 'ICAR-AICRP on Pearl Millet / MPKV Rahuri'
  },

  {
    slug: 'gram',
    category: 'pulses',
    botanicalFamily: 'Fabaceae',
    image: '/assets/crops/gram.svg',
    names: { en: 'Gram (Chickpea)', mr: 'हरभरा (चणा)', hi: 'चना (ग्राम)' },
    aliases: ['chana', 'chickpea', 'harbhara', 'bengal gram', 'kabuli', 'cicer'],
    scientificName: 'Cicer arietinum',
    shortDescription: {
      en: 'Premier Rabi pulse crop that fixes atmospheric nitrogen and thrives on residual soil moisture.',
      mr: 'रब्बी हंगामातील प्रमुख कडधान्य पीक; हवेतील नत्र स्थिर करते व कमी पाण्यात उत्तम येते.',
      hi: 'रबी की प्रमुख दलहनी फसल, जो नाइट्रोजन स्थिरीकरण करती है और कम सिंचाई में सफल होती है।'
    },
    season: {
      seasons: ['Rabi'],
      bestSowingMonths: { en: 'Mid-October to mid-November', mr: 'ऑक्टोबर मध्यानंतर ते नोव्हेंबर मध्यापर्यंत', hi: 'मध्य अक्तूबर से मध्य नवंबर' },
      temperatureC: { min: 15, max: 30, label: '15–30°C (cool & dry)' },
      climate: { en: 'Cool, dry winter; frost during flowering and excess humidity cause flower drop and blight.', mr: 'थंड व कोरडे हवामान; धुके व जास्त ओलावा फुलोऱ्यास हानिकारक.', hi: 'ठंडी व शुष्क जलवायु; पाला और अधिक नमी नुकसानदायक।' },
      regionalVariations: {
        en: 'MP, Maharashtra, Rajasthan grow Desi and Kabuli types; rainfed sowing starts earlier in Oct.',
        mr: 'महाराष्ट्रात जिरायती हरभरा ऑक्टोबर दुसऱ्या पंधरवड्यात तर बागायती नोव्हेंबरमध्ये पेरतात.',
        hi: 'मप्र, महाराष्ट्र व राजस्थान में देसी और काबुली चना प्रमुखता से बोया जाता है।'
      }
    },
    soil: {
      suitableTypes: ['Black Soil', 'Medium Black', 'Alluvial Soil', 'Clay Loam'],
      suitableTypesLabel: { en: 'Medium to Heavy Black & Alluvial Soils with good drainage', mr: 'मध्यम ते भारी काळी व गाळाची निचऱ्याची जमीन', hi: 'मध्यम से भारी काली व दोमट जल निकास वाली मिट्टी' },
      phMin: 6.0,
      phMax: 8.0,
      soilPreparation: {
        en: 'Moderate cloddy tilth is acceptable; avoid over-pulverizing or excessive compaction.',
        mr: 'जास्त बारीक भुगा न करता मध्यम भुसभुशीत जमीन ठेवा.',
        hi: 'मिट्टी को अत्यधिक बारीक किए बिना मध्यम भुरभुरी तैयारी पर्याप्त है।'
      },
      drainage: {
        en: 'Strict drainage required; even 24 hours of waterlogging triggers wilt.',
        mr: 'पाणी साचल्यास मर रोग लागतो; उत्तम निचरा ठेवा.',
        hi: 'जलभराव से उकठा रोग तेजी से फैलता है; उचित निकास रखें।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Vijay', type: 'Desi Wilt-Resistant', durationDays: '105–110', traits: 'Popular MPKV variety for rainfed/irrigated areas' },
        { name: 'Digvijay', type: 'Desi Bold Seed', durationDays: '105–110', traits: 'Wilt tolerant, bold yellow-brown grain' },
        { name: 'Jaki 9218', type: 'Desi High Yield', durationDays: '100–110', traits: 'PDKV Akola / MP widely grown variety' },
        { name: 'PKV Kabuli-2 / Kripa', type: 'Kabuli Extra Bold', durationDays: '110–120', traits: 'High market value irrigated Kabuli' }
      ],
      quantityPerAcre: { en: '25–30 kg/acre (Desi); 35–40 kg/acre (Kabuli)', mr: '२५–३० किलो/एकर (देशी); ३५–४० किलो (काबुली)', hi: '25–30 किग्रा/एकड़ (देसी); 35–40 किग्रा (काबुली)' },
      treatment: {
        en: 'Treat with Trichoderma viride (4 g/kg) followed by Rhizobium + PSB culture (25 g/kg each) in shade before sowing.',
        mr: 'पेरणीपूर्वी ट्रायकोडर्मा (४ ग्रॅम/किलो) व नंतर रायझोबियम + पीएसबी (२५ ग्रॅम/किलो) चोळून सावलीत वाळवा.',
        hi: 'बुवाई से पहले ट्राइकोडर्मा (4 ग्राम/किग्रा) और फिर राइजोबियम + PSB से बीजोपचार करें।'
      },
      spacing: { en: '30 × 10 cm (Desi); 45 × 10 cm (Kabuli)', mr: '३० × १० सें.मी. (देशी); ४५ × १० सें.मी. (काबुली)', hi: '30 × 10 सेमी (देसी); 45 × 10 सेमी (काबुली)' },
      depth: { en: '5–7 cm (deeper in dryland for moisture)', mr: '५–७ सें.मी. (जिरायतीत ओलाव्यासाठी थोडे खोल)', hi: '5–7 सेमी' },
      germinationDays: { min: 6, max: 9, label: '6–9 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 2400,
        maxInrPerAcre: 4500,
        packNote: { en: 'Indicative certified Desi seed ~₹85–110/kg; Kabuli ~₹120–150/kg', mr: 'अंदाजे देशी बियाणे ~₹८५–११०/किलो; काबुली ~₹१२०–१५०/किलो', hi: 'अनुमानित देसी बीज ~₹85–110/किग्रा; काबुली ~₹120–150/किग्रा' },
        retailPrices: [
          { variety: 'Vijay / Jaki 9218 (Certified)', packSize: '30 kg bag', approxPriceInr: 2900, unit: '₹/30 kg bag', note: 'Indicative state seed rate' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'low',
      waterRequirementMm: '250–350 mm',
      waterLabel: { en: 'Low (250–350 mm; 1–2 light irrigations at branching & pod filling)', mr: 'कमी (२५०–३५० मि.मी.; फांद्या व घाटे भरताना १–२ हलके पाणी)', hi: 'कम (250–350 मिमी; शाखा व फली भरते समय 1–2 हल्की सिंचाई)' },
      irrigationMethods: { en: 'Rainfed / Sprinkler (light) / Drip', mr: 'जिरायती / तुषार (हलके) / ठिबक', hi: 'वर्षा आधारित / हल्की फव्वारा / ड्रिप' },
      fertilizerRecommendation: {
        en: 'ICAR pulse guideline: ~10 kg N, 20 kg P2O5, 0–12 kg K2O per acre as basal dose (nitrogen fixation supplies most N). Adjust per Soil Health Card.',
        mr: 'ICAR शिफारस: पेरणीवेळी ~१० किलो नत्र, २० किलो स्फुरद प्रति एकर (नत्र स्थिर करणारे पीक असल्याने जास्त नत्र टाळा).',
        hi: 'ICAR दिशानिर्देश: बुवाई पर ~10 किग्रा N, 20 किग्रा P2O5/एकड़ (राइजोबियम से N पूर्ति होती है)।'
      },
      organicOptions: { en: '2 tonnes FYM/acre + Rhizobium + PSB + Trichoderma enriched compost', mr: '२ टन शेणखत/एकर + रायझोबियम + पीएसबी', hi: '2 टन गोबर खाद/एकड़ + राइजोबियम + PSB' },
      importantNutrients: { en: 'Phosphorus, Sulphur, Boron, Molybdenum', mr: 'स्फुरद, गंधक, बोरॉन', hi: 'फास्फोरस, सल्फर, बोरॉन' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Fusarium Wilt (Mar)', mr: 'मर रोग (विल्ट)', hi: 'उकठा रोग (विल्ट)' },
          symptoms: { en: 'Drooping and drying of whole plants in patches; dark brown xylem when stem is split.', mr: 'झाडे हिरवी असतानाच कोमेजून वाळतात; खोड चिरल्यास आत काळी रेघ दिसते.', hi: 'पौधे अचानक मुरझाकर सूख जाते हैं; तना चीरने पर अंदर कालापन दिखता है।' },
          prevention: { en: 'Grow wilt-resistant varieties (Vijay, Digvijay, Jaki 9218), 3-year crop rotation, Trichoderma seed treatment.', mr: 'मर प्रतिकारक वाण, ३ वर्षे पीक फेरपालट व ट्रायकोडर्मा बीजप्रक्रिया.', hi: 'उकठा रोधी किस्में, 3 वर्षीय फसल चक्र और ट्राइकोडर्मा बीजोपचार।' },
          management: { en: 'Avoid excess irrigation in heavy soils; uproot wilted plants.', mr: 'अति सिंचन टाळा व वाळलेली झाडे काढून नष्ट करा.', hi: 'अधिक सिंचाई से बचें व रोगी पौधे निकालें।' }
        },
        {
          name: { en: 'Dry Root Rot', mr: 'कोरडा मूळकूज', hi: 'सूखा जड़ सड़न' },
          symptoms: { en: 'Sudden drying during warm spells; taproot brittle and lacks lateral roots.', mr: 'उष्ण हवामानात झाडे वाळतात व सोटमूळ ठिसूळ होते.', hi: 'गर्मी बढ़ने पर पौधे सूखते हैं और मुख्य जड़ भंगुर हो जाती है।' },
          prevention: { en: 'Timely sowing and conserve moisture.', mr: 'वेळेवर पेरणी करा.', hi: 'समय पर बुवाई करें।' },
          management: { en: 'Light protective irrigation if dry spell coincides with podding.', mr: 'घाटे भरताना जास्त ताण असल्यास हलके पाणी द्या.', hi: 'सूखा पड़ने पर हल्की सिंचाई दें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Pod Borer (Helicoverpa armigera)', mr: 'घाटे अळी', hi: 'फली छेदक (इल्ली)' },
          symptoms: { en: 'Green/brown caterpillars bore circular holes into pods and eat developing seeds.', mr: 'अळी घाट्यांना गोल छिद्र पाडून आतील दाणे खाते.', hi: 'सुंडी फलियों में गोल छेद कर अंदर के दाने खाती है।' },
          prevention: { en: 'Install 20–25 bird perches/acre and 4–5 pheromone traps/acre; nipping at 35–40 DAS boosts branching.', mr: 'एकरी २०–२५ पक्षी थांबे व ४–५ कामगंध सापळे लावा; शेंडे खुडणी करा.', hi: 'प्रति एकड़ 20–25 पक्षी मचान और 4–5 फेरोमोन ट्रैप लगाएं।' },
          management: { en: 'Spray HaNPV / neem seed extract (5%) at egg/early instar stage; consult KVK for threshold control.', mr: 'लहान अळी अवस्थेत एचएएनपीव्ही (HaNPV) किंवा ५% निंबोळी अर्क वापरा; केव्हीके मार्गदर्शन घ्या.', hi: 'प्रारंभिक अवस्था में HaNPV या 5% नीम अर्क का छिड़काव करें।' }
        },
        {
          name: { en: 'Cutworm', mr: 'कातरणारी अळी', hi: 'कटुआ इल्ली' },
          symptoms: { en: 'Young seedlings cut cleanly at ground level overnight.', mr: 'रात्रीच्या वेळी जमिनीलगत कोवळी रोपे कापली जातात.', hi: 'रात में जमीन की सतह से नए पौधे कट जाते हैं।' },
          prevention: { en: 'Deep summer ploughing and clean bunds.', mr: 'उन्हाळी खोल नांगरट व स्वच्छ बांध.', hi: 'गहरी जुताई व साफ मेड़ें।' },
          management: { en: 'Light irrigation or KVK-guided baiting if localized.', mr: 'प्रादुर्भाव दिसताच केव्हीके सल्ल्याने उपाय करा.', hi: 'प्रकोप दिखने पर KVK सलाह अनुसार प्रबंधन करें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 95, max: 120, label: '95–120 days' },
      indicators: { en: 'Leaves turn reddish-brown and fall; pods turn straw-yellow and rattle.', mr: 'पाने गळून घाटे पिवळसर तपकिरी व खुळखुळणारे होतात.', hi: 'पत्तियां झड़ जाती हैं और फलियां भूरे-पीले रंग की होकर खनखनाने लगती हैं।' },
      expectedYieldPerAcre: { en: '6–10 quintals/acre (rainfed); 10–13 quintals/acre (irrigated)', mr: '६–१० क्विंटल/एकर (जिरायती); १०–१३ क्विंटल (बागायती)', hi: '6–10 क्विंटल/एकड़ (बारानी); 10–13 क्विंटल (सिंचित)', minQuintal: 6, maxQuintal: 13 },
      storageInstructions: { en: 'Dry seed to 9–10% moisture; store in airtight bins to prevent pulse beetle (bruchids).', mr: '९–१०% ओलाव्यावर हवाबंद साठवा जेणेकरून भुंगे (किडे) लागू नयेत.', hi: '9–10% नमी तक सुखाकर एयरटाइट बिन में रखें ताकि घुन न लगे।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Madhya Pradesh', 'Rajasthan', 'Karnataka', 'Uttar Pradesh', 'Gujarat', 'Andhra Pradesh'],
      preferredIrrigation: ['rainfed', 'sprinkler', 'drip'],
      minFarmSizeRecommendedAcres: 0.5
    },
    sourceReference: 'ICAR-IIPR Kanpur / MPKV Rahuri Pulse Production Guide'
  },

  {
    slug: 'pigeon-pea',
    category: 'pulses',
    botanicalFamily: 'Fabaceae',
    image: '/assets/crops/pigeon-pea.svg',
    names: { en: 'Pigeon Pea (Tur / Arhar)', mr: 'तूर', hi: 'अरहर (तूर)' },
    aliases: ['tur', 'toor', 'arhar', 'red gram', 'cajanus'],
    scientificName: 'Cajanus cajan',
    shortDescription: {
      en: 'Deep-rooted Kharif pulse ideal for intercropping with soybean/cotton and dryland resilience.',
      mr: 'सोयाबीन व कापसासोबत आंतरपीक म्हणून लोकप्रिय असलेले खोल मुळांचे खरीप कडधान्य.',
      hi: 'गहरी जड़ वाली खरीफ दलहनी फसल, सोयाबीन और कपास के साथ अंतर-फसल के लिए उत्तम।'
    },
    season: {
      seasons: ['Kharif'],
      bestSowingMonths: { en: 'June to mid-July (with monsoon onset)', mr: 'जून ते जुलै मध्यापर्यंत (मॉन्सूनच्या पहिल्या पावसानंतर)', hi: 'जून से मध्य जुलाई (मानसून आगमन पर)' },
      temperatureC: { min: 22, max: 35, label: '22–35°C (frost-sensitive)' },
      climate: { en: 'Warm tropical/subtropical climate; dry weather preferred during flowering & podding.', mr: 'उबदार हवामान; फुलोरा व शेंगा भरताना कोरडे हवामान उत्तम.', hi: 'गर्म जलवायु; फूल व फली अवस्था में शुष्क मौसम उपयुक्त।' },
      regionalVariations: {
        en: 'Maharashtra/Karnataka grow BSMR 736, BDN 711 (150–180 days); North India grows early Pusa 992 (130–145 days).',
        mr: 'मराठवाडा व विदर्भात BSMR 736, BDN 711, PKV Tara प्रमुख; सोयाबीनसोबत ४:२ किंवा ६:२ आंतरपीक.',
        hi: 'महाराष्ट्र व कर्नाटक में मध्यम-दीर्घ अवधि; उत्तर भारत में अगेती किस्में।'
      }
    },
    soil: {
      suitableTypes: ['Black Soil', 'Medium Black', 'Red Soil', 'Alluvial Soil'],
      suitableTypesLabel: { en: 'Well-drained Medium Black, Red & Loamy Soils', mr: 'चांगला निचरा असलेली मध्यम काळी व तांबडी जमीन', hi: 'अच्छी जल निकास वाली मध्यम काली, लाल व दोमट मिट्टी' },
      phMin: 6.0,
      phMax: 7.8,
      soilPreparation: {
        en: '1 deep ploughing + 2 harrowings; ridge-furrow or raised bed sowing protects against monsoon waterlogging.',
        mr: 'गादीवाफा (BBF) किंवा सरी-वरंब्यावर पेरणी केल्यास पावसाच्या पाण्यापासून संरक्षण होते.',
        hi: 'मेड़-नाली या उठी हुई क्यारी (BBF) पर बुवाई से जलभराव से बचाव होता है।'
      },
      drainage: {
        en: 'Never allow stagnant water; Phytophthora blight worsens in poorly drained low spots.',
        mr: 'पाणी साचू देऊ नका; सखल भागात पाण्याचा निचरा करा.',
        hi: 'जलभराव से फाइटोफ्थोरा झुलसा बढ़ता है; निकास सुनिश्चित करें।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'BDN 711', type: 'Wilt/Sterility Mosaic Tolerant', durationDays: '150–160', traits: 'White seeded, suitable for light-medium soils' },
        { name: 'BSMR 736', type: 'Medium-Late Resistant', durationDays: '170–180', traits: 'Red seeded, wilt & sterility mosaic resistant' },
        { name: 'PKV Tara', type: 'Medium Duration', durationDays: '175–180', traits: 'PDKV Akola variety for Vidarbha/Marathwada' },
        { name: 'ICPL 87119 (Asha)', type: 'Medium-Late', durationDays: '165–175', traits: 'Dual disease resistant' }
      ],
      quantityPerAcre: { en: '4–5 kg/acre (sole crop); 1.5–2 kg/acre (intercrop)', mr: '४–५ किलो/एकर (सलग); १.५–२ किलो (आंतरपीक)', hi: '4–5 किग्रा/एकड़ (एकल); 1.5–2 किग्रा (अंतर-फसल)' },
      treatment: {
        en: 'Treat with Trichoderma (4 g/kg) and Rhizobium + PSB before sowing.',
        mr: 'ट्रायकोडर्मा (४ ग्रॅम/किलो) व रायझोबियम + पीएसबी बीजप्रक्रिया करा.',
        hi: 'बुवाई से पहले ट्राइकोडर्मा व राइजोबियम + PSB से बीजोपचार करें।'
      },
      spacing: { en: '90 × 20 cm or 120 × 30 cm (sole); row-intercrop 4:2 or 6:2', mr: '९० × २० सें.मी. किंवा १२० × ३० सें.मी. (सलग)', hi: '90 × 20 सेमी या 120 × 30 सेमी' },
      depth: { en: '4–5 cm', mr: '४–५ सें.मी.', hi: '4–5 सेमी' },
      germinationDays: { min: 5, max: 8, label: '5–8 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 600,
        maxInrPerAcre: 1000,
        packNote: { en: 'Indicative certified seed ~₹140–180/kg', mr: 'अंदाजे प्रमाणित बियाणे ~₹१४०–१८०/किलो', hi: 'अनुमानित प्रमाणित बीज ~₹140–180/किग्रा' },
        retailPrices: [
          { variety: 'BDN 711 / BSMR 736 (Certified)', packSize: '3 kg bag', approxPriceInr: 480, unit: '₹/3 kg bag', note: 'Indicative SAU/certified estimate' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'low',
      waterRequirementMm: '400–600 mm',
      waterLabel: { en: 'Low to Moderate (mostly Kharif rainfed; 1–2 irrigations at branching & pod fill double yield)', mr: 'कमी ते मध्यम (प्रामुख्याने पावसावर; फुलोरा व शेंगा भरताना १–२ पाळ्या फायदेशीर)', hi: 'कम से मध्यम (वर्षा आधारित; फूल व फली अवस्था में सिंचाई लाभदायक)' },
      irrigationMethods: { en: 'Rainfed / Protective Drip or Furrow', mr: 'जिरायती / संरक्षित ठिबक किंवा सरी सिंचन', hi: 'वर्षा आधारित / ड्रिप या नाली सिंचाई' },
      fertilizerRecommendation: {
        en: 'ICAR general basal dose: ~10 kg N, 20 kg P2O5, 10 kg K2O per acre + 8 kg Sulphur/acre where deficient. Adjust per Soil Health Card.',
        mr: 'ICAR शिफारस: पेरणीवेळी ~१० किलो नत्र, २० किलो स्फुरद, १० किलो पालाश प्रति एकर.',
        hi: 'ICAR दिशानिर्देश: बुवाई पर ~10 किग्रा N, 20 किग्रा P2O5, 10 किग्रा K2O/एकड़।'
      },
      organicOptions: { en: '2–3 tonnes FYM/acre + Rhizobium & PSB', mr: '२–३ टन शेणखत/एकर + रायझोबियम व पीएसबी', hi: '2–3 टन गोबर खाद/एकड़ + राइजोबियम व PSB' },
      importantNutrients: { en: 'Phosphorus, Sulphur, Zinc, Boron', mr: 'स्फुरद, गंधक, झिंक व बोरॉन', hi: 'फास्फोरस, सल्फर, जिंक व बोरॉन' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Fusarium Wilt & Sterility Mosaic', mr: 'मर रोग व वांझ रोग', hi: 'उकठा व बांझपन मोजेक' },
          symptoms: { en: 'Sudden wilting or bushy stunted plants with pale mosaic leaves and no pods.', mr: 'झाडे वाळणे किंवा झुडपासारखी वाढून शेंगा न लागणे.', hi: 'पौधों का सूखना या झाड़ीदार वृद्धि व फली न बनना।' },
          prevention: { en: 'Use dual-resistant varieties (BSMR 736, Asha) and intercrop with sorghum/soybean.', mr: 'दुहेरी प्रतिकारक वाण वापरा व पिकांची फेरपालट करा.', hi: 'दोहरी रोगरोधी किस्में बोएं व अंतर-फसल लें।' },
          management: { en: 'Uproot sterility-mosaic affected plants early to check mite vectors.', mr: 'वांध रोगग्रस्त झाडे वेळीच उपटून नष्ट करा.', hi: 'बांझपन प्रभावित पौधे तुरंत नष्ट करें।' }
        },
        {
          name: { en: 'Phytophthora Stem Blight', mr: 'फायटोप्थोरा खोड करपा', hi: 'फाइटोफ्थोरा तना झुलसा' },
          symptoms: { en: 'Brown sunken lesions girdling stem near soil surface after heavy rain.', mr: 'अतिपावसानंतर जमिनीलगत खोडावर काळे-तपकिरी चट्टे.', hi: 'भारी वर्षा के बाद जमीन के पास तने पर धब्बे।' },
          prevention: { en: 'Sow on ridges/BBF and maintain clear field drainage.', mr: 'गादीवाफ्यावर लागवड व निचरा चारी ठेवा.', hi: 'मेड़ पर बुवाई और जल निकास सुनिश्चित करें।' },
          management: { en: 'Consult KVK for protective drenching if waterlogging occurred.', mr: 'गरज भासल्यास केव्हीके सल्ल्याने उपाय करा.', hi: 'आवश्यकतानुसार KVK परामर्श लें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Pod Borer (Helicoverpa) & Maruca Webbing', mr: 'घाटे अळी व शेंगा पोखरणारी अळी', hi: 'फली छेदक व फली जाला कीट' },
          symptoms: { en: 'Webbed flowers/pods and bored holes in developing pods.', mr: 'फुले व शेंगा जाळीत गुंडाळणे व शेंगांना छिद्र.', hi: 'फूल व फलियां जाले में लिपटना और छेद दिखना।' },
          prevention: { en: 'Bird perches (20/acre), pheromone traps, and nipping at 45–50 DAS.', mr: 'पक्षी थांबे, कामगंध सापळे व निपिंग करा.', hi: 'पक्षी मचान व फेरोमोन ट्रैप लगाएं।' },
          management: { en: 'Spray neem extract (5%) or HaNPV at flowering; consult KVK for threshold sprays.', mr: 'फुलोऱ्यापासून ५% निंबोळी अर्क / HaNPV वापरा; जास्त प्रादुर्भावात केव्हीके सल्ला घ्या.', hi: 'फूल अवस्था में 5% नीम अर्क / HaNPV व KVK सलाह अपनाएं।' }
        },
        {
          name: { en: 'Pod Fly', mr: 'शेंगमाशी', hi: 'फली मक्खी' },
          symptoms: { en: 'Maggots damage seeds inside pods with tiny pinhead exit holes.', mr: 'शेंगेतील दाणे किडतात व लहान छिद्र दिसते.', hi: 'फली के अंदर दाने खराब होते हैं व छोटे छिद्र दिखते हैं।' },
          prevention: { en: 'Timely sowing and avoid staggered flowering.', mr: 'वेळेवर पेरणी करा.', hi: 'समय पर बुवाई करें।' },
          management: { en: 'Monitor late-maturing varieties closely and follow KVK spray schedule.', mr: 'मध्यम-उशिरा वाणांवर लक्ष ठेवून केव्हीके सल्ला घ्या.', hi: 'पछेती किस्मों की निगरानी कर KVK से सलाह लें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 140, max: 185, label: '140–185 days' },
      indicators: { en: '75–80% of pods turn dry brown and leaves begin shedding.', mr: '७५–८०% शेंगा तपकिरी होऊन वाळतात.', hi: '75–80% फलियां भूरी व सूखी हो जाती हैं।' },
      expectedYieldPerAcre: { en: '6–10 quintals/acre (sole crop)', mr: '६–१० क्विंटल/एकर (सलग पीक)', hi: '6–10 क्विंटल/एकड़ (एकल फसल)', minQuintal: 6, maxQuintal: 10 },
      storageInstructions: { en: 'Sun-dry clean grain to 9% moisture; store in airtight bins/bags.', mr: 'दाणे ९% ओलाव्यापर्यंत वाळवून हवाबंद साठवा.', hi: 'दानों को 9% नमी तक सुखाकर हवाबंद भंडारित करें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Karnataka', 'Madhya Pradesh', 'Uttar Pradesh', 'Gujarat', 'Telangana', 'Jharkhand', 'Odisha'],
      preferredIrrigation: ['rainfed', 'drip', 'sprinkler'],
      minFarmSizeRecommendedAcres: 0.5
    },
    sourceReference: 'ICAR-IIPR / VNMKV Parbhani / PDKV Akola'
  },

  {
    slug: 'green-gram',
    category: 'pulses',
    botanicalFamily: 'Fabaceae',
    image: '/assets/crops/green-gram.svg',
    names: { en: 'Green Gram (Moong)', mr: 'मूग', hi: 'मूंग (हरा चना)' },
    aliases: ['moong', 'mung', 'mug', 'vigna radiata', 'greengram'],
    scientificName: 'Vigna radiata',
    shortDescription: {
      en: 'Short-duration (60–75 days) Kharif and Summer pulse that improves soil fertility and offers quick cash return.',
      mr: 'अल्प मुदतीचे (६०–७५ दिवस) खरीप व उन्हाळी कडधान्य पीक; जमिनीची सुपीकता वाढवते.',
      hi: 'कम अवधि (60–75 दिन) की खरीफ व ग्रीष्म दलहनी फसल, जो मिट्टी की उर्वरा शक्ति बढ़ाती है।'
    },
    season: {
      seasons: ['Kharif', 'Zaid'],
      bestSowingMonths: { en: 'June–July (Kharif); Feb–March (Zaid/Summer)', mr: 'जून–जुलै (खरीप); फेब्रु–मार्च (उन्हाळी)', hi: 'जून–जुलाई (खरीफ); फरवरी–मार्च (गर्मी/जायद)' },
      temperatureC: { min: 25, max: 35, label: '25–35°C' },
      climate: { en: 'Warm weather with moderate moisture; dry weather during pod picking prevents sprouting.', mr: 'उबदार हवामान; शेंगा काढणीच्या वेळी कोरडे वातावरण उत्तम.', hi: 'गर्म मौसम; कटाई के समय सूखा मौसम आवश्यक।' },
      regionalVariations: {
        en: 'Maharashtra/Rajasthan grow Kharif Moong; North India & Gujarat also grow Summer Moong after wheat/mustard.',
        mr: 'महाराष्ट्रात खरीप व कोकण/पश्चिम भागात उन्हाळी मूग घेतला जातो.',
        hi: 'महाराष्ट्र व राजस्थान में खरीफ; उत्तर भारत में गेहूं के बाद ग्रीष्म मूंग लोकप्रिय।'
      }
    },
    soil: {
      suitableTypes: ['Black Soil', 'Medium Black', 'Alluvial Soil', 'Red Soil', 'Sandy Loam'],
      suitableTypesLabel: { en: 'Well-drained Loamy to Medium Black Soils', mr: 'चांगला निचरा होणारी मध्यम काळी व पोयट्याची जमीन', hi: 'अच्छी जल निकास वाली दोमट व मध्यम काली मिट्टी' },
      phMin: 6.2,
      phMax: 7.5,
      soilPreparation: {
        en: '1 light ploughing and 2 harrowings to prepare clean, level seedbed.',
        mr: '१ नांगरट व २ वखरण्या करून जमीन समतल करा.',
        hi: '1 हल्की जुताई व 2 हैरो से समतल खेत तैयार करें।'
      },
      drainage: {
        en: 'Avoid heavy water-retentive clay and salinity.',
        mr: 'पाणी साचणारी व क्षारयुक्त जमीन टाळा.',
        hi: 'जलभराव व क्षारीय मिट्टी से बचें।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'BM 2003-2', type: 'Kharif/Summer', durationDays: '65–70', traits: 'Bold shiny grain, powdery mildew tolerant' },
        { name: 'Phule Chetak (PM 707-5)', type: 'Kharif', durationDays: '65–70', traits: 'MPKV Rahuri high-yielding variety' },
        { name: 'Virat (IPM 205-7)', type: 'Summer Extra Early', durationDays: '52–58', traits: 'MYMV resistant, synchronous maturity' },
        { name: 'Kopargaon', type: 'Traditional Improved', durationDays: '60–65', traits: 'Widely grown in Maharashtra' }
      ],
      quantityPerAcre: { en: '6–8 kg/acre (Kharif); 8–10 kg/acre (Summer)', mr: '६–८ किलो/एकर (खरीप); ८–१० किलो (उन्हाळी)', hi: '6–8 किग्रा/एकड़ (खरीफ); 8–10 किग्रा (गर्मी)' },
      treatment: {
        en: 'Treat with Trichoderma (4 g/kg) and Rhizobium + PSB culture before sowing.',
        mr: 'पेरणीपूर्वी ट्रायकोडर्मा, रायझोबियम व पीएसबी बीजप्रक्रिया करा.',
        hi: 'बुवाई से पहले ट्राइकोडर्मा, राइजोबियम व PSB से बीजोपचार करें।'
      },
      spacing: { en: '30 × 10 cm', mr: '३० × १० सें.मी.', hi: '30 × 10 सेमी' },
      depth: { en: '3–4 cm', mr: '३–४ सें.मी.', hi: '3–4 सेमी' },
      germinationDays: { min: 3, max: 5, label: '3–5 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 900,
        maxInrPerAcre: 1450,
        packNote: { en: 'Indicative certified seed ~₹130–165/kg', mr: 'अंदाजे प्रमाणित बियाणे ~₹१३०–१६५/किलो', hi: 'अनुमानित प्रमाणित बीज ~₹130–165/किग्रा' },
        retailPrices: [
          { variety: 'BM 2003-2 / Virat (Certified)', packSize: '4 kg bag', approxPriceInr: 600, unit: '₹/4 kg bag', note: 'Indicative certified seed range' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'low',
      waterRequirementMm: '250–350 mm',
      waterLabel: { en: 'Low (250–350 mm; Summer crop needs 3–4 light irrigations)', mr: 'कमी (२५०–३५० मि.मी.; उन्हाळ्यात ३–४ हलक्या पाळ्या)', hi: 'कम (250–350 मिमी; गर्मी में 3–4 हल्की सिंचाई)' },
      irrigationMethods: { en: 'Rainfed (Kharif) / Sprinkler / Drip', mr: 'जिरायती (खरीप) / तुषार / ठिबक', hi: 'वर्षा आधारित / फव्वारा / ड्रिप' },
      fertilizerRecommendation: {
        en: 'ICAR basal guideline: ~8–10 kg N, 16–20 kg P2O5 per acre + 8 kg Sulphur/acre. Adjust per Soil Health Card.',
        mr: 'ICAR शिफारस: पेरणीवेळी ~८–१० किलो नत्र, १६–२० किलो स्फुरद व ८ किलो गंधक प्रति एकर.',
        hi: 'ICAR दिशानिर्देश: बुवाई पर ~8–10 किग्रा N, 16–20 किग्रा P2O5 व 8 किग्रा सल्फर/एकड़।'
      },
      organicOptions: { en: '2 tonnes FYM/acre + Rhizobium + PSB', mr: '२ टन शेणखत/एकर + रायझोबियम व पीएसबी', hi: '2 टन गोबर खाद/एकड़ + राइजोबियम व PSB' },
      importantNutrients: { en: 'Phosphorus, Sulphur, Zinc', mr: 'स्फुरद, गंधक व झिंक', hi: 'फास्फोरस, सल्फर व जिंक' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Yellow Mosaic Virus (MYMV)', mr: 'पिवळा मोझॅक विषाणू', hi: 'पीला मोजेक विषाणु (MYMV)' },
          symptoms: { en: 'Bright yellow patches alternating with green on leaves, stunted pods.', mr: 'पानांवर पिवळे व हिरवे ठिपके पडून वाढ खुंटते.', hi: 'पत्तियों पर चमकीले पीले धब्बे और फलियां छोटी रह जाती हैं।' },
          prevention: { en: 'Grow resistant varieties (Virat, BM 2003-2) and control whitefly vectors early.', mr: 'प्रतिकारक वाण निवडा व पांढऱ्या माशीवर नियंत्रण ठेवा.', hi: 'रोधी किस्में बोएं व सफेद मक्खी को नियंत्रित करें।' },
          management: { en: 'Uproot infected plants immediately and install yellow sticky traps (6–8/acre).', mr: 'रोगग्रस्त झाडे उपटा व पिवळे चिकट सापळे लावा.', hi: 'प्रभावित पौधे उखाड़ें व पीले चिपचिपे ट्रैप लगाएं।' }
        },
        {
          name: { en: 'Powdery Mildew', mr: 'भुरी रोग', hi: 'चूर्णिल आसिता (पाउडरी मिल्ड्यू)' },
          symptoms: { en: 'White talcum-like powdery coating on upper leaf surfaces during cool nights.', mr: 'पानांवर पांढऱ्या भुकटीसारखा थर दिसतो.', hi: 'पत्तियों की ऊपरी सतह पर सफेद पाउडर जैसी परत।' },
          prevention: { en: 'Timely sowing and tolerant varieties.', mr: 'वेळेवर पेरणी व सहनशील वाण.', hi: 'समय पर बुवाई व सहनशील किस्में।' },
          management: { en: 'Consult KVK for wettable sulphur / fungicide guidance at first sign.', mr: 'लक्षणे दिसताच केव्हीके सल्ल्याने पाण्यात मिसळणाऱ्या गंधकाचा वापर करा.', hi: 'शुरुआती लक्षण दिखने पर KVK सलाह लें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Whitefly & Thrips', mr: 'पांढरी माशी व फुलकिडे', hi: 'सफेद मक्खी व थ्रिप्स' },
          symptoms: { en: 'Suck sap from young shoots, spread MYMV, and cause flower drop.', mr: 'रस शोषून पिवळा मोझॅक पसरवतात व फुलगळ होते.', hi: 'रस चूसकर पीला मोजेक फैलाते हैं व फूल झड़ते हैं।' },
          prevention: { en: 'Yellow/blue sticky traps and border crops like maize.', mr: 'पिवळे/निळे चिकट सापळे व कडेला मका सापळा पीक.', hi: 'पीले/नीले चिपचिपे ट्रैप व मेड़ पर मक्का।' },
          management: { en: 'Spray 5% neem extract early; consult KVK if threshold exceeded.', mr: 'सुरुवातीला ५% निंबोळी अर्क फवारा.', hi: 'शुरुआत में 5% नीम अर्क छिड़कें।' }
        },
        {
          name: { en: 'Spotted Pod Borer (Maruca)', mr: 'शेंगा पोखरणारी अळी', hi: 'चित्तीदार फली छेदक' },
          symptoms: { en: 'Caterpillars web flowers/pods and feed inside.', mr: 'फुले व शेंगा गुंडाळून अळी खाते.', hi: 'सुंडी फूल और फलियों को जोड़कर खाती है।' },
          prevention: { en: 'Monitor at bud initiation stage.', mr: 'कळ्या येताच निरीक्षण करा.', hi: 'कलियां बनते समय निगरानी रखें।' },
          management: { en: 'Consult KVK for recommended biological/safe control.', mr: 'केव्हीके सल्ल्याने योग्य नियंत्रण करा.', hi: 'KVK सलाह अनुसार सुरक्षित प्रबंधन करें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 55, max: 75, label: '55–75 days' },
      indicators: { en: '80% of pods turn black/dark brown; pick synchronously or harvest at 85% maturity.', mr: '८०% शेंगा काळ्या-तपकिरी होतात तेव्हा तोडणी/कापणी करा.', hi: '80% फलियां काली-भूरी होने पर तुड़ाई/कटाई करें।' },
      expectedYieldPerAcre: { en: '3.5–6 quintals/acre', mr: '३.५–६ क्विंटल/एकर', hi: '3.5–6 क्विंटल/एकड़', minQuintal: 3.5, maxQuintal: 6 },
      storageInstructions: { en: 'Sun-dry clean seed to 8–9% moisture and store in airtight containers.', mr: '८–९% ओलाव्यापर्यंत वाळवून हवाबंद साठवा.', hi: '8–9% नमी तक सुखाकर एयरटाइट डब्बों में रखें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Rajasthan', 'Madhya Pradesh', 'Gujarat', 'Uttar Pradesh', 'Bihar', 'Andhra Pradesh', 'Odisha'],
      preferredIrrigation: ['rainfed', 'sprinkler', 'drip'],
      minFarmSizeRecommendedAcres: 0.5
    },
    sourceReference: 'ICAR-IIPR / MPKV Rahuri Package of Practices'
  },

  {
    slug: 'black-gram',
    category: 'pulses',
    botanicalFamily: 'Fabaceae',
    image: '/assets/crops/black-gram.svg',
    names: { en: 'Black Gram (Urad / Udid)', mr: 'उडीद', hi: 'उड़द (काला चना)' },
    aliases: ['urad', 'udid', 'udad', 'vigna mungo', 'blackgram'],
    scientificName: 'Vigna mungo',
    shortDescription: {
      en: 'High-protein Kharif and Summer pulse crop well suited for intercropping and moisture conservation.',
      mr: 'उच्च प्रथिनयुक्त खरीप व उन्हाळी कडधान्य; जमिनीची धूप थांबवण्यास व सुपीकता वाढवण्यास उपयुक्त.',
      hi: 'प्रोटीन से भरपूर खरीफ व ग्रीष्म दलहनी फसल, जो मिट्टी संरक्षण व उर्वरा बढ़ाती है।'
    },
    season: {
      seasons: ['Kharif', 'Zaid'],
      bestSowingMonths: { en: 'June–July (Kharif); Feb–March (Summer)', mr: 'जून–जुलै (खरीप); फेब्रु–मार्च (उन्हाळी)', hi: 'जून–जुलाई (खरीफ); फरवरी–मार्च (गर्मी)' },
      temperatureC: { min: 25, max: 35, label: '25–35°C' },
      climate: { en: 'Warm humid growing phase followed by bright dry weather at maturity.', mr: 'वाढीसाठी उबदार-दमट तर काढणीसाठी कोरडे हवामान.', hi: 'वृद्धि के लिए गर्म-आर्द्र और पकते समय शुष्क मौसम।' },
      regionalVariations: {
        en: 'Grown widely in Maharashtra (Latur, Buldhana, Jalgaon), MP, UP, and coastal Andhra/TN.',
        mr: 'लातूर, बुलढाणा, जळगाव व कोकण भागात प्रामुख्याने लागवड.',
        hi: 'महाराष्ट्र, मप्र, यूपी व दक्षिणी राज्यों में मुख्यतः उगाया जाता है।'
      }
    },
    soil: {
      suitableTypes: ['Black Soil', 'Medium Black', 'Alluvial Soil', 'Clay Loam'],
      suitableTypesLabel: { en: 'Well-drained Medium Black & Loamy Soils', mr: 'निचऱ्याची मध्यम काळी व पोयट्याची जमीन', hi: 'अच्छी जल निकास वाली काली व दोमट मिट्टी' },
      phMin: 6.0,
      phMax: 7.5,
      soilPreparation: {
        en: '1 ploughing and 2 harrowings for weed-free, friable seedbed.',
        mr: '१ नांगरट व २ कुळवण्या करून तणमुक्त वाफसा तयार करा.',
        hi: '1 जुताई व 2 हैरो चलाकर खरपतवार-मुक्त खेत तैयार करें।'
      },
      drainage: {
        en: 'Avoid waterlogged low-lying patches.',
        mr: 'पाणी साचणाऱ्या सखल जमिनीत टाळा.',
        hi: 'जलभराव वाली नीची जमीन से बचें।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'TAU-1', type: 'Kharif Improved', durationDays: '70–75', traits: 'Bold black seed, widely popular in Maharashtra' },
        { name: 'TPU-4', type: 'Kharif/Summer', durationDays: '70–75', traits: 'Medium bold, powdery mildew tolerant' },
        { name: 'PDKV Black Gold (AKUH 14-01)', type: 'Kharif', durationDays: '70–75', traits: 'High yield, MYMV tolerant' }
      ],
      quantityPerAcre: { en: '6–7 kg/acre (sole); 2–3 kg/acre (intercrop)', mr: '६–७ किलो/एकर (सलग); २–३ किलो (आंतरपीक)', hi: '6–7 किग्रा/एकड़ (एकल); 2–3 किग्रा (अंतर-फसल)' },
      treatment: {
        en: 'Treat with Trichoderma (4 g/kg) and Rhizobium + PSB culture prior to sowing.',
        mr: 'पेरणीपूर्वी ट्रायकोडर्मा, रायझोबियम व पीएसबी बीजप्रक्रिया करा.',
        hi: 'बुवाई से पहले ट्राइकोडर्मा, राइजोबियम व PSB उपचार करें।'
      },
      spacing: { en: '30 × 10 cm', mr: '३० × १० सें.मी.', hi: '30 × 10 सेमी' },
      depth: { en: '3–4 cm', mr: '३–४ सें.मी.', hi: '3–4 सेमी' },
      germinationDays: { min: 4, max: 6, label: '4–6 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 850,
        maxInrPerAcre: 1250,
        packNote: { en: 'Indicative certified seed ~₹130–160/kg', mr: 'अंदाजे प्रमाणित बियाणे ~₹१३०–१६०/किलो', hi: 'अनुमानित प्रमाणित बीज ~₹130–160/किग्रा' },
        retailPrices: [
          { variety: 'TAU-1 / TPU-4 (Certified)', packSize: '4 kg bag', approxPriceInr: 580, unit: '₹/4 kg bag', note: 'Indicative certified estimate' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'low',
      waterRequirementMm: '300–400 mm',
      waterLabel: { en: 'Low (300–400 mm; rainfed in Kharif, 3 light irrigations in Summer)', mr: 'कमी (३००–४०० मि.मी.; खरीप पावसावर)', hi: 'कम (300–400 मिमी; खरीफ में वर्षा आधारित)' },
      irrigationMethods: { en: 'Rainfed / Sprinkler / Furrow', mr: 'जिरायती / तुषार / सरी', hi: 'वर्षा आधारित / स्प्रिंकलर' },
      fertilizerRecommendation: {
        en: 'ICAR basal dose: ~8–10 kg N, 16–20 kg P2O5 per acre + 8 kg Sulphur/acre. Adjust per Soil Health Card.',
        mr: 'ICAR शिफारस: पेरणीवेळी ~८–१० किलो नत्र, १६–२० किलो स्फुरद व ८ किलो गंधक प्रति एकर.',
        hi: 'ICAR दिशानिर्देश: ~8–10 किग्रा N, 16–20 किग्रा P2O5 व 8 किग्रा सल्फर/एकड़ (बुवाई पर)।'
      },
      organicOptions: { en: '2 tonnes FYM/acre + Rhizobium + PSB', mr: '२ टन शेणखत/एकर + रायझोबियम + पीएसबी', hi: '2 टन गोबर खाद/एकड़ + राइजोबियम + PSB' },
      importantNutrients: { en: 'Phosphorus, Sulphur, Calcium', mr: 'स्फुरद, गंधक व कॅल्शियम', hi: 'फास्फोरस, सल्फर व कैल्शियम' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Yellow Mosaic Virus', mr: 'पिवळा मोझॅक', hi: 'पीला मोजेक' },
          symptoms: { en: 'Mottled yellow leaves and reduced pod setting.', mr: 'पानांवर पिवळे ठिपके पडून शेंगा कमी लागतात.', hi: 'पत्तियों पर पीले धब्बे व कम फलियां।' },
          prevention: { en: 'Resistant varieties and early whitefly control.', mr: 'प्रतिकारक वाण व पांढरी माशी नियंत्रण.', hi: 'रोधी किस्म व सफेद मक्खी नियंत्रण।' },
          management: { en: 'Rogue affected plants and install yellow sticky traps.', mr: 'रोगग्रस्त रोपे उपटून पिवळे सापळे लावा.', hi: 'रोगी पौधे निकालें व पीले ट्रैप लगाएं।' }
        },
        {
          name: { en: 'Cercospora Leaf Spot & Powdery Mildew', mr: 'पानांवरील ठिपके व भुरी', hi: 'पत्ती धब्बा व चूर्णिल आसिता' },
          symptoms: { en: 'Brown necrotic leaf spots or white powdery growth.', mr: 'तपकिरी ठिपके किंवा पांढरी पावडर.', hi: 'भूरे धब्बे या सफेद चूर्ण जैसी परत।' },
          prevention: { en: 'Crop rotation and clean cultivation.', mr: 'पीक फेरपालट व स्वच्छ शेती.', hi: 'फसल चक्र व साफ खेत।' },
          management: { en: 'Consult KVK at initial appearance.', mr: 'प्राथमिक लक्षणे दिसताच केव्हीके सल्ला घ्या.', hi: 'प्रारंभिक लक्षण पर KVK परामर्श लें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Hairy Caterpillar & Tobacco Caterpillar', mr: 'केसाळ अळी व पाने खाणारी अळी', hi: 'रोमिल इल्ली व तंबाकू इल्ली' },
          symptoms: { en: 'Gregarious young larvae skeletonize leaves rapidly.', mr: 'सुरुवातीला समूहाने पाने खाऊन जाळीदार करतात.', hi: 'छोटी सुंडियां समूह में पत्तियों को जालीदार बना देती हैं।' },
          prevention: { en: 'Deep ploughing and light/pheromone traps.', mr: 'खोल नांगरट व कामगंध सापळे.', hi: 'गहरी जुताई व फेरोमोन ट्रैप।' },
          management: { en: 'Hand-collect egg masses/early clusters; use neem or KVK-recommended biocontrol.', mr: 'अंडीपुंज हाताने गोळा करून नष्ट करा; निंबोळी अर्क वापरा.', hi: 'अंडों के गुच्छे हाथ से नष्ट करें व नीम अर्क छिड़कें।' }
        },
        {
          name: { en: 'Aphids & Whitefly', mr: 'मावा व पांढरी माशी', hi: 'माहू व सफेद मक्खी' },
          symptoms: { en: 'Curling of tender shoots and viral spread.', mr: 'कोवळे शेंडे वाकतात व विषाणू पसरतो.', hi: 'कोमल टहनियां मुड़ती हैं व वायरस फैलता है।' },
          prevention: { en: 'Sticky traps (6/acre) from week 2.', mr: 'दुसऱ्या आठवड्यापासून चिकट सापळे लावा.', hi: 'दूसरे सप्ताह से चिपचिपे ट्रैप लगाएं।' },
          management: { en: '5% neem extract or KVK guidance.', mr: '५% निंबोळी अर्क किंवा केव्हीके सल्ला.', hi: '5% नीम अर्क या KVK सलाह।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 65, max: 80, label: '65–80 days' },
      indicators: { en: '75–85% of pods turn black and dry.', mr: '७५–८५% शेंगा काळ्या पडतात व वाळतात.', hi: '75–85% फलियां काली होकर सूख जाती हैं।' },
      expectedYieldPerAcre: { en: '3.5–5.5 quintals/acre', mr: '३.५–५.५ क्विंटल/एकर', hi: '3.5–5.5 क्विंटल/एकड़', minQuintal: 3.5, maxQuintal: 5.5 },
      storageInstructions: { en: 'Dry to <9% moisture and store in airtight bins/bags.', mr: '९% पेक्षा कमी ओलाव्यापर्यंत वाळवून हवाबंद साठवा.', hi: '9% से कम नमी तक सुखाकर एयरटाइट भंडार में रखें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Madhya Pradesh', 'Uttar Pradesh', 'Rajasthan', 'Andhra Pradesh', 'Tamil Nadu', 'Odisha'],
      preferredIrrigation: ['rainfed', 'sprinkler', 'drip'],
      minFarmSizeRecommendedAcres: 0.5
    },
    sourceReference: 'ICAR-IIPR / PDKV Akola / MPKV Rahuri'
  },

  {
    slug: 'soybean',
    category: 'oilseeds',
    botanicalFamily: 'Fabaceae',
    image: '/assets/crops/soybean.svg',
    names: { en: 'Soybean', mr: 'सोयाबीन', hi: 'सोयाबीन' },
    aliases: ['soya', 'glycine max', 'js 335', 'phule sangam'],
    scientificName: 'Glycine max',
    shortDescription: {
      en: 'Leading Kharif oilseed and protein crop across Central and Western India; thrives on well-drained black soils.',
      mr: 'मध्य व पश्चिम भारतातील प्रमुख खरीप तेलबिया आणि प्रथिनयुक्त पीक.',
      hi: 'मध्य एवं पश्चिम भारत की प्रमुख खरीफ तिलहन और प्रोटीन फसल।'
    },
    season: {
      seasons: ['Kharif'],
      bestSowingMonths: { en: 'Mid-June to 1st week of July (after 75–100 mm rain)', mr: '१५ जून ते ७ जुलै (७५–१०० मि.मी. पावसानंतर)', hi: 'मध्य जून से जुलाई प्रथम सप्ताह (75–100 मिमी वर्षा के बाद)' },
      temperatureC: { min: 22, max: 32, label: '22–32°C' },
      climate: { en: 'Warm, moist monsoon climate with good sunshine during pod filling.', mr: 'उबदार व पावसाळी हवामान; शेंगा भरताना स्वच्छ सूर्यप्रकाश उत्तम.', hi: 'गर्म-आर्द्र मानसून मौसम; फली भरते समय धूप उपयुक्त।' },
      regionalVariations: {
        en: 'Madhya Pradesh & Maharashtra (Marathwada/Vidarbha/Western MH) produce >80% of India’s soybean.',
        mr: 'मराठवाडा, विदर्भ व पश्चिम महाराष्ट्रात (सांगली/कोल्हापूर/सातारा) मुख्य पीक.',
        hi: 'मध्य प्रदेश और महाराष्ट्र भारत के प्रमुख सोयाबीन उत्पादक क्षेत्र हैं।'
      }
    },
    soil: {
      suitableTypes: ['Black Soil', 'Medium Black', 'Alluvial Soil', 'Clay Loam'],
      suitableTypesLabel: { en: 'Well-drained Medium to Deep Black Loamy Soils', mr: 'उत्तम निचऱ्याची मध्यम ते भारी काळी कसदार जमीन', hi: 'अच्छी जल निकास वाली मध्यम से गहरी काली दोमट मिट्टी' },
      phMin: 6.0,
      phMax: 7.0,
      soilPreparation: {
        en: 'Broad Bed Furrow (BBF) system recommended by ICAR-IISR to avoid both drought stress and waterlogging.',
        mr: 'ICAR शिफारशीनुसार बीबीएफ (रुंद वरंबा सरी) पद्धतीने पेरणी केल्यास पाणी साचणे व कोरड्या ताणापासून बचाव होतो.',
        hi: 'ICAR-IISR द्वारा अनुशंसित चौड़ी मेड़ नाली (BBF) प्रणाली जलभराव व सूखे दोनों से बचाती है।'
      },
      drainage: {
        en: 'Critical; standing water causes root rot and chlorosis.',
        mr: 'पाण्याचा निचरा अत्यावश्यक; पाणी साचल्यास पिवळेपणा व मूळकूज होते.',
        hi: 'जल निकास अत्यंत आवश्यक; जलभराव से जड़ सड़न होती है।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'JS 335', type: 'Popular Standard', durationDays: '95–100', traits: 'Wide adaptability, purple flowers' },
        { name: 'KDS 726 (Phule Sangam)', type: 'High Yield Rust-Tolerant', durationDays: '100–105', traits: 'MPKV Rahuri variety for Western/Central MH' },
        { name: 'JS 95-60', type: 'Extra Early', durationDays: '82–88', traits: 'Escapes late-season drought' },
        { name: 'MAUS 158 / JS 20-34', type: 'Short-Medium', durationDays: '90–98', traits: 'Good mechanical harvest suitability' }
      ],
      quantityPerAcre: { en: '24–30 kg/acre (depending on seed test weight; check germination >70%)', mr: '२४–३० किलो/एकर (बियाण्यांची उगवण क्षमता >७०% तपासा)', hi: '24–30 किग्रा/एकड़ (अंकुरण >70% जांचें)' },
      treatment: {
        en: 'Handle seeds gently! Treat with Trichoderma/bio-fungicide, then Rhizobium japonicum + PSB slurry in shade just before sowing.',
        mr: 'सोयाबीन बियाणे नाजूक असल्याने हलक्या हाताने ट्रायकोडर्मा आणि नंतर रायझोबियम + पीएसबी प्रक्रिया करा.',
        hi: 'बीज कोमल होते हैं—हल्के हाथ से ट्राइकोडर्मा व राइजोबियम + PSB उपचार करें।'
      },
      spacing: { en: '45 × 5–7 cm (or 30 × 10 cm for early JS 95-60)', mr: '४५ × ५–७ सें.मी. (लवकर येणाऱ्या वाणासाठी ३० × १० सें.मी.)', hi: '45 × 5–7 सेमी' },
      depth: { en: '3–4 cm (never >5 cm or emergence fails)', mr: '३–४ सें.मी. (५ सें.मी. पेक्षा खोल पेरू नका)', hi: '3–4 सेमी (5 सेमी से अधिक गहरा न बोएं)' },
      germinationDays: { min: 4, max: 6, label: '4–6 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 2400,
        maxInrPerAcre: 3600,
        packNote: { en: 'Indicative certified seed ~₹95–120/kg (30 kg bag ~₹2,850–3,600)', mr: 'अंदाजे प्रमाणित बियाणे ~₹९५–१२०/किलो (३० किलो बॅग)', hi: 'अनुमानित प्रमाणित बीज ~₹95–120/किग्रा (30 किग्रा बैग)' },
        retailPrices: [
          { variety: 'JS 335 / Phule Sangam (Certified)', packSize: '30 kg bag', approxPriceInr: 3100, unit: '₹/30 kg bag', note: 'Indicative state seed corporation range' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'moderate',
      waterRequirementMm: '450–650 mm',
      waterLabel: { en: 'Moderate (450–650 mm; protective irrigation at flowering/pod fill if dry spell >15 days)', mr: 'मध्यम (४५०–६५० मि.मी.; फुलोरा/शेंगा भरताना खंड पडल्यास पाणी द्या)', hi: 'मध्यम (450–650 मिमी; फूल व फली भरते समय सूखे में सिंचाई)' },
      irrigationMethods: { en: 'Rainfed (BBF) / Sprinkler / Drip', mr: 'जिरायती (बीबीएफ) / तुषार सिंचन', hi: 'वर्षा आधारित (BBF) / स्प्रिंकलर' },
      fertilizerRecommendation: {
        en: 'ICAR-IISR basal guideline: ~10–12 kg N, 24 kg P2O5, 16 kg K2O, 8–10 kg Sulphur per acre at sowing. Adjust per Soil Health Card.',
        mr: 'ICAR शिफारस: पेरणीवेळी ~१०–१२ किलो नत्र, २४ किलो स्फुरद, १६ किलो पालाश व ८–१० किलो गंधक प्रति एकर.',
        hi: 'ICAR-IISR दिशानिर्देश: बुवाई पर ~10–12 किग्रा N, 24 किग्रा P2O5, 16 किग्रा K2O व 8–10 किग्रा सल्फर/एकड़।'
      },
      organicOptions: { en: '2–3 tonnes FYM/acre + Rhizobium japonicum + PSB + Sulphur', mr: '२–३ टन शेणखत/एकर + रायझोबियम + पीएसबी', hi: '2–3 टन गोबर खाद/एकड़ + राइजोबियम + PSB' },
      importantNutrients: { en: 'Phosphorus, Sulphur, Potassium, Boron, Zinc', mr: 'स्फुरद, गंधक, पालाश, बोरॉन', hi: 'फास्फोरस, सल्फर, पोटाश, बोरॉन' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Soybean Rust (Phakopsora)', mr: 'सोयाबीन तांबेरा', hi: 'सोयाबीन रतुआ' },
          symptoms: { en: 'Tiny tan-brown pustules on leaf undersides causing premature defoliation.', mr: 'पानांच्या खालच्या बाजूला तपकिरी पुरळ पडून पानगळ होते.', hi: 'पत्तियों के नीचे छोटे भूरे दाने और समय से पहले पत्ते झड़ना।' },
          prevention: { en: 'Grow rust-tolerant varieties (KDS 726/Phule Sangam) and timely sowing.', mr: 'तांबेरा सहनशील वाण (फुले संगम) वापरा.', hi: 'रतुआ सहनशील किस्में बोएं।' },
          management: { en: 'Consult KVK immediately when lower-leaf pustules appear during flowering.', mr: 'फुलोऱ्यात लक्षणे दिसल्यास केव्हीके सल्ल्याने उपाय करा.', hi: 'फूल आने पर लक्षण दिखते ही KVK सलाह लें।' }
        },
        {
          name: { en: 'Yellow Mosaic & Collar Rot', mr: 'पिवळा मोझॅक व कॉलर रॉट', hi: 'पीला मोजेक व कॉलर सड़न' },
          symptoms: { en: 'Yellow mottling on leaves or rotting at soil line in wet weather.', mr: 'पानांवर पिवळे डाग किंवा जमिनीलगत खोड कुजणे.', hi: 'पत्तियों पर पीले धब्बे या जमीन के पास तना सड़ना।' },
          prevention: { en: 'BBF planting, Trichoderma seed treatment, and whitefly traps.', mr: 'बीबीएफ पेरणी, ट्रायकोडर्मा प्रक्रिया व पिवळे सापळे.', hi: 'BBF बुवाई, ट्राइकोडर्मा उपचार व पीले ट्रैप।' },
          management: { en: 'Uproot mosaic plants early and avoid over-irrigation.', mr: 'सुरुवातीलाच रोगट रोपे काढून टाका.', hi: 'संक्रमित पौधे शुरुआती अवस्था में निकालें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Girdle Beetle (Chakri Bhunga)', mr: 'चक्री भुंगा', hi: 'गर्डल बीटल (चक्र भृंग)' },
          symptoms: { en: 'Two parallel ring cuts on stem/petiole causing upper leaf/plant to droop.', mr: 'खोडावर किंवा देठावर दोन समांतर काप पडून वरचा भाग वाळतो.', hi: 'तने पर दो समानांतर कट बनने से ऊपरी भाग मुरझाकर झुक जाता है।' },
          prevention: { en: 'Deep summer ploughing and timely weeding.', mr: 'उन्हाळी खोल नांगरट व वेळेवर तण नियंत्रण.', hi: 'गहरी जुताई व समय पर निराई।' },
          management: { en: 'Collect and destroy girdled shoots immediately; consult KVK if >5% plants affected.', mr: 'कापलेले शेंडे त्वरित तोडून नष्ट करा; जास्त प्रादुर्भावात केव्हीके सल्ला घ्या.', hi: 'कटे हुए सिरे तुरंत तोड़कर नष्ट करें व KVK सलाह लें।' }
        },
        {
          name: { en: 'Spodoptera & Semilooper Caterpillars', mr: 'पाने खाणारी अळी व उंट अळी', hi: 'स्पोडोप्टेरा व सेमीलूपर इल्ली' },
          symptoms: { en: 'Defoliation of leaves and nibbling of young pods.', mr: 'पाने वेगाने खाऊन चाळणीसारखी होतात.', hi: 'सुंडियां पत्तियों और नई फलियों को खा जाती हैं।' },
          prevention: { en: 'Install 4–5 pheromone traps and 15 bird perches per acre.', mr: 'कामगंध सापळे (४–५/एकर) व पक्षी थांबे लावा.', hi: 'फेरोमोन ट्रैप व पक्षी मचान लगाएं।' },
          management: { en: 'Use neem extract (5%) or Bacillus thuringiensis (Bt) early; consult KVK above ETL.', mr: 'लहान अळीवर निंबोळी अर्क / बीटी (Bt) वापरा; केव्हीके सल्ल्याने उपाय करा.', hi: 'छोटी इल्ली पर नीम अर्क या Bt का उपयोग करें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 85, max: 110, label: '85–110 days' },
      indicators: { en: '90–95% of pods turn yellow-brown and leaves drop naturally; seeds rattle inside pods.', mr: '९०–९५% शेंगा पिवळट-तपकिरी होऊन पाने गळतात.', hi: '90–95% फलियां पीली-भूरी हो जाती हैं और पत्तियां झड़ जाती हैं।' },
      expectedYieldPerAcre: { en: '7–12 quintals/acre', mr: '७–१२ क्विंटल/एकर', hi: '7–12 क्विंटल/एकड़', minQuintal: 7, maxQuintal: 12 },
      storageInstructions: { en: 'Thresh gently at 12–13% moisture (avoid seed coat cracking), then dry to 10% for storage.', mr: '१२–१३% ओलाव्यावर हळुवार मळणी करून १०% ओलाव्यापर्यंत वाळवून साठवा.', hi: '12–13% नमी पर हल्की मड़ाई कर 10% नमी तक सुखाकर भंडारित करें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Madhya Pradesh', 'Rajasthan', 'Karnataka', 'Telangana', 'Gujarat'],
      preferredIrrigation: ['rainfed', 'sprinkler', 'drip'],
      minFarmSizeRecommendedAcres: 0.5
    },
    sourceReference: 'ICAR-IISR Indore / MPKV Rahuri Soybean Package'
  },

  {
    slug: 'groundnut',
    category: 'oilseeds',
    botanicalFamily: 'Fabaceae',
    image: '/assets/crops/groundnut.svg',
    names: { en: 'Groundnut (Peanut)', mr: 'भुईमूग', hi: 'मूंगफली' },
    aliases: ['peanut', 'bhuimug', 'mungfali', 'arachis', 'singdana'],
    scientificName: 'Arachis hypogaea',
    shortDescription: {
      en: 'High-value oilseed legume grown in Kharif and Summer in friable, calcium-rich light to medium soils.',
      mr: 'तेल व खाण्यासाठी खरीप आणि उन्हाळी हंगामात भुसभुशीत जमिनीत घेण्यात येणारे प्रमुख तेलबिया पीक.',
      hi: 'खरीफ और गर्मी में भुरभुरी मिट्टी में उगाई जाने वाली प्रमुख तिलहन फसल।'
    },
    season: {
      seasons: ['Kharif', 'Zaid'],
      bestSowingMonths: { en: 'June–July (Kharif); Jan–Feb (Summer irrigated)', mr: 'जून–जुलै (खरीप); जाने–फेब्रु (उन्हाळी)', hi: 'जून–जुलाई (खरीफ); जनवरी–फरवरी (गर्मी)' },
      temperatureC: { min: 22, max: 33, label: '22–33°C' },
      climate: { en: 'Warm, sunny climate; bright sunshine during pegging and pod development boosts oil %.', mr: 'उबदार व सूर्यप्रकाशित हवामान; आऱ्या जमिनीत जाताना ओलावा हवा.', hi: 'गर्म एवं धूप वाला मौसम; सुइयां मिट्टी में जाते समय नमी जरूरी।' },
      regionalVariations: {
        en: 'Gujarat, Rajasthan, AP, Tamil Nadu, and Maharashtra (Western MH/Konkan Summer & Kharif).',
        mr: 'पश्चिम महाराष्ट्र, धुळे व कोकणात खरीप व उन्हाळी भुईमूग मोठ्या प्रमाणावर घेतला जातो.',
        hi: 'गुजरात, राजस्थान, आंध्र, तमिलनाडु और महाराष्ट्र प्रमुख उत्पादक हैं।'
      }
    },
    soil: {
      suitableTypes: ['Sandy Loam', 'Red Soil', 'Alluvial Soil', 'Medium Black'],
      suitableTypesLabel: { en: 'Well-drained Sandy Loam, Red & Friable Medium Soils', mr: 'भुसभुशीत वाळूमिश्रित पोयट्याची, तांबडी व मध्यम जमीन', hi: 'भुरभुरी बलुई दोमट, लाल व हल्की मध्यम मिट्टी' },
      phMin: 6.0,
      phMax: 7.5,
      soilPreparation: {
        en: 'Fine, loose tilth up to 15 cm depth is essential so pegs penetrate easily.',
        mr: 'आऱ्या (पेग्स) जमिनीत सहज जाण्यासाठी वरची १५ सें.मी. माती अत्यंत भुसभुशीत ठेवा.',
        hi: 'सुइयों के मिट्टी में आसानी से जाने हेतु ऊपरी 15 सेमी मिट्टी भुरभुरी बनाएं।'
      },
      drainage: {
        en: 'Heavy sticky clay cracks and hinders pod digging; ensure good drainage.',
        mr: 'अति चिकट जमीन टाळा व निचरा राखा.',
        hi: 'कठोर चिकनी मिट्टी से बचें व उचित जल निकास रखें।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'TAG 24', type: 'Bunch (Spanish)', durationDays: '100–105', traits: 'Compact, high harvest index (Kharif/Summer)' },
        { name: 'Phule Unnati (RHRG 6083)', type: 'Bunch', durationDays: '115–120', traits: 'MPKV Rahuri high-yielding Summer/Kharif variety' },
        { name: 'TG 26 / JL 501', type: 'Bunch', durationDays: '95–105', traits: 'Early maturing, bold kernels' }
      ],
      quantityPerAcre: { en: '40–45 kg kernels/acre (bunch); 35 kg/acre (spreading)', mr: '४०–४५ किलो दाणे/एकर (उपटे वाण)', hi: '40–45 किग्रा दाने/एकड़ (गुच्छेदार किस्में)' },
      treatment: {
        en: 'Shell pods only 4–5 days before sowing. Treat kernels gently with Trichoderma + Rhizobium + PSB.',
        mr: 'पेरणीपूर्वी ४–५ दिवस आधी शेंगा फोडा; हलक्या हाताने ट्रायकोडर्मा व रायझोबियम लावा.',
        hi: 'बुवाई से 4–5 दिन पहले फली तोड़ें; हल्के हाथ से ट्राइकोडर्मा व राइजोबियम उपचार करें।'
      },
      spacing: { en: '30 × 10 cm (Kharif/Summer bunch)', mr: '३० × १० सें.मी.', hi: '30 × 10 सेमी' },
      depth: { en: '4–5 cm', mr: '४–५ सें.मी.', hi: '4–5 सेमी' },
      germinationDays: { min: 5, max: 8, label: '5–8 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 4800,
        maxInrPerAcre: 6500,
        packNote: { en: 'Indicative certified groundnut pods/kernels equivalent ~₹120–150/kg kernels', mr: 'अंदाजे प्रमाणित बियाणे दाणे ~₹१२०–१५०/किलो', hi: 'अनुमानित प्रमाणित बीज दाने ~₹120–150/किग्रा' },
        retailPrices: [
          { variety: 'TAG 24 / JL 501 Pods/Kernels', packSize: '30 kg pods bag', approxPriceInr: 3200, unit: '₹/30 kg pods', note: 'Indicative SAU/certified estimate (~20 kg kernels)' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'moderate',
      waterRequirementMm: '450–600 mm',
      waterLabel: { en: 'Moderate (450–600 mm; critical at flowering, pegging & pod filling)', mr: 'मध्यम (४५०–६०० मि.मी.; आऱ्या सुटताना व शेंगा भरताना ओलावा गरजेचा)', hi: 'मध्यम (450–600 मिमी; सुइयां निकलते व फली भरते समय जरूरी)' },
      irrigationMethods: { en: 'Sprinkler / Drip / Check basin', mr: 'तुषार / ठिबक / वाफा पद्धत', hi: 'स्प्रिंकलर / ड्रिप / क्यारी सिंचाई' },
      fertilizerRecommendation: {
        en: 'ICAR basal guideline: ~10 kg N, 20 kg P2O5, 10 kg K2O + 100–200 kg Gypsum/acre at pegging (30–35 DAS) for Calcium & Sulphur. Adjust per Soil Health Card.',
        mr: 'ICAR शिफारस: ~१० किलो नत्र, २० किलो स्फुरद, १० किलो पालाश/एकर + आऱ्या सुटताना (३०–३५ दिवसांनी) १००–२०० किलो जिप्सम.',
        hi: 'ICAR दिशानिर्देश: ~10 किग्रा N, 20 किग्रा P2O5, 10 किग्रा K2O/एकड़ + 30–35 दिन पर 100–200 किग्रा जिप्सम।'
      },
      organicOptions: { en: '4 tonnes FYM/acre + Gypsum + Rhizobium & PSB', mr: '४ टन शेणखत/एकर + जिप्सम + रायझोबियम', hi: '4 टन गोबर खाद/एकड़ + जिप्सम + राइजोबियम' },
      importantNutrients: { en: 'Calcium (for pod filling), Sulphur, Phosphorus, Boron', mr: 'कॅल्शियम (शेंगा भरण्यासाठी), गंधक, स्फुरद, बोरॉन', hi: 'कैल्शियम (दाने भरने हेतु), सल्फर, फास्फोरस, बोरॉन' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Tikka Leaf Spot (Early & Late)', mr: 'टिक्का रोग', hi: 'टिक्का पत्ती धब्बा' },
          symptoms: { en: 'Circular dark brown/black spots with yellow halos causing leaf drop.', mr: 'पानांवर काळे-तपकिरी गोल ठिपके व पिवळे वलय.', hi: 'पत्तियों पर गहरे भूरे-काले गोल धब्बे और पीला घेरा।' },
          prevention: { en: 'Crop rotation with cereals and tolerant varieties.', mr: 'तृणधान्य पिकासोबत फेरपालट करा.', hi: 'अनाज फसलों के साथ फसल चक्र अपनाएं।' },
          management: { en: 'Consult KVK for protective fungicide spray around 35–45 DAS if spots appear.', mr: 'लक्षणे दिसताच केव्हीके सल्ल्याने नियंत्रण करा.', hi: 'लक्षण दिखने पर KVK सलाह अनुसार नियंत्रण करें।' }
        },
        {
          name: { en: 'Collar Rot / Stem Rot', mr: 'खोड व बुंधा कुजणे', hi: 'कॉलर सड़न / तना सड़न' },
          symptoms: { en: 'White mycelial growth at stem base with mustard-seed-like sclerotia.', mr: 'बुंध्याजवळ पांढरी बुरशी व मोहरीसारखे दाणे.', hi: 'तने के आधार पर सफेद फफूंद व राई जैसे दाने।' },
          prevention: { en: 'Trichoderma seed & soil enrichment; avoid burying crop residue near collar.', mr: 'ट्रायकोडर्मा बीजप्रक्रिया व जमिनीत वापर करा.', hi: 'ट्राइकोडर्मा से बीज व भूमि उपचार करें।' },
          management: { en: 'Avoid excessive moisture and rogue infected clumps.', mr: 'जास्त ओलावा टाळा व रोगट झाडे काढा.', hi: 'अधिक नमी से बचें व संक्रमित पौधे निकालें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Leaf Miner & Thrips', mr: 'पाने पोखरणारी अळी व फुलकिडे', hi: 'लीफ माइनर व थ्रिप्स' },
          symptoms: { en: 'Blotched/folded leaves and curled young leaflets (bud necrosis risk).', mr: 'पानांवर पांढरट चट्टे व पाने गुंडाळली जातात.', hi: 'पत्तियों पर सफेद सुरंगें और कोमल पत्ते मुड़ना।' },
          prevention: { en: 'Intercrop with bajra/sorghum (4:1) and place sticky traps.', mr: 'बाजरी/ज्वारी आंतरपीक व चिकट सापळे लावा.', hi: 'बाजरा/ज्वार अंतर-फसल व चिपचिपे ट्रैप लगाएं।' },
          management: { en: 'Apply 5% neem extract early; consult KVK if severe.', mr: '५% निंबोळी अर्क किंवा केव्हीके मार्गदर्शन घ्या.', hi: '5% नीम अर्क या KVK सलाह लें।' }
        },
        {
          name: { en: 'White Grub', mr: 'हुमणी अळी', hi: 'सफेद लट' },
          symptoms: { en: 'Patches of plants wilt suddenly as roots and pods are eaten.', mr: 'मुळे व शेंगा कुरतडल्याने झाडे वाळतात.', hi: 'जड़ें व फलियां कटने से पौधे सूख जाते हैं।' },
          prevention: { en: 'Light traps for adult beetles at monsoon onset.', mr: 'पावसाच्या सुरुवातीला भुंगेरे पकडण्यासाठी प्रकाश सापळे.', hi: 'मानसून शुरुआत में प्रकाश प्रपंच लगाएं।' },
          management: { en: 'Bio-control with Metarhizium or KVK-guided soil application.', mr: 'मेटारायझियम किंवा केव्हीके सल्ल्याने उपाय करा.', hi: 'मेटाराइजियम या KVK परामर्श से उपचार करें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 95, max: 120, label: '95–120 days' },
      indicators: { en: 'Lower leaves yellow and drop; inner pod shell turns dark brown/black with prominent veins.', mr: 'खालची पाने पिवळी पडून गळतात व शेंगेच्या आतील साल काळसर होते.', hi: 'निचली पत्तियां पीली पड़कर झड़ती हैं और फली का भीतरी भाग गहरा भूरा हो जाता है।' },
      expectedYieldPerAcre: { en: '7–10 quintals/acre (Kharif); 11–15 quintals/acre (Summer)', mr: '७–१० क्विंटल/एकर (खरीप); ११–१५ क्विंटल (उन्हाळी)', hi: '7–10 क्विंटल/एकड़ (खरीफ); 11–15 क्विंटल (गर्मी)', minQuintal: 7, maxQuintal: 15 },
      storageInstructions: { en: 'Dry pods quickly to <8% moisture (prevents aflatoxin mold) and store in dry, airy bags.', mr: 'शेंगा ८% पेक्षा कमी ओलाव्यापर्यंत वाळवा (अफ्लाटॉक्सिन बुरशी टाळण्यासाठी) व कोरड्या जागी साठवा.', hi: 'फलियों को 8% से कम नमी तक सुखाएं (एफ्लाटॉक्सिन से बचाव) व सूखी जगह रखें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Gujarat', 'Rajasthan', 'Maharashtra', 'Andhra Pradesh', 'Tamil Nadu', 'Karnataka', 'Madhya Pradesh'],
      preferredIrrigation: ['sprinkler', 'drip', 'rainfed'],
      minFarmSizeRecommendedAcres: 0.5
    },
    sourceReference: 'ICAR-DGR Junagadh / MPKV Rahuri Groundnut Guide'
  },

  {
    slug: 'sunflower',
    category: 'oilseeds',
    botanicalFamily: 'Asteraceae',
    image: '/assets/crops/sunflower.svg',
    names: { en: 'Sunflower', mr: 'सूर्यफूल', hi: 'सूरजमुखी' },
    aliases: ['suryaphool', 'surajmukhi', 'helianthus'],
    scientificName: 'Helianthus annuus',
    shortDescription: {
      en: 'Photo-insensitive oilseed crop adaptable to Kharif, Rabi, and Summer seasons.',
      mr: 'तिन्ही हंगामात घेता येणारे व ४०–४२% तेल देणारे प्रमुख तेलबिया पीक.',
      hi: 'खरीफ, रबी और गर्मी तीनों मौसमों में उगाई जाने वाली प्रमुख तिलहन फसल।'
    },
    season: {
      seasons: ['Kharif', 'Rabi', 'Zaid'],
      bestSowingMonths: { en: 'June–July (Kharif); Oct–Nov (Rabi); Jan–Feb (Spring)', mr: 'जून–जुलै (खरीप); ऑक्टो–नोव्हें (रब्बी); जाने–फेब्रु (उन्हाळी)', hi: 'जून–जुलाई; अक्तूबर–नवंबर; जनवरी–फरवरी' },
      temperatureC: { min: 18, max: 32, label: '18–32°C' },
      climate: { en: 'Moderate climate; bright sunny days during flowering aid bee pollination and seed set.', mr: 'समशीतोष्ण व उबदार हवामान; फुलोऱ्यात मधमाश्यांमुळे परागीभवन चांगले होते.', hi: 'सौम्य व धूप वाला मौसम; फूल अवस्था में मधुमक्खियों से अच्छा परागण होता है।' },
      regionalVariations: {
        en: 'Karnataka, Maharashtra (Marathwada), AP, and Punjab/Haryana (Spring) grow sunflower hybrids.',
        mr: 'मराठवाडा व पश्चिम महाराष्ट्रात रब्बी व उन्हाळी सूर्यफूल लोकप्रिय.',
        hi: 'कर्नाटक, महाराष्ट्र, आंध्र प्रदेश और पंजाब में मुख्यतः उगाया जाता है।'
      }
    },
    soil: {
      suitableTypes: ['Black Soil', 'Medium Black', 'Alluvial Soil', 'Red Soil'],
      suitableTypesLabel: { en: 'Deep Well-drained Black & Loamy Soils', mr: 'खोल, मध्यम काळी व निचऱ्याची जमीन', hi: 'गहरी, अच्छी जल निकास वाली काली व दोमट मिट्टी' },
      phMin: 6.5,
      phMax: 8.0,
      soilPreparation: {
        en: '1 ploughing + 2 harrowings; form ridges and furrows at 60 cm.',
        mr: '१ नांगरट व २ कुळवण्या करून ६० सें.मी. सऱ्या पाडा.',
        hi: '1 जुताई व 2 हैरो चलाकर 60 सेमी की मेड़ें बनाएं।'
      },
      drainage: {
        en: 'Sensitive to standing water; keep field well drained.',
        mr: 'पाणी साचण्यास संवेदनशील; निचरा राखा.',
        hi: 'जलभराव से बचें; उचित जल निकास आवश्यक।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'KBSH-44', type: 'Hybrid', durationDays: '95–100', traits: 'High seed & oil yield, downy mildew tolerant' },
        { name: 'Phule Bhaskar (SS-0808)', type: 'OPV', durationDays: '90–95', traits: 'MPKV Rahuri variety for Maharashtra' },
        { name: 'DRSH-1', type: 'Hybrid', durationDays: '95–100', traits: 'ICAR-IIOR high oil hybrid' }
      ],
      quantityPerAcre: { en: '2–2.5 kg/acre (hybrids); 3–3.5 kg/acre (OPV)', mr: '२–२.५ किलो/एकर (संकरित); ३–३.५ किलो (सुधारित)', hi: '2–2.5 किग्रा/एकड़ (संकर); 3–3.5 किग्रा (उन्नत)' },
      treatment: {
        en: 'Treat seed with Trichoderma (4 g/kg) or KVK-advised systemic fungicide against downy mildew and collar rot.',
        mr: 'केवडा व बुंधा कुजणे टाळण्यासाठी केव्हीके सल्ल्याने बीजप्रक्रिया करा.',
        hi: 'तुलासिता व जड़ सड़न से बचाव हेतु KVK सलाह से बीजोपचार करें।'
      },
      spacing: { en: '60 × 30 cm (hybrids); 45 × 30 cm (OPV)', mr: '६० × ३० सें.मी. (संकरित); ४५ × ३० सें.मी.', hi: '60 × 30 सेमी (संकर); 45 × 30 सेमी' },
      depth: { en: '3–4 cm', mr: '३–४ सें.मी.', hi: '3–4 सेमी' },
      germinationDays: { min: 5, max: 7, label: '5–7 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 1100,
        maxInrPerAcre: 1900,
        packNote: { en: 'Indicative hybrid seed ~₹500–750/kg (2 kg pack ~₹1,000–1,500)', mr: 'अंदाजे संकरित बियाणे ~₹५००–७५०/किलो', hi: 'अनुमानित संकर बीज ~₹500–750/किग्रा' },
        retailPrices: [
          { variety: 'KBSH-44 / Hybrid Sunflower', packSize: '2 kg pack', approxPriceInr: 1350, unit: '₹/2 kg pack', note: 'Indicative retail hybrid range' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'moderate',
      waterRequirementMm: '400–550 mm',
      waterLabel: { en: 'Moderate (400–550 mm; critical at star-bud, flowering & seed filling)', mr: 'मध्यम (४००–५५० मि.मी.; कळी, फुलोरा व दाणे भरताना पाणी गरजेचे)', hi: 'मध्यम (400–550 मिमी; कली, फूल व दाने भरते समय आवश्यक)' },
      irrigationMethods: { en: 'Furrow / Drip / Sprinkler (avoid overhead during flowering)', mr: 'सरी / ठिबक सिंचन (फुलोऱ्यात तुषार टाळा)', hi: 'नाली / ड्रिप (फूल समय फव्वारा टालें)' },
      fertilizerRecommendation: {
        en: 'ICAR guideline: ~24 kg N, 24 kg P2O5, 16 kg K2O + 8–10 kg Sulphur/acre. Boron spray (0.2%) at ray-floret stage improves seed setting.',
        mr: 'ICAR शिफारस: ~२४ किलो नत्र, २४ किलो स्फुरद, १६ किलो पालाश + ८–१० किलो गंधक प्रति एकर; फुलोऱ्यात बोरॉन फवारणी उपयुक्त.',
        hi: 'ICAR दिशानिर्देश: ~24 किग्रा N, 24 किग्रा P2O5, 16 किग्रा K2O + 8–10 किग्रा सल्फर/एकड़।'
      },
      organicOptions: { en: '3 tonnes FYM/acre + Azotobacter & PSB', mr: '३ टन शेणखत/एकर + अझोटोबॅक्टर व पीएसबी', hi: '3 टन गोबर खाद/एकड़ + एजोटोबैक्टर व PSB' },
      importantNutrients: { en: 'Boron, Sulphur, Nitrogen, Phosphorus, Potassium', mr: 'बोरॉन, गंधक, नत्र, स्फुरद, पालाश', hi: 'बोरॉन, सल्फर, नाइट्रोजन, फास्फोरस, पोटाश' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Alternaria Leaf Blight', mr: 'अल्टरनेरिया करपा', hi: 'अल्टरनेरिया पत्ती झुलसा' },
          symptoms: { en: 'Dark brown concentric spots on leaves leading to premature drying.', mr: 'पानांवर तपकिरी गोलाकार डाग पडून पाने वाळतात.', hi: 'पत्तियों पर गहरे भूरे गोल धब्बे व झुलसना।' },
          prevention: { en: 'Crop rotation and disease-free seed.', mr: 'पीक फेरपालट व रोगमुक्त बियाणे.', hi: 'फसल चक्र व स्वस्थ बीज।' },
          management: { en: 'Consult KVK at initial appearance.', mr: 'लक्षणे दिसताच केव्हीके सल्ला घ्या.', hi: 'प्रारंभिक लक्षण पर KVK परामर्श लें।' }
        },
        {
          name: { en: 'Necrosis Virus (SND)', mr: 'नेक्रोसिस विषाणू', hi: 'नेक्रोसिस विषाणु' },
          symptoms: { en: 'Necrotic streaks on upper leaves and twisting of flower head.', mr: 'शेंड्याकडील पाने काळी पडून कणीस वाकते.', hi: 'ऊपरी पत्तियों पर काली धारियां और फूल मुड़ना।' },
          prevention: { en: 'Control thrips and keep fields free of Parthenium weed.', mr: 'फुलकिडे नियंत्रण व काँग्रेस गवत (पार्थेनियम) नष्ट करा.', hi: 'थ्रिप्स नियंत्रण व गाजर घास नष्ट करें।' },
          management: { en: 'Uproot infected plants early.', mr: 'रोगग्रस्त रोपे वेळीच उपटा.', hi: 'संक्रमित पौधे तुरंत उखाड़ें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Capitulum Borer (Helicoverpa)', mr: 'फूल/कणीस पोखरणारी अळी', hi: 'मुंडक छेदक इल्ली' },
          symptoms: { en: 'Larvae feed on developing seeds inside flower head.', mr: 'अळी सूर्यफुलाच्या तबकडीतील दाणे खाते.', hi: 'सुंडी फूल के अंदर बनते बीजों को खाती है।' },
          prevention: { en: '4–5 pheromone traps/acre and 15 bird perches/acre.', mr: 'कामगंध सापळे व पक्षी थांबे लावा.', hi: 'फेरोमोन ट्रैप व पक्षी मचान लगाएं।' },
          management: { en: 'Use HaNPV / neem spray; never spray broad-spectrum insecticides during mid-day when honeybees forage!', mr: 'मधमाश्यांच्या संरक्षणासाठी दिवसा कडक उन्हात फवारणी टाळा; सायंकाळी HaNPV / निंबोळी अर्क वापरा.', hi: 'मधुमक्खियों को बचाने के लिए दोपहर में रासायनिक स्प्रे न करें; शाम को HaNPV/नीम अपनाएं।' }
        },
        {
          name: { en: 'Birds (Parrots at maturity)', mr: 'पोपट / पक्षी त्रास', hi: 'पक्षी (तोते) नुकसान' },
          symptoms: { en: 'Birds peck out ripening seeds from heads.', mr: 'दाणे भरल्यावर पक्षी तबकडीतील दाणे खातात.', hi: 'पके बीजों को पक्षी खा जाते हैं।' },
          prevention: { en: 'Reflective ribbons and timely scaring.', mr: 'चमकत्या फिती लावणे व रखवाली.', hi: 'चमकती पट्टियां व समय पर रखवाली।' },
          management: { en: 'Harvest promptly once back of head turns lemon-yellow.', mr: 'फुलाची मागची बाजू पिवळी होताच कापणी करा.', hi: 'मुंडक का पिछला भाग पीला पड़ते ही कटाई करें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 85, max: 105, label: '85–105 days' },
      indicators: { en: 'Back of flower head turns lemon-yellow and outer bracts dry brown.', mr: 'फुलाची मागील बाजू लिंबासारखी पिवळी होते.', hi: 'मुंडक का पिछला भाग नींबू जैसा पीला पड़ जाता है।' },
      expectedYieldPerAcre: { en: '5–8 quintals/acre (rainfed); 8–12 quintals/acre (irrigated)', mr: '५–८ क्विंटल/एकर (जिरायती); ८–१२ क्विंटल (बागायती)', hi: '5–8 क्विंटल/एकड़ (बारानी); 8–12 क्विंटल (सिंचित)', minQuintal: 5, maxQuintal: 12 },
      storageInstructions: { en: 'Dry threshed seeds to <9% moisture before storage.', mr: 'दाणे ९% पेक्षा कमी ओलाव्यापर्यंत वाळवून साठवा.', hi: 'बीजों को 9% से कम नमी तक सुखाकर रखें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Karnataka', 'Andhra Pradesh', 'Telangana', 'Punjab', 'Haryana', 'Bihar'],
      preferredIrrigation: ['drip', 'sprinkler', 'rainfed'],
      minFarmSizeRecommendedAcres: 0.5
    },
    sourceReference: 'ICAR-IIOR Hyderabad / MPKV Rahuri'
  },

  {
    slug: 'mustard',
    category: 'oilseeds',
    botanicalFamily: 'Brassicaceae',
    image: '/assets/crops/mustard.svg',
    names: { en: 'Mustard (Mohri / Sarson)', mr: 'मोहरी', hi: 'सरसों (राई)' },
    aliases: ['sarson', 'rai', 'mohri', 'brassica', 'rapeseed'],
    scientificName: 'Brassica juncea',
    shortDescription: {
      en: 'Low-water Rabi oilseed crop with high oil content (38–42%) and rapid winter growth.',
      mr: 'कमी पाण्यात येणारे रब्बी हंगामातील प्रमुख तेलबिया पीक.',
      hi: 'कम पानी में उगने वाली रबी की प्रमुख तिलहन फसल (38–42% तेल)।'
    },
    season: {
      seasons: ['Rabi'],
      bestSowingMonths: { en: 'October (2nd–4th week)', mr: 'ऑक्टोबर (दुसरा ते चौथा आठवडा)', hi: 'अक्तूबर (मध्य से अंतिम सप्ताह)' },
      temperatureC: { min: 10, max: 25, label: '10–25°C (cool dry winter)' },
      climate: { en: 'Cool, dry winter; frost and cloudy weather at flowering increase aphid & blight risk.', mr: 'थंड व कोरडे हवामान; ढगाळ हवामानात मावा वाढतो.', hi: 'ठंडी व शुष्क जलवायु; बदली मौसम में माहू का प्रकोप बढ़ता है।' },
      regionalVariations: {
        en: 'Rajasthan, Haryana, MP, UP grow extensively; in Maharashtra grown as Rabi sole/intercrop with wheat or gram.',
        mr: 'महाराष्ट्रात गहू किंवा हरभऱ्यासोबत मिश्रपीक/बांधावर किंवा सलग रब्बी पीक म्हणून घेतले जाते.',
        hi: 'राजस्थान, हरियाणा, मप्र और यूपी में बड़े पैमाने पर खेती होती है।'
      }
    },
    soil: {
      suitableTypes: ['Alluvial Soil', 'Sandy Loam', 'Medium Black', 'Black Soil'],
      suitableTypesLabel: { en: 'Well-drained Sandy Loam to Medium Loam Soils', mr: 'निचऱ्याची पोयट्याची व मध्यम जमीन', hi: 'अच्छी जल निकास वाली बलुई दोमट से मध्यम दोमट मिट्टी' },
      phMin: 6.0,
      phMax: 7.8,
      soilPreparation: {
        en: 'Fine, smooth seedbed required because mustard seed is very small.',
        mr: 'बियाणे बारीक असल्याने जमीन अत्यंत भुसभुशीत व समतल तयार करा.',
        hi: 'बीज बहुत छोटा होने से बारीक व समतल क्यारियां तैयार करें।'
      },
      drainage: {
        en: 'Avoid waterlogged and saline-alkali depressions.',
        mr: 'पाणी साचणारी जमीन टाळा.',
        hi: 'जलभराव वाली भूमि से बचें।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Pusa Mustard 28 / 30', type: 'Improved Low-Erucic', durationDays: '115–125', traits: 'Good oil quality, widely adapted' },
        { name: 'RH 749', type: 'Irrigated High Yield', durationDays: '135–145', traits: 'Bold seed, popular in Haryana/Rajasthan' },
        { name: 'Varuna (T-59) / Seeta', type: 'Standard Improved', durationDays: '115–125', traits: 'Reliable across central/western India' }
      ],
      quantityPerAcre: { en: '1.5–2 kg/acre', mr: '१.५–२ किलो/एकर', hi: '1.5–2 किग्रा/एकड़' },
      treatment: {
        en: 'Treat with Trichoderma or KVK-recommended seed dressing against white rust and Alternaria.',
        mr: 'पांढरा तांबेरा व करपा टाळण्यासाठी केव्हीके सल्ल्याने बीजप्रक्रिया करा.',
        hi: 'सफेद रतुआ व झुलसा से बचाव हेतु KVK सलाह से बीजोपचार करें।'
      },
      spacing: { en: '30 × 10 cm or 45 × 15 cm (thin at 15–20 DAS)', mr: '३० × १० सें.मी. किंवा ४५ × १५ सें.मी. (विरळणी करा)', hi: '30 × 10 सेमी या 45 × 15 सेमी (15–20 दिन पर विरलीकरण)' },
      depth: { en: '2–3 cm', mr: '२–३ सें.मी.', hi: '2–3 सेमी' },
      germinationDays: { min: 4, max: 6, label: '4–6 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 200,
        maxInrPerAcre: 450,
        packNote: { en: 'Indicative certified seed ~₹100–160/kg; hybrids ~₹350–500/kg', mr: 'अंदाजे सुधारित बियाणे ~₹१००–१६०/किलो', hi: 'अनुमानित उन्नत बीज ~₹100–160/किग्रा' },
        retailPrices: [
          { variety: 'Pusa Mustard / Varuna (Certified)', packSize: '2 kg pack', approxPriceInr: 280, unit: '₹/2 kg pack', note: 'Indicative certified estimate' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'low',
      waterRequirementMm: '250–350 mm',
      waterLabel: { en: 'Low (250–350 mm; 2 irrigations at pre-flowering 30–35 DAS and pod filling 60–65 DAS)', mr: 'कमी (२५०–३५० मि.मी.; फुलोरा व शेंगा भरताना २ पाळ्या)', hi: 'कम (250–350 मिमी; फूल व फली भरते समय 2 सिंचाई)' },
      irrigationMethods: { en: 'Check basin / Sprinkler', mr: 'वाफा / तुषार सिंचन', hi: 'क्यारी / फव्वारा सिंचाई' },
      fertilizerRecommendation: {
        en: 'ICAR irrigated guideline: ~32–40 kg N, 16 kg P2O5, 10–12 kg K2O + 8–10 kg Sulphur/acre. Sulphur is vital for oil content.',
        mr: 'ICAR शिफारस: ~३२–४० किलो नत्र, १६ किलो स्फुरद, १०–१२ किलो पालाश + ८–१० किलो गंधक प्रति एकर.',
        hi: 'ICAR दिशानिर्देश: ~32–40 किग्रा N, 16 किग्रा P2O5, 10–12 किग्रा K2O + 8–10 किग्रा सल्फर/एकड़।'
      },
      organicOptions: { en: '3 tonnes FYM/acre + Sulphur + Azotobacter', mr: '३ टन शेणखत/एकर + गंधक + अझोटोबॅक्टर', hi: '3 टन गोबर खाद/एकड़ + सल्फर + एजोटोबैक्टर' },
      importantNutrients: { en: 'Sulphur, Nitrogen, Phosphorus, Boron', mr: 'गंधक, नत्र, स्फुरद, बोरॉन', hi: 'सल्फर, नाइट्रोजन, फास्फोरस, बोरॉन' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Alternaria Blight & White Rust', mr: 'करपा व पांढरा तांबेरा', hi: 'अल्टरनेरिया झुलसा व सफेद रतुआ' },
          symptoms: { en: 'Concentric brown leaf spots or creamy white pustules on lower leaves.', mr: 'तपकिरी गोलाकार ठिपके किंवा पानांच्या खाली पांढरे पुरळ.', hi: 'पत्तियों पर भूरे धब्बे या नीचे सफेद मलाई जैसे दाने।' },
          prevention: { en: 'Timely sowing in mid-October and avoid dense planting.', mr: 'ऑक्टोबरमध्ये वेळेवर पेरणी व विरळणी करा.', hi: 'समय पर बुवाई व उचित पौध दूरी रखें।' },
          management: { en: 'Consult KVK at first symptoms.', mr: 'लक्षणे दिसताच केव्हीके सल्ला घ्या.', hi: 'प्रारंभिक लक्षण पर KVK से सलाह लें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Mustard Aphid (Lipaphis erysimi)', mr: 'मोहरीचा मावा', hi: 'सरसों का माहू (चेपा)' },
          symptoms: { en: 'Dense colonies cover twigs and pods, sucking sap and stunting pods.', mr: 'फांद्या व शेंगांवर माव्याची दाटी होऊन शेंगा पोचट राहतात.', hi: 'टहनियों और फलियों पर माहू चिपककर रस चूसते हैं।' },
          prevention: { en: 'Early sowing (Oct) escapes peak Jan–Feb aphid attack; yellow sticky traps.', mr: 'वेळेवर पेरणी करा व पिवळे सापळे लावा.', hi: 'समय पर बुवाई व पीले चिपचिपे ट्रैप लगाएं।' },
          management: { en: 'Use neem extract (5%) or consult KVK above ETL (20 aphids/twig) in evening to protect pollinators.', mr: 'निंबोळी अर्क फवारणी संध्याकाळी करा जेणेकरून मधमाश्या वाचतील; केव्हीके सल्ला घ्या.', hi: 'नीम अर्क या KVK अनुशंसित नियंत्रण शाम के समय करें।' }
        },
        {
          name: { en: 'Painted Bug & Sawfly', mr: 'रंगीबेरंगी ढेकूण व करवत माशी', hi: 'चितकबरा बग व आरा मक्खी' },
          symptoms: { en: 'Chewing holes on seedling leaves or sucking sap from pods.', mr: 'रोपांच्या पानांना छिद्रे किंवा शेंगातील रस शोषणे.', hi: 'पौधों की पत्तियों में छेद व फलियों से रस चूसना।' },
          prevention: { en: 'Clean bunds and early irrigation at 3–4 weeks suppresses sawfly larvae.', mr: 'स्वच्छ बांध व ३–४ आठवड्यांनी हलके पाणी.', hi: 'साफ मेड़ें व 3–4 सप्ताह पर सिंचाई।' },
          management: { en: 'Consult KVK if seedling defoliation exceeds 10%.', mr: 'जास्त प्रादुर्भावात केव्हीके सल्ला घ्या.', hi: 'अधिक प्रकोप पर KVK सलाह लें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 110, max: 140, label: '110–140 days' },
      indicators: { en: '75–80% of siliquae (pods) turn yellowish; seeds turn dark brown/yellow inside.', mr: '७५–८०% शेंगा पिवळसर झाल्यावर सकाळी कापणी करा (गळ टाळण्यासाठी).', hi: '75–80% फलियां पीली होने पर सुबह कटाई करें ताकि दाने न झड़ें।' },
      expectedYieldPerAcre: { en: '6–9 quintals/acre', mr: '६–९ क्विंटल/एकर', hi: '6–9 क्विंटल/एकड़', minQuintal: 6, maxQuintal: 9 },
      storageInstructions: { en: 'Dry clean seed to <8% moisture before storage.', mr: '८% पेक्षा कमी ओलाव्यावर स्वच्छ साठवा.', hi: '8% से कम नमी तक सुखाकर भंडारित करें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Rajasthan', 'Haryana', 'Madhya Pradesh', 'Uttar Pradesh', 'Gujarat', 'West Bengal', 'Maharashtra'],
      preferredIrrigation: ['rainfed', 'sprinkler', 'canal', 'borewell'],
      minFarmSizeRecommendedAcres: 0.5
    },
    sourceReference: 'ICAR-DRMR Bharatpur Package of Practices'
  },

  {
    slug: 'sesame',
    category: 'oilseeds',
    botanicalFamily: 'Pedaliaceae',
    image: '/assets/crops/sesame.svg',
    names: { en: 'Sesame (Til)', mr: 'तीळ', hi: 'तिल' },
    aliases: ['til', 'sesamum', 'gingelly', 'tili'],
    scientificName: 'Sesamum indicum',
    shortDescription: {
      en: 'Drought-tolerant short-duration oilseed grown in Kharif, Semi-Rabi, and Summer with ~48–50% oil.',
      mr: 'कमी पाण्यात व कमी दिवसांत येणारे तेलबिया पीक (~४८–५०% तेल).',
      hi: 'कम पानी व कम अवधि में तैयार होने वाली प्रमुख तिलहन फसल (~48–50% तेल)।'
    },
    season: {
      seasons: ['Kharif', 'Zaid'],
      bestSowingMonths: { en: 'June–July (Kharif); Feb–March (Summer)', mr: 'जून–जुलै (खरीप); फेब्रु–मार्च (उन्हाळी)', hi: 'जून–जुलाई (खरीफ); फरवरी–मार्च (गर्मी)' },
      temperatureC: { min: 25, max: 35, label: '25–35°C' },
      climate: { en: 'Warm frost-free climate; sensitive to heavy continuous rains.', mr: 'उबदार हवामान; सततच्या अतिपावसाला संवेदनशील.', hi: 'गर्म जलवायु; लगातार भारी बारिश से नुकसान होता है।' },
      regionalVariations: {
        en: 'Gujarat, Rajasthan, UP, MP, and Maharashtra (Kharif & Summer Til).',
        mr: 'महाराष्ट्रात खरीप व उन्हाळी तीळ हलक्या ते मध्यम जमिनीत घेतला जातो.',
        hi: 'गुजरात, राजस्थान, यूपी, मप्र और महाराष्ट्र में प्रमुखता से बोया जाता है।'
      }
    },
    soil: {
      suitableTypes: ['Sandy Loam', 'Red Soil', 'Alluvial Soil', 'Medium Black'],
      suitableTypesLabel: { en: 'Well-drained Sandy Loam to Medium Soils', mr: 'निचऱ्याची हलकी ते मध्यम पोयट्याची जमीन', hi: 'अच्छी जल निकास वाली बलुई दोमट से मध्यम मिट्टी' },
      phMin: 5.5,
      phMax: 7.5,
      soilPreparation: {
        en: 'Fine, level seedbed; mix seed with dry sand/ash for uniform sowing.',
        mr: 'बियाणे बारीक असल्याने जमिनीत वाळू/राख मिसळून समप्रमाणात पेरा.',
        hi: 'बारीक बीज होने से सूखी रेत मिलाकर समान बुवाई करें।'
      },
      drainage: {
        en: 'Very sensitive to waterlogging; drain excess rain immediately.',
        mr: 'पाणी साचणे सहन होत नाही; निचरा चारी आवश्यक.',
        hi: 'जलभराव के प्रति अत्यंत संवेदनशील; तुरंत निकास करें।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Phule Til-1', type: 'White Seeded', durationDays: '85–90', traits: 'MPKV Rahuri variety, ~49% oil' },
        { name: 'AKT-64 / AKT-101', type: 'Kharif/Summer', durationDays: '80–90', traits: 'PDKV Akola variety for Vidarbha/Central India' },
        { name: 'Gujarat Til-2 / RT 346', type: 'White Seeded', durationDays: '85–90', traits: 'High yield, bold white seed' }
      ],
      quantityPerAcre: { en: '1.5–2 kg/acre', mr: '१.५–२ किलो/एकर', hi: '1.5–2 किग्रा/एकड़' },
      treatment: {
        en: 'Treat with Trichoderma viride (4 g/kg) before sowing to prevent stem/root rot.',
        mr: 'खोड व मूळकूज टाळण्यासाठी ट्रायकोडर्मा (४ ग्रॅम/किलो) बीजप्रक्रिया करा.',
        hi: 'तना व जड़ सड़न से बचाव हेतु ट्राइकोडर्मा (4 ग्राम/किग्रा) से बीजोपचार करें।'
      },
      spacing: { en: '30 × 15 cm or 45 × 15 cm', mr: '३० × १५ सें.मी. किंवा ४५ × १५ सें.मी.', hi: '30 × 15 सेमी या 45 × 15 सेमी' },
      depth: { en: '2–3 cm', mr: '२–३ सें.मी.', hi: '2–3 सेमी' },
      germinationDays: { min: 4, max: 6, label: '4–6 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 300,
        maxInrPerAcre: 550,
        packNote: { en: 'Indicative certified seed ~₹180–240/kg', mr: 'अंदाजे प्रमाणित बियाणे ~₹१८०–२४०/किलो', hi: 'अनुमानित प्रमाणित बीज ~₹180–240/किग्रा' },
        retailPrices: [
          { variety: 'Phule Til-1 / AKT-101 (Certified)', packSize: '2 kg pack', approxPriceInr: 420, unit: '₹/2 kg pack', note: 'Indicative certified estimate' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'low',
      waterRequirementMm: '300–400 mm',
      waterLabel: { en: 'Low (300–400 mm; critical at branching & capsule formation)', mr: 'कमी (३००–४०० मि.मी.; फांद्या व बोंडे भरताना पाणी गरजेचे)', hi: 'कम (300–400 मिमी; शाखा व फली बनते समय जरूरी)' },
      irrigationMethods: { en: 'Rainfed / Light Furrow / Sprinkler', mr: 'जिरायती / हलके सरी किंवा तुषार', hi: 'वर्षा आधारित / हल्की नाली या फव्वारा' },
      fertilizerRecommendation: {
        en: 'ICAR basal guideline: ~16–20 kg N, 10 kg P2O5, 8 kg Sulphur per acre. Adjust per Soil Health Card.',
        mr: 'ICAR शिफारस: ~१६–२० किलो नत्र, १० किलो स्फुरद व ८ किलो गंधक प्रति एकर.',
        hi: 'ICAR दिशानिर्देश: ~16–20 किग्रा N, 10 किग्रा P2O5 व 8 किग्रा सल्फर/एकड़।'
      },
      organicOptions: { en: '2 tonnes FYM/acre + Azotobacter + PSB', mr: '२ टन शेणखत/एकर + अझोटोबॅक्टर + पीएसबी', hi: '2 टन गोबर खाद/एकड़ + एजोटोबैक्टर + PSB' },
      importantNutrients: { en: 'Nitrogen, Phosphorus, Sulphur', mr: 'नत्र, स्फुरद व गंधक', hi: 'नाइट्रोजन, फास्फोरस व सल्फर' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Phyllody (Mycoplasma)', mr: 'फायलोडी (हिरवा गुच्छ)', hi: 'फिलोडी (हरा गुच्छा रोग)' },
          symptoms: { en: 'Floral parts transform into green leaf-like structures; no capsules formed.', mr: 'फुलांचे रूपांतर हिरव्या पानांच्या गुच्छात होते.', hi: 'फूल हरी पत्तियों जैसे गुच्छे में बदल जाते हैं।' },
          prevention: { en: 'Control leafhopper vectors and sow on time.', mr: 'तुडतुडे नियंत्रण व वेळेवर पेरणी.', hi: 'फुदके का नियंत्रण व समय पर बुवाई।' },
          management: { en: 'Rogue affected plants immediately.', mr: 'रोगग्रस्त रोपे उपटून नष्ट करा.', hi: 'संक्रमित पौधे तुरंत उखाड़ें।' }
        },
        {
          name: { en: 'Phytophthora Blight / Stem Rot', mr: 'करपा व खोडकूज', hi: 'झुलसा व तना सड़न' },
          symptoms: { en: 'Water-soaked dark lesions on stems and leaves after rain.', mr: 'पावसानंतर खोडावर काळे पाणीदार डाग.', hi: 'बारिश के बाद तने पर काले धब्बे।' },
          prevention: { en: 'Well-drained soil and Trichoderma seed treatment.', mr: 'निचऱ्याची जमीन व ट्रायकोडर्मा बीजप्रक्रिया.', hi: 'जल निकास व ट्राइकोडर्मा उपचार।' },
          management: { en: 'Consult KVK if spreading rapidly.', mr: 'वेगाने पसरल्यास केव्हीके सल्ला घ्या.', hi: 'तेजी से फैलने पर KVK सलाह लें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Leaf Roller & Capsule Borer (Antigastra)', mr: 'पाने गुंडाळणारी व बोंडे पोखरणारी अळी', hi: 'पत्ती लपेटक व फली छेदक' },
          symptoms: { en: 'Webbed top leaves and bored capsules.', mr: 'शेंड्याची पाने गुंडाळणे व बोंडांना छिद्र.', hi: 'ऊपरी पत्तियां लिपटना व फलियों में छेद।' },
          prevention: { en: 'Intercrop with green gram/pigeon pea.', mr: 'मूग/तुरीचे आंतरपीक घ्या.', hi: 'मूंग/अरहर के साथ अंतर-फसल।' },
          management: { en: 'Spray 5% neem extract at early webbing; consult KVK if severe.', mr: 'निंबोळी अर्क ५% फवारा किंवा केव्हीके सल्ला घ्या.', hi: '5% नीम अर्क छिड़कें या KVK से सलाह लें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 80, max: 95, label: '80–95 days' },
      indicators: { en: 'Leaves turn yellow and drop; lower capsules turn yellow before bursting.', mr: 'पाने पिवळी पडून गळतात व खालची बोंडे पिवळी होतात (फुटण्यापूर्वी कापणी करा).', hi: 'पत्तियां झड़ती हैं और निचली फलियां पीली पड़ते ही (फटने से पहले) कटाई करें।' },
      expectedYieldPerAcre: { en: '2.5–4.5 quintals/acre', mr: '२.५–४.५ क्विंटल/एकर', hi: '2.5–4.5 क्विंटल/एकड़', minQuintal: 2.5, maxQuintal: 4.5 },
      storageInstructions: { en: 'Dry seed to <8% moisture and store in moisture-proof bags.', mr: '८% पेक्षा कमी ओलाव्यावर हवाबंद साठवा.', hi: '8% से कम नमी तक सुखाकर भंडारित करें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Gujarat', 'Rajasthan', 'Uttar Pradesh', 'Madhya Pradesh', 'Maharashtra', 'Tamil Nadu', 'West Bengal'],
      preferredIrrigation: ['rainfed', 'sprinkler'],
      minFarmSizeRecommendedAcres: 0.5
    },
    sourceReference: 'ICAR-AICRP on Sesame / MPKV Rahuri'
  },

  {
    slug: 'cotton',
    category: 'cash_crops',
    botanicalFamily: 'Malvaceae',
    image: '/assets/crops/cotton.svg',
    names: { en: 'Cotton', mr: 'कापूस', hi: 'कपास' },
    aliases: ['kapus', 'kapas', 'bt cotton', 'gossypium', 'narma'],
    scientificName: 'Gossypium hirsutum',
    shortDescription: {
      en: 'Major Kharif fibre & cash crop suited to deep black cotton soils (Regur) with warm sunny boll-opening weather.',
      mr: 'काळ्या कसदार जमिनीतील प्रमुख खरीप नगदी पीक; बोंडे फुटताना कोरडे व उबदार हवामान उत्तम.',
      hi: 'काली मिट्टी की प्रमुख खरीफ नकदी एवं रेशा फसल।'
    },
    season: {
      seasons: ['Kharif'],
      bestSowingMonths: { en: 'April–May (North irrigated); June–July (Central/South monsoon onset)', mr: 'जून–पहिला आठवडा जुलै (पावसावर); मे (बागायती पूर्वहंगामी)', hi: 'अप्रैल–मई (उत्तर भारत); जून–जुलाई (मध्य/दक्षिण भारत)' },
      temperatureC: { min: 21, max: 35, label: '21–35°C (frost-free)' },
      climate: { en: 'Warm climate with 180+ frost-free days; dry weather during boll opening prevents lint staining.', mr: 'उबदार व सूर्यप्रकाशित हवामान; बोंडे फुटताना कोरडे वातावरण आवश्यक.', hi: 'गर्म जलवायु; टिंडे खुलते समय शुष्क मौसम जरूरी।' },
      regionalVariations: {
        en: 'Vidarbha/Marathwada/Gujarat grow rainfed & irrigated Bt hybrids; Punjab/Haryana sow irrigated cotton in May.',
        mr: 'विदर्भ, मराठवाडा व खानदेशात कापूस मुख्य नगदी पीक.',
        hi: 'महाराष्ट्र, गुजरात, तेलंगाना, पंजाब व हरियाणा प्रमुख उत्पादक क्षेत्र हैं।'
      }
    },
    soil: {
      suitableTypes: ['Black Soil', 'Medium Black', 'Alluvial Soil'],
      suitableTypesLabel: { en: 'Deep to Medium Black Cotton Soil & Alluvial Soil', mr: 'खोल ते मध्यम काळी कसदार जमीन', hi: 'गहरी से मध्यम काली व जलोढ़ मिट्टी' },
      phMin: 5.8,
      phMax: 8.2,
      soilPreparation: {
        en: 'Deep summer ploughing once in 3 years + 2 harrowings; ridge-furrow sowing helps drain monsoon excess and conserve dry-spell moisture.',
        mr: '३ वर्षांतून एकदा खोल नांगरट + सरी-वरंबा पद्धतीने लागवड.',
        hi: 'गहरी जुताई के बाद मेड़-नाली बनाएं ताकि वर्षा जल संरक्षण व निकास दोनों हों।'
      },
      drainage: {
        en: 'Good drainage essential; prolonged saturation causes reddening & square drop.',
        mr: 'पाणी साचल्यास पाने लाल पडून पातेगळ होते; निचरा ठेवा.',
        hi: 'जलभराव से पत्तियां लाल पड़ती हैं और कलियां गिरती हैं।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'BG-II Hybrids (State/ICAR Approved)', type: 'Bt Hybrid', durationDays: '150–180', traits: 'Bollworm tolerance (always plant 20% refuge border)' },
        { name: 'PKV Rajat / AKH 081', type: 'Straight Desi/Hirsutum OPV', durationDays: '145–160', traits: 'High-density planting (HDPS) rainfed option' },
        { name: 'Phule Dhanwantari', type: 'Desi / Arboreum', durationDays: '150–160', traits: 'Sucking-pest & drought tolerant' }
      ],
      quantityPerAcre: { en: '900 g–1.35 kg/acre (2–3 packets of 450–475 g Bt hybrid)', mr: '२–३ पॅकेट प्रति एकर (९०० ग्रॅम–१.३५ किलो)', hi: '2–3 पैकेट प्रति एकड़ (900 ग्राम–1.35 किग्रा)' },
      treatment: {
        en: 'Check factory seed dressing; supplement with Azotobacter/PSB/Trichoderma where untreated.',
        mr: 'बियाणे प्रक्रिया केलेले नसल्यास केव्हीके सल्ल्याने ट्रायकोडर्मा व अझोटोबॅक्टर प्रक्रिया करा.',
        hi: 'यदि बीज उपचारित न हो तो KVK सलाह से ट्राइकोडर्मा व एजोटोबैक्टर उपचार करें।'
      },
      spacing: { en: '90 × 60 cm or 120 × 45 cm (irrigated); 90 × 45 cm (rainfed)', mr: '९० × ६० सें.मी. किंवा १२० × ४५ सें.मी. (बागायती); ९० × ४५ सें.मी. (जिरायती)', hi: '90 × 60 सेमी (सिंचित); 90 × 45 सेमी (बारानी)' },
      depth: { en: '4–5 cm', mr: '४–५ सें.मी.', hi: '4–5 सेमी' },
      germinationDays: { min: 5, max: 7, label: '5–7 days' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 1700,
        maxInrPerAcre: 2700,
        packNote: { en: 'Government MSP/ceiling price notified per 450 g/475 g BG-II packet (~₹864/packet; 2–3 packets/acre)', mr: 'शासकीय दराने बीजी-२ पॅकेट (~₹८६४/पॅकेट; एकरी २–३ पॅकेट)', hi: 'सरकारी निर्धारित दर अनुसार BG-II पैकेट (~₹864/पैकेट; 2–3 पैकेट/एकड़)' },
        retailPrices: [
          { variety: 'BG-II Hybrid (Govt. Notified Ceiling)', packSize: '475 g packet (incl. refuge)', approxPriceInr: 864, unit: '₹/475 g packet', note: 'Reference notified maximum retail cap' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'high',
      waterRequirementMm: '700–1000 mm',
      waterLabel: { en: 'Moderate-High (700–1,000 mm; critical at square formation, flowering & boll development)', mr: 'मध्यम-जास्त (७००–१,००० मि.मी.; पाते, फुलोरा व बोंडे भरताना पाणी महत्त्वाचे)', hi: 'मध्यम-अधिक (700–1,000 मिमी; कली, फूल व टिंडे बनते समय)' },
      irrigationMethods: { en: 'Drip (best water & nutrient efficiency) / Alternate Furrow', mr: 'ठिबक सिंचन (सर्वोत्तम) / आलटून-पालटून सरी', hi: 'ड्रिप सिंचाई (सर्वोत्तम) / एकांतर नाली' },
      fertilizerRecommendation: {
        en: 'ICAR-CICR irrigated hybrid guideline: ~48–60 kg N, 24 kg P2O5, 24 kg K2O/acre in split N doses (30, 60, 90 DAS). Rainfed: ~32 kg N, 16 kg P2O5, 16 kg K2O/acre. Adjust per Soil Health Card.',
        mr: 'ICAR-CICR शिफारस: बागायती संकरित ~४८–६० किलो नत्र, २४ किलो स्फुरद, २४ किलो पालाश प्रति एकर (नत्र ३ हप्त्यांत). जिरायतीसाठी ३२:१६:१६ किलो.',
        hi: 'ICAR-CICR दिशानिर्देश: सिंचित संकर ~48–60 किग्रा N, 24 किग्रा P2O5, 24 किग्रा K2O/एकड़ (N 3 किस्तों में)। बारानी: 32:16:16 किग्रा।'
      },
      organicOptions: { en: '4–5 tonnes FYM/acre + Green gram/Black gram intercrop + Azotobacter', mr: '४–५ टन शेणखत/एकर + मूग/उडीद आंतरपीक', hi: '4–5 टन गोबर खाद/एकड़ + मूंग/उड़द अंतर-फसल' },
      importantNutrients: { en: 'Nitrogen, Phosphorus, Potassium, Magnesium (prevents leaf reddening), Boron', mr: 'नत्र, स्फुरद, पालाश, मॅग्नेशियम (लाल्या टाळण्यासाठी) व बोरॉन', hi: 'नाइट्रोजन, फास्फोरस, पोटाश, मैग्नीशियम व बोरॉन' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Leaf Reddening (Lalya) & Alternaria', mr: 'लाल्या व पानांवरील करपा', hi: 'पत्ती लाल होना व अल्टरनेरिया झुलसा' },
          symptoms: { en: 'Leaves turn purplish-red due to Mg/N stress or waterlogging; necrotic spots.', mr: 'पाने लालसर-जांभळी होतात व अकाली गळतात.', hi: 'पत्तियां लाल-बैंगनी होकर समय से पहले झड़ती हैं।' },
          prevention: { en: 'Maintain drainage and supplement Magnesium Sulphate + balanced NPK.', mr: 'निचरा ठेवा व मॅग्नेशियम सल्फेटचा वापर करा.', hi: 'जल निकास और मैग्नीशियम सल्फेट की पूर्ति करें।' },
          management: { en: 'Foliar nutrition only after checking drainage & soil test; consult KVK for fungal blight.', mr: 'केव्हीके सल्ल्याने अन्नद्रव्य व्यवस्थापन किंवा रोग नियंत्रण करा.', hi: 'जल निकास जांचकर KVK सलाह लें।' }
        },
        {
          name: { en: 'Bacterial Blight (Black Arm)', mr: 'दह्या / करपा (जिवाणूजन्य)', hi: 'जीवाणु झुलसा' },
          symptoms: { en: 'Angular water-soaked leaf spots and black lesions on stems/bolls.', mr: 'पानांवर कोनीय पाणीदार ठिपके व बोंडांवर काळे डाग.', hi: 'पत्तियों पर कोणीय धब्बे व टिंडों पर काले निशान।' },
          prevention: { en: 'Acid-delinted certified seed and crop rotation.', mr: 'प्रमाणित बियाणे व पीक फेरपालट.', hi: 'प्रमाणित बीज व फसल चक्र।' },
          management: { en: 'Consult KVK for approved bactericide/copper management.', mr: 'प्रादुर्भाव दिसताच केव्हीके सल्ला घ्या.', hi: 'लक्षण दिखने पर KVK से सलाह लें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Pink Bollworm (Gulabi Bond Ali)', mr: 'गुलाबी बोंड अळी', hi: 'गुलाबी सुंडी (पिंक बॉलवर्म)' },
          symptoms: { en: 'Rosette flowers and larvae boring inside green bolls, staining lint.', mr: 'डोमकळी तयार होणे व बोंडांमधील सरकी-कापूस खराब होणे.', hi: 'फूल बंद होना (रोसेट) और टिंडों के अंदर रुई खराब होना।' },
          prevention: { en: 'Install 4–5 pheromone traps/acre from 45 DAS; DO NOT extend crop past Dec/Jan (no ratoon/farsa).', mr: '४५ दिवसांपासून कामगंध सापळे लावा; फरदड घेणे टाळा.', hi: '45 दिन से फेरोमोन ट्रैप लगाएं; फसल समय पर समाप्त करें।' },
          management: { en: 'Destroy rosette flowers early and follow CICR/KVK ETL-based spray schedule.', mr: 'डोमकळ्या तोडून नष्ट करा व केव्हीकेच्या मार्गदर्शनानुसार फवारणी करा.', hi: 'रोसेट फूल नष्ट करें व CICR/KVK की समय-सारणी अपनाएं।' }
        },
        {
          name: { en: 'Sucking Pests (Whitefly, Jassids, Thrips)', mr: 'पांढरी माशी, तुडतुडे व फुलकिडे', hi: 'सफेद मक्खी, हरा तेला व थ्रिप्स' },
          symptoms: { en: 'Upward/downward leaf curling, yellowing, and sticky honeydew.', mr: 'पाने वाकडी होणे, कडा पिवळ्या होणे व चिकटा.', hi: 'पत्तियों का मुड़ना, पीलापन और चिपचिपा पदार्थ।' },
          prevention: { en: 'Yellow/blue sticky traps (8/acre) and avoid early synthetic pyrethroids.', mr: 'पिवळे/निळे चिकट सापळे लावा; सुरुवातीला कडक कीटकनाशके टाळा.', hi: 'पीले/नीले चिपचिपे ट्रैप लगाएं।' },
          management: { en: '5% neem extract early; consult KVK when nymphs/leaf cross ETL.', mr: '५% निंबोळी अर्क वापरा; आर्थिक नुकसानाची पातळी ओलांडल्यास केव्हीके सल्ला घ्या.', hi: '5% नीम अर्क या ETL से ऊपर KVK सलाह लें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 150, max: 185, label: '150–185 days' },
      indicators: { en: 'Bolls burst cleanly showing dry, fluffy white lint; pick during dry morning hours after dew dries.', mr: 'बोंडे पूर्ण उमलून पांढरा कापूस बाहेर येतो; दव सुकल्यावर वेचणी करा.', hi: 'टिंडे पूरी तरह खुलकर सफेद रुई दिखने लगती है; ओस सूखने के बाद चुनाई करें।' },
      expectedYieldPerAcre: { en: '6–9 quintals/acre (rainfed); 10–15 quintals/acre (irrigated)', mr: '६–९ क्विंटल/एकर (जिरायती); १०–१५ क्विंटल (बागायती)', hi: '6–9 क्विंटल/एकड़ (बारानी); 10–15 क्विंटल (सिंचित)', minQuintal: 6, maxQuintal: 15 },
      storageInstructions: { en: 'Dry kapas in shade/mild sun to <8% moisture and store in dry, ventilated rooms away from soil.', mr: 'कापूस स्वच्छ कोरड्या खोलीत (<८% ओलावा) साठवा; कचरा वेगळा ठेवा.', hi: 'कपास को <8% नमी तक सुखाकर साफ व हवादार स्थान पर रखें।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Gujarat', 'Telangana', 'Andhra Pradesh', 'Madhya Pradesh', 'Punjab', 'Haryana', 'Rajasthan', 'Karnataka'],
      preferredIrrigation: ['drip', 'rainfed', 'canal', 'borewell'],
      minFarmSizeRecommendedAcres: 1.0
    },
    sourceReference: 'ICAR-CICR Nagpur / PDKV Akola / MPKV Rahuri'
  },

  {
    slug: 'sugarcane',
    category: 'cash_crops',
    botanicalFamily: 'Poaceae',
    image: '/assets/crops/sugarcane.svg',
    names: { en: 'Sugarcane', mr: 'ऊस', hi: 'गन्ना' },
    aliases: ['oos', 'ganna', 'co 86032', 'saccharum', 'adsali', 'suru'],
    scientificName: 'Saccharum officinarum',
    shortDescription: {
      en: 'Long-duration (12–18 months) high-biomass irrigated cash crop cultivated from healthy two/three-budded setts.',
      mr: '१२ ते १८ महिन्यांचे बागायती प्रमुख नगदी पीक; निरोगी बेणे (कांड्या) किंवा रोपांद्वारे लागवड.',
      hi: '12–18 महीने की सिंचित नकदी फसल, जो स्वस्थ गन्ना टुकड़ों या पौध से लगाई जाती है।'
    },
    season: {
      seasons: ['Year-round'],
      bestSowingMonths: { en: 'July–Aug (Adsali); Oct–Nov (Pre-seasonal); Jan–Feb (Suru)', mr: 'जुलै–ऑगस्ट (आडसाली); ऑक्टो–नोव्हें (पूर्वहंगामी); जाने–फेब्रु (सुरू)', hi: 'जुलाई–अगस्त (अड़साली); अक्तूबर–नवंबर (शरद); जनवरी–फरवरी (बसंत)' },
      temperatureC: { min: 20, max: 35, label: '20–35°C' },
      climate: { en: 'Warm tropical climate with high sunshine during growth and cool dry weather at ripening for higher sugar recovery.', mr: 'वाढीसाठी उबदार-दमट हवामान तर पक्वतेत थंड-कोरडे हवामान साखर उताऱ्यासाठी उत्तम.', hi: 'बढ़वार के लिए गर्म-आर्द्र व पकते समय ठंडा-शुष्क मौसम चीनी परता के लिए उत्तम।' },
      regionalVariations: {
        en: 'Maharashtra/Karnataka plant Suru, Pre-seasonal, and Adsali; UP/Bihar plant Autumn & Spring cane.',
        mr: 'पश्चिम महाराष्ट्र व कोल्हापूर-पुणे पट्ट्यात सुरू, पूर्वहंगामी व आडसाली लागवड.',
        hi: 'महाराष्ट्र व कर्नाटक में शुरू/अड़साली; यूपी व बिहार में शरद व बसंत गन्ना।'
      }
    },
    soil: {
      suitableTypes: ['Black Soil', 'Medium Black', 'Alluvial Soil', 'Clay Loam'],
      suitableTypesLabel: { en: 'Deep, fertile, well-drained Medium Black & Alluvial Soils', mr: 'खोल, सुपीक व उत्तम निचऱ्याची मध्यम काळी किंवा गाळाची जमीन', hi: 'गहरी, उपजाऊ व अच्छी जल निकास वाली दोमट व काली मिट्टी' },
      phMin: 6.5,
      phMax: 7.8,
      soilPreparation: {
        en: 'Subsoiling/deep ploughing (25–30 cm) + 2 harrowings; open deep ridges & furrows at 100–120 cm (or 150 cm paired-row for drip).',
        mr: 'खोल नांगरट (सबसॉयलरसह) करून ४ ते ५ फूट (१२०–१५० सें.मी.) अंतरावर सऱ्या पाडा.',
        hi: 'गहरी जुताई कर 120–150 सेमी दूरी पर गहरी नालियां (पट्टा विधि) तैयार करें।'
      },
      drainage: {
        en: 'Proper subsurface/surface drainage is critical to prevent salinity build-up and root rot.',
        mr: 'क्षारपड जमीन टाळण्यासाठी निचरा प्रणाली अत्यंत गरजेची.',
        hi: 'लवणीयता और जड़ सड़न से बचने हेतु उचित जल निकास अनिवार्य है।'
      }
    },
    seedInfo: {
      varieties: [
        { name: 'Co 86032 (Nira)', type: 'Mid-Late High Recovery', durationDays: '360–420', traits: 'Benchmark high sugar & tonnage variety' },
        { name: 'CoM 0265 (Phule 265)', type: 'Salinity/Drought Tolerant', durationDays: '360–420', traits: 'High cane tonnage for Maharashtra' },
        { name: 'Co 0238 / Co 11015', type: 'Early High Sugar', durationDays: '300–340', traits: 'Popular high-recovery varieties' }
      ],
      quantityPerAcre: { en: '10,000–12,000 two-budded setts/acre (~3–3.5 tonnes seed cane) or 5,500–6,000 single-eye seedlings', mr: '१०,०००–१२,००० दोन डोळ्यांची टिपरी (~३–३.५ टन बेणे) किंवा ५,५००–६,००० रोपे/एकर', hi: '10,000–12,000 दो-आंख के टुकड़े (~3–3.5 टन/एकड़) या 5,500–6,000 पौध' },
      treatment: {
        en: 'Use 9–10 month old disease-free nursery seed cane. Treat setts per VSI/KVK protocol (bio-slurry with Acetobacter + PSB after fungicide dip).',
        mr: '९–१० महिन्यांचे निरोगी बेणे निवडा; केव्हीके/VSI शिफारसीप्रमाणे बीजप्रक्रिया व ॲसिटोबॅक्टर/पीएसबी प्रक्रिया करा.',
        hi: '9–10 माह पुरानी रोगमुक्त नर्सरी से बीज लें; KVK/VSI सलाह अनुसार बीजोपचार व एसीटोबैक्टर करें।'
      },
      spacing: { en: '120 cm × 30 cm or 150 cm paired-row × 45 cm (seedlings)', mr: '१२० सें.मी. (४ फूट) किंवा १५० सें.मी. (५ फूट) पट्टा पद्धत', hi: '120–150 सेमी पट्टा/कतार अंतर' },
      depth: { en: '5–8 cm in furrow', mr: '५–८ सें.मी. सरीत', hi: '5–8 सेमी नाली में' },
      germinationDays: { min: 14, max: 25, label: '14–25 days (setts)' },
      seedCostEstimate: {
        available: true,
        minInrPerAcre: 10000,
        maxInrPerAcre: 18000,
        packNote: { en: 'Indicative nursery seed cane ~₹3,200–4,500/tonne (3.5 t/acre) or single-bud seedlings ~₹2.0–3.0/plant', mr: 'अंदाजे बेणे खर्च ~₹३,२००–४,५००/टन किंवा रोप ~₹२–३/रोप', hi: 'अनुमानित बीज गन्ना ~₹3,200–4,500/टन या पौध ~₹2–3/पौधा' },
        retailPrices: [
          { variety: 'Co 86032 / CoM 0265 Seedlings', packSize: 'Per seedling (nursery)', approxPriceInr: 2.5, unit: '₹/seedling', note: 'Indicative shade-net nursery rate' }
        ]
      }
    },
    waterAndFertilizer: {
      waterLevel: 'very_high',
      waterRequirementMm: '1800–2400 mm',
      waterLabel: { en: 'Very High (1,800–2,400 mm across 12–14 months; drip irrigation saves 40–50% water)', mr: 'खूप जास्त (१,८००–२,४०० मि.मी.; ठिबक सिंचनाने ४०–५०% पाणी वाचते)', hi: 'बहुत अधिक (1,800–2,400 मिमी; ड्रिप सिंचाई से 40–50% जल बचत)' },
      irrigationMethods: { en: 'Subsurface/Surface Drip (strongly recommended) / Furrow', mr: 'ठिबक सिंचन (अत्यंत उपयुक्त) / सरी सिंचन', hi: 'ड्रिप सिंचाई (सर्वोत्तम) / नाली सिंचाई' },
      fertilizerRecommendation: {
        en: 'VSI/MPKV Suru guideline: ~100 kg N, 45 kg P2O5, 45 kg K2O per acre in 4 splits up to earthing-up (120–150 DAP). Adjust per Soil Health Card.',
        mr: 'VSI/MPKV सुरू ऊस शिफारस: ~१०० किलो नत्र, ४५ किलो स्फुरद, ४५ किलो पालाश प्रति एकर (४ हप्त्यांत मोठ्या बांधणीपर्यंत). माती परीक्षणानुसार वापरा.',
        hi: 'VSI/ICAR दिशानिर्देश: ~100 किग्रा N, 45 किग्रा P2O5, 45 किग्रा K2O/एकड़ (मिट्टी चढ़ाने तक 4 किस्तों में)।'
      },
      organicOptions: { en: '8–10 tonnes FYM/compost/pressmud + Green manure (Sunhemp) + Acetobacter + PSB', mr: '८–१० टन शेणखत/प्रेसमड + ताग हिरवळीचे खत + ॲसिटोबॅक्टर', hi: '8–10 टन गोबर खाद/प्रेसमड + हरी खाद + एसीटोबैक्टर' },
      importantNutrients: { en: 'Nitrogen, Phosphorus, Potassium, Sulphur, Iron, Zinc, Silicon', mr: 'नत्र, स्फुरद, पालाश, गंधक, लोह, झिंक', hi: 'नाइट्रोजन, फास्फोरस, पोटाश, सल्फर, आयरन व जिंक' }
    },
    pestsAndDiseases: {
      diseases: [
        {
          name: { en: 'Red Rot & Whip Smut', mr: 'लाल कूज व चाबूक काणी', hi: 'लाल सड़न (रेड रॉट) व कंडुआ' },
          symptoms: { en: 'Reddened internal pith with white cross-bands (alcohol odor) or black whip-like shoot.', mr: 'ऊस चिरल्यास आत लालसर गाभा व पांढरे पट्टे किंवा काळा चाबूक.', hi: 'गन्ना चीरने पर सफेद धारी के साथ लाल गूदा या काला चाबुक।' },
          prevention: { en: 'Hot-water/moist-air treated nursery seed and resistant varieties (Co 86032).', mr: 'रोगमुक्त रोपवाटिकेतील बेणे व पीक फेरपालट.', hi: 'रोगमुक्त नर्सरी बीज व फसल चक्र।' },
          management: { en: 'Uproot and burn affected clumps immediately; avoid ratooning infected fields.', mr: 'रोगग्रस्त बेटे तात्काळ उपटून नष्ट करा; खोडवा ठेवू नका.', hi: 'प्रभावित थान तुरंत उखाड़कर नष्ट करें; पेड़ी न रखें।' }
        },
        {
          name: { en: 'Pokkah Boeng', mr: 'पोक्का बोईंग', hi: 'पोक्का बोइंग' },
          symptoms: { en: 'Chlorotic twisted top leaves and knife-cut lesions on upper stalk.', mr: 'शेंड्याची पाने पिवळी पडून गुंडाळली जातात.', hi: 'ऊपरी पत्तियां पीली होकर मुड़ जाती हैं।' },
          prevention: { en: 'Avoid excess nitrogen during monsoon.', mr: 'पावसाळ्यात अतिरिक्त नत्र देऊ नका.', hi: 'मानसून में अधिक नाइट्रोजन न दें।' },
          management: { en: 'Consult VSI/KVK for recommended fungicide if spindle rots.', mr: 'शेंडा कुजत असल्यास VSI/केव्हीके सल्ला घ्या.', hi: 'शीर्ष सड़न होने पर VSI/KVK परामर्श लें।' }
        }
      ],
      pests: [
        {
          name: { en: 'Early Shoot Borer & Internode Borer', mr: 'खोडकीड व कांडी कीड', hi: 'अगेती तना छेदक व पोरी छेदक' },
          symptoms: { en: 'Dead hearts in young shoots (1–3 months) or bored holes in internodes.', mr: 'लहान पिकात गाभा वाळणे किंवा कांड्यांवर छिद्रे.', hi: 'नए पौधों का गोभ सूखना या गन्ने की पोरियों में छेद।' },
          prevention: { en: 'Trash mulching in furrows, light earthing-up at 45 DAP, pheromone traps.', mr: 'पाचटाचे आच्छादन, ४५ दिवसांनी भर लावणे व कामगंध सापळे.', hi: 'पत्ती मल्चिंग, 45 दिन पर मिट्टी चढ़ाना व फेरोमोन ट्रैप।' },
          management: { en: 'Release Trichogramma chilonis cards at 15-day intervals or consult KVK.', mr: 'ट्रायकोकार्ड सोडा किंवा केव्हीके सल्ला घ्या.', hi: 'ट्राइकोग्रामा कार्ड लगाएं या KVK सलाह लें।' }
        },
        {
          name: { en: 'Woolly Aphid & Whitefly', mr: 'लोकरी मावा व पांढरी माशी', hi: 'ऊनी माहू व सफेद मक्खी' },
          symptoms: { en: 'White waxy aphid colonies on leaf undersides with black sooty mold.', mr: 'पानांच्या खाली पांढरा लोकरीसारखा मावा व काळी बुरशी.', hi: 'पत्तियों के नीचे सफेद रूई जैसा माहू और काली फफूंद।' },
          prevention: { en: 'Paired-row planting for airflow; avoid excessive water/N.', mr: 'पट्टा पद्धतीने लागवड व संतुलित पाणी-खते.', hi: 'पट्टा बुवाई व संतुलित सिंचाई/उर्वरक।' },
          management: { en: 'Conserve/release Dipha aphidivora or Micromus predators; consult KVK.', mr: 'डिफा अळी व मायक्रोमस मित्र कीटक सोडा; केव्हीके मार्गदर्शन घ्या.', hi: 'मित्र कीट (डिफा/माइक्रोमस) छोड़ें व KVK सलाह लें।' }
        }
      ]
    },
    harvest: {
      durationDays: { min: 300, max: 450, label: '300–450 days (10–15 months; Adsali up to 18 months)' },
      indicators: { en: 'Brix reading >18–20%, metallic sound on tapping, drying lower leaves.', mr: 'ब्रिक्स रिडिंग १८–२०% पेक्षा जास्त व ऊस वाजवल्यास खणखणीत आवाज.', hi: 'ब्रिक्स रीडिंग 18–20% से ऊपर, निचली पत्तियां सूखना व ठोकने पर धातु जैसी आवाज।' },
      expectedYieldPerAcre: { en: '40–60 tonnes/acre (Suru); 55–75 tonnes/acre (Pre-seasonal/Adsali)', mr: '४०–६० टन/एकर (सुरू); ५५–७५ टन (पूर्वहंगामी/आडसाली)', hi: '40–60 टन/एकड़ (शुरू); 55–75 टन (अड़साली/शरद)', minQuintal: 400, maxQuintal: 750 },
      storageInstructions: { en: 'Supply to sugar mill within 24–48 hours of cutting to prevent sucrose inversion loss.', mr: 'तोडणीनंतर २४–४८ तासांत साखर कारखान्यास पाठवा.', hi: 'कटाई के 24–48 घंटे के भीतर मिल भेजें ताकि चीनी परता न घटे।' }
    },
    suitabilityProfile: {
      suitableStates: ['Maharashtra', 'Uttar Pradesh', 'Karnataka', 'Tamil Nadu', 'Gujarat', 'Bihar', 'Andhra Pradesh', 'Punjab', 'Haryana'],
      preferredIrrigation: ['drip', 'canal', 'borewell'],
      minFarmSizeRecommendedAcres: 1.0
    },
    sourceReference: 'VSI Pune / ICAR-SBI Coimbatore / MPKV Rahuri'
  }
];
