/**
 * Reviewed Agricultural Knowledge Base for KrishiSetu RAG & AI Crop Detective.
 * Sources: ICAR Indian Institute of Horticultural Research (IIHR), MPKV Rahuri Package of Practices,
 * TNAU Agritech Portal, IMD Agromet Advisories, and CIBRC label safety guidelines.
 */

export const AGRI_KNOWLEDGE_BASE = [
  {
    id: 'KB-DIS-01',
    topic: 'disease',
    crop: 'Tomato',
    title: 'Tomato Early Blight (Alternaria solani) Management',
    source: 'ICAR-IIHR / MPKV Rahuri Crop Protection Bulletin',
    keywords: ['tomato', 'early blight', 'alternaria', 'target', 'concentric', 'rings', 'lower leaves', 'brown', 'yellowing', 'टोमॅटो', 'लवकर करपा', 'करपा', 'गोलाकार', 'ठिपके', 'टमाटर', 'अगेती झुलसा'],
    en: 'Alternaria solani causes dark brown target-board concentric rings first on older lower leaves with surrounding yellow halos. Remove heavily infected lower leaves, avoid overhead sprinklers, maintain 60 cm plant spacing, and consult local KVK before spraying recommended contact fungicides like Mancozeb 75% WP or Copper Oxychloride per CIBRC label.',
    mr: 'अल्टरनेरिया सोलानीमुळे जुन्या खालच्या पानांवर गोलाकार वलय असलेले तपकिरी डाग आणि भोवती पिवळे वलय दिसतात. संक्रमित खालची पाने काढून नष्ट करा, तुषार सिंचन टाळून ठिबक सिंचन वापरा, आणि केव्हीके (KVK) तज्ज्ञांच्या सल्ल्याने शिफारस केलेले बुरशीनाशक फवारा.'
  },
  {
    id: 'KB-DIS-02',
    topic: 'disease',
    crop: 'Tomato',
    title: 'Tomato & Potato Late Blight (Phytophthora infestans)',
    source: 'ICAR-CPRI Shimla / ICAR-IIHR Late Blight Advisory',
    keywords: ['tomato', 'potato', 'late blight', 'phytophthora', 'water-soaked', 'white mold', 'underside', 'humid', 'rain', 'टोमॅटो', 'बटाटा', 'उशिरा करपा', 'पांढरी बुरशी', 'दमट', 'पाऊस', 'आलू', 'पछेती झुलसा'],
    en: 'Phytophthora infestans causes rapid water-soaked dark lesions that enlarge in cool humid weather (>80% RH, 15-24°C), with white cottony growth visible on leaf undersides in the morning. Stop working in wet foliage, improve field drainage, remove volunteer solanaceous plants, and use systemic+contact protection advised by an agronomist.',
    mr: 'फायटोप्थोरा इन्फेस्टन्समुळे थंड व दमट हवामानात (>80% आर्द्रता) पानांवर वेगाने पसरणारे काळपट पाणीदार डाग पडतात व सकाळी पानाच्या खालच्या बाजूला पांढरी बुरशी दिसते. ओल्या शेतात कामे टाळा, पाण्याचा निचरा सुधारा व कृषी अधिकाऱ्यांच्या सल्ल्याने प्रणालीगत बुरशीनाशक वापरा.'
  },
  {
    id: 'KB-DIS-03',
    topic: 'disease',
    crop: 'Tomato',
    title: 'Tomato Bacterial Spot (Xanthomonas campestris)',
    source: 'ICAR Vegetable Disease Compendium',
    keywords: ['tomato', 'bacterial spot', 'xanthomonas', 'greasy', 'scab', 'fruit spots', 'streptocycline', 'copper', 'जीवाणूजन्य ठिपके', 'तेलकट', 'टोमॅटो', 'फळांवर डाग'],
    en: 'Xanthomonas campestris produces small (2-3 mm) greasy water-soaked leaf spots, scorched leaf margins, and raised corky scabs on green fruits. Use certified disease-free seed, avoid handling wet plants, avoid high-pressure overhead spraying that splashes bacteria, and consult KVK regarding approved copper + bactericide sprays.',
    mr: 'झँथोमोनास कॅम्पेस्ट्रिसमुळे पानांवर लहान (२-३ मिमी) तेलकट डाग व फळांवर खडबडीत फोडांसारखे डाग पडतात. प्रमाणित रोगमुक्त बियाणे वापरा, पाने ओली असताना हाताळणी टाळा आणि केव्हीके सल्ल्याने कॉपर आधारित फवारणी करा.'
  },
  {
    id: 'KB-DIS-04',
    topic: 'disease',
    crop: 'Potato',
    title: 'Potato Early Blight (Alternaria solani)',
    source: 'ICAR-Central Potato Research Institute (CPRI)',
    keywords: ['potato', 'early blight', 'alternaria', 'tubers', 'dark lesions', 'sunken', 'बटाटा', 'लवकर करपा', 'आलू', 'अगेती झुलसा'],
    en: 'Potato Early Blight shows angular dark-brown concentric lesions bounded by leaf veins and sunken dark spots on tubers. Maintain balanced nitrogen and potash fertilization because nutrient-stressed plants suffer faster blight spread, and follow 2-3 year crop rotation with cereals or pulses.',
    mr: 'बटाट्यावरील लवकर करप्यात पानांच्या शिरांमध्ये मर्यादित गोलाकार तपकिरी डाग दिसतात. संतुलित नत्र व पालाश खत व्यवस्थापन ठेवा आणि तृणधान्य किंवा कडधान्य पिकांसोबत २-३ वर्षे पीक फेरपालट करा.'
  },
  {
    id: 'KB-DIS-05',
    topic: 'disease',
    crop: 'Corn',
    title: 'Maize / Corn Common Rust (Puccinia sorghi)',
    source: 'ICAR-IIMR Maize Pathology Guide',
    keywords: ['corn', 'maize', 'rust', 'common rust', 'puccinia', 'pustules', 'orange', 'reddish brown', 'powdery', 'मका', 'तांबेरा', 'मक्का', 'गेरुआ'],
    en: 'Puccinia sorghi causes elongated cinnamon-brown to orange powdery pustules on both upper and lower maize leaf surfaces, turning dark brown as plants mature. Grow resistant hybrids, avoid late sowing in cool humid valleys, and spray only when pustules appear early before tasseling under KVK guidance.',
    mr: 'पक्सिनिया सोर्घीमुळे मक्याच्या पानांच्या दोन्ही बाजूला तपकिरी-नारंगी पावडरसारखे पुरळ (तांबेरा) दिसतात. रोगप्रतिकारक संकरित वाण निवडा, पेरणी वेळेत करा आणि तुरा येण्यापूर्वी जास्त प्रादुर्भाव असल्यास केव्हीके सल्ल्याने फवारणी करा.'
  },
  {
    id: 'KB-DIS-06',
    topic: 'disease',
    crop: 'General',
    title: 'Healthy Crop Preventive Scouting Protocol',
    source: 'ICAR Integrated Pest & Disease Management (IPM)',
    keywords: ['healthy', 'prevention', 'scouting', 'monitoring', 'spacing', 'field sanitation', 'निरोगी', 'निरीक्षण', 'स्वच्छता', 'प्रतिबंध'],
    en: 'For healthy fields, inspect 10-15 random plants twice weekly checking leaf undersides and new shoots, keep bunds free of weed hosts, sanitize pruning tools, maintain proper spacing for airflow, and avoid preventive spraying when zero symptoms are observed.',
    mr: 'निरोगी पिकात आठवड्यातून दोनदा १०-१५ झाडांची पानांच्या खालच्या बाजूने तपासणी करा, बांध तणमुक्त ठेवा, योग्य अंतर राखा आणि रोगाची लक्षणे नसताना विनाकारण रासायनिक फवारणी टाळा.'
  },
  {
    id: 'KB-SOIL-01',
    topic: 'soil',
    crop: 'General',
    title: 'Soil pH Interpretation & Correction (Acidic vs Alkaline)',
    source: 'ICAR-IISS Soil Health Card Manual',
    keywords: ['soil', 'ph', 'acidic', 'alkaline', 'sodic', 'lime', 'gypsum', 'amendment', 'salinity', 'माती', 'सामू', 'आम्ल', 'क्षारयुक्त', 'चुनखडी', 'जिप्सम', 'मिट्टी'],
    en: 'Optimal soil pH for most crops is 6.0-7.5. Below pH 5.5 (acidic), phosphorus gets fixed and aluminum toxicity increases; agricultural lime helps correct acidity based on soil lab buffer pH. Above pH 8.2 (alkaline/sodic), iron/zinc lock up; gypsum combined with organic manure and leaching drainage is used per Soil Health Card.',
    mr: 'बहुतांश पिकांसाठी मातीचा योग्य सामू (pH) ६.० ते ७.५ असावा. सामू ५.५ पेक्षा कमी असल्यास (आम्लधर्मी) माती परीक्षणानुसार चुना वापरतात; तर ८.२ पेक्षा जास्त (क्षारयुक्त/चोपण) असल्यास जिप्सम, शेणखत व निचरा प्रणाली वापरली जाते.'
  },
  {
    id: 'KB-SOIL-02',
    topic: 'soil',
    crop: 'General',
    title: 'Black Cotton Soil (Vertisol) Water & Structure Management',
    source: 'MPKV Rahuri / ICAR-NBSS&LUP Maharashtra Soil Bulletin',
    keywords: ['black soil', 'regur', 'vertisol', 'cracks', 'drainage', 'heavy clay', 'काळी माती', 'चोपण', 'निचरा', 'काली मिट्टी'],
    en: 'Deep black Vertisols swell when wet, drain slowly, and shrink forming deep cracks when dry. Use broad-bed furrow (BBF) or ridge-and-furrow beds to prevent waterlogging during heavy monsoon rain, incorporate farmyard manure (FYM) or green manure to improve porosity, and irrigate before deep cracking damages roots.',
    mr: 'काळी कसदार जमीन पाणी धरून ठेवते पण जास्त पावसाने पाणी साचते आणि कोरडी झाल्यावर भेगा पडतात. पावसाळ्यात निचऱ्यासाठी सरी-वरंबा किंवा बीबीएफ (BBF) पद्धत वापरा आणि सेंद्रिय/शेणखत टाकून पोत सुधारा.'
  },
  {
    id: 'KB-SOIL-03',
    topic: 'soil',
    crop: 'General',
    title: 'Organic Carbon & Soil Testing Schedule',
    source: 'ICAR Soil Health Management Guidelines',
    keywords: ['soil test', 'organic carbon', 'sample', 'lab', 'fym', 'compost', 'vermicompost', 'green manure', 'dhaincha', 'sunhemp', 'माती परीक्षण', 'सेंद्रिय कर्ब', 'शेणखत', 'कंपोस्ट', 'धैंचा', 'ताग', 'हिरवळी'],
    en: 'Collect composite soil samples (15 cm root-zone depth from 8-10 zig-zag spots across the field, after harvest and before basal fertilizer). Healthy tropical soils benefit from 0.5-0.75%+ organic carbon built via FYM, compost, vermicompost, crop residue mulching, and green manuring (dhaincha/sunhemp).',
    mr: 'हंगामापूर्वी शेतातील ८-१० ठिकाणांहून १५ सेमी खोलीवरून मातीचा नमुना एकत्र करून प्रयोगशाळेत तपासावा. मातीतील सेंद्रिय कर्ब वाढवण्यासाठी शेणखत, गांडूळखत, पिकांचे अवशेष आच्छादन व धैंचा/ताग हिरवळीचे खत वापरावे.'
  },
  {
    id: 'KB-IRR-01',
    topic: 'irrigation',
    crop: 'General',
    title: 'Drip Irrigation & Mulching Best Practices',
    source: 'ICAR-NCID / PMKSY Micro-Irrigation Guide',
    keywords: ['irrigation', 'drip', 'mulching', 'water saving', 'moisture', 'flowering', 'fruit set', 'सिंचन', 'ठिबक', 'आच्छादन', 'मल्चिंग', 'ओलावा', 'पाण्याचा ताण', 'फुलोरा', 'शेंगा', 'सिंचाई'],
    en: 'Drip irrigation saves 40-60% water vs flood irrigation, reduces weed pressure, and keeps leaves dry—lowering foliar fungal diseases like Early and Late Blight. Moisture stress is most critical during germination, flowering, and fruit/pod filling. Pair drip with plastic or organic straw mulch to cut evaporation.',
    mr: 'ठिबक सिंचनामुळे पाण्याची ४०-६०% बचत होते व पाने कोरडी राहिल्याने करपा रोगाचा प्रादुर्भाव कमी होतो. उगवण, फुलोरा आणि फळ/शेंगा भरण्याच्या अवस्थेत पाण्याचा ताण पडू देऊ नका; सोबत सेंद्रिय किंवा मल्चिंग पेपर आच्छादन वापरा.'
  },
  {
    id: 'KB-IRR-02',
    topic: 'irrigation',
    crop: 'General',
    title: 'Drainage & Waterlogging Prevention',
    source: 'IMD Agromet / ICAR Water Management',
    keywords: ['waterlogging', 'drainage', 'heavy rain', 'flood', 'root rot', 'skip irrigation', 'पाणी साचणे', 'पाणी साचून', 'पाणी साचलेल्या', 'निचरा', 'मुळकुज', 'अतिवृष्टी'],
    en: 'Standing water for >24 hours starves roots of oxygen and triggers Phytophthora/Pythium root rot and wilting. Skip irrigation whenever >50-70% rain probability or >10 mm rainfall is forecast, clear field surface drainage channels before monsoon storms, and avoid urea topdressing into stagnant water.',
    mr: 'शेतात २४ तासांपेक्षा जास्त पाणी साचल्यास मुळांना ऑक्सिजन न मिळून मूळकुज व मर रोग वाढतो. जास्त पावसाचा अंदाज असल्यास सिंचन पुढे ढकला, चर काढून अतिरिक्त पाण्याचा निचरा करा व साचलेल्या पाण्यात युरिया टाकणे टाळा.'
  },
  {
    id: 'KB-FERT-01',
    topic: 'fertilizer',
    crop: 'General',
    title: 'NPK Balanced Nutrition & Split Nitrogen Application',
    source: 'ICAR Nutrient Management Handbook',
    keywords: ['fertilizer', 'npk', 'nitrogen', 'urea', 'phosphorus', 'dap', 'potash', 'mop', 'split', 'खत', 'नत्र', 'स्फुरद', 'पालाश', 'युरिया', 'डीपीए', 'उर्वरक'],
    en: 'Apply full Phosphorus (DAP/SSP) and Potash (MOP) as basal dose near root zones, while splitting Nitrogen (Urea) into 2-3 stages (basal, vegetative/tillering, flowering) to minimize leaching losses. Excess nitrogen produces lush soft foliage that attracts sucking pests and fungal blight. Base exact kg/acre quantities on a Soil Health Card.',
    mr: 'स्फुरद (DAP/SSP) आणि पालाश (MOP) लागवडीच्या वेळी मुळाजवळ द्यावे, तर नत्र (युरिया) २-३ हप्त्यांत विभागून द्यावे. अति युरियामुळे पिकाची शाकीय वाढ कोवळी होऊन रसशोषक किडी व बुरशीजन्य रोगांचा धोका वाढतो; अचूक मात्रेसाठी माती परीक्षण अहवाल पाहावा.'
  },
  {
    id: 'KB-FERT-02',
    topic: 'fertilizer',
    crop: 'General',
    title: 'Secondary & Micronutrient Deficiency Signs (Zn, Fe, B, Mg, Ca)',
    source: 'ICAR Micronutrient Atlas / TNAU Agritech',
    keywords: ['zinc', 'iron', 'boron', 'calcium', 'magnesium', 'micronutrient', 'chlorosis', 'yellow', 'blossom end rot', 'सूक्ष्म अन्नद्रव्ये', 'झिंक', 'लोह', 'बोरॉन', 'कॅल्शियम', 'पाने पिवळी'],
    en: 'Interveinal yellowing on young upper leaves in calcareous/high-pH soils often indicates Iron or Zinc deficiency (whereas Nitrogen deficiency yellows older lower leaves first). Blossom-end rot in tomato is linked to uneven watering reducing Calcium uptake. Boron aids pollination/fruit set. Confirm deficiencies via soil/leaf test before applying chelated micronutrients.',
    mr: 'नवीन वरच्या पानांच्या शिरांमधील भाग पिवळा पडणे लोह किंवा झिंक कमतरतेचे लक्षण असू शकते (तर नत्र कमतरतेत जुनी खालची पाने आधी पिवळी पडतात). टोमॅटोच्या खालच्या टोकावर सड अनियमित पाणी व कॅल्शियम कमतरतेमुळे होते; अचूक उपचारासाठी माती/पान तपासणी करा.'
  },
  {
    id: 'KB-PEST-01',
    topic: 'pest',
    crop: 'General',
    title: 'Sucking Pests (Whitefly, Aphids, Thrips, Jassids) IPM',
    source: 'ICAR-NCIPM Integrated Pest Management',
    keywords: ['pest', 'insect', 'aphid', 'whitefly', 'thrips', 'jassid', 'leaf curl', 'virus', 'yellow sticky trap', 'neem oil', 'कीड', 'पांढरी माशी', 'मावा', 'फुलकिडे', 'तुडतुडे', 'निंबोळी अर्क'],
    en: 'Sucking pests weaken plants and transmit viruses (such as Tomato Leaf Curl Virus by whiteflies). Install 10-12 yellow/blue sticky traps per acre for monitoring and early trapping, conserve natural predators (ladybird beetles, chrysoperla), and spray Azadirachtin (neem oil) in the evening before escalating to CIBRC-recommended insecticides only above Economic Threshold Level (ETL).',
    mr: 'पांढरी माशी, मावा, फुलकिडे व तुडतुडे रस शोषून पर्णगुच्छ/विषाणूजन्य रोग पसरवतात. नियंत्रणासाठी एकरी १०-१२ पिवळे व निळे चिकट सापळे लावा, मित्रकिडींचे रक्षण करा, आणि आर्थिक नुकसान पातळी (ETL) ओलांडल्यास केव्हीके सल्ल्याने निंबोळी अर्क किंवा शिफारस केलेली कीटकनाशके फवारा.'
  },
  {
    id: 'KB-PEST-02',
    topic: 'pest',
    crop: 'General',
    title: 'Chewing Caterpillars, Fruit Borer & Fall Armyworm IPM',
    source: 'ICAR-NCIPM / MPKV Rahuri Entomological Advisory',
    keywords: ['borer', 'caterpillar', 'bollworm', 'armyworm', 'fall armyworm', 'helicoverpa', 'pheromone trap', 'bt', 'अळी', 'फळ पोखरणाऱ्या अळी', 'लष्करी अळी', 'कामगंध सापळे', 'सुंडी'],
    en: 'Monitor Helicoverpa fruit borer and Fall Armyworm (Spodoptera frugiperda in maize) using species-specific pheromone traps (4-5 traps/acre) and bird perches (10-15/acre). Collect early egg masses and hand-pick damaged shoots/fruits; target early instar larvae with biological agents (Bt, NPV) or local agri-extension approved sprays.',
    mr: 'फळ पोखरणाऱ्या अळी व मक्यावरील अमेरिकन लष्करी अळीच्या नियंत्रणासाठी एकरी ४-५ कामगंध सापळे (फेरोमोन ट्रॅप) आणि १०-१५ पक्षी थांबे लावा. अंडीपुंज नष्ट करा व सुरुवातीच्या अवस्थेत जैविक (Bt/NPV) किंवा कृषी विद्यापीठ शिफारस केलेली फवारणी करा.'
  },
  {
    id: 'KB-PEST-03',
    topic: 'pest',
    crop: 'General',
    title: 'Safe Pesticide Handling & PHI Precautions',
    source: 'Central Insecticides Board & Registration Committee (CIBRC)',
    keywords: ['spray safety', 'dosage', 'ppe', 'glove', 'mask', 'phi', 'harvest interval', 'bees', 'पवारणी काळजी', 'औषध मात्रा', 'विषबाधा', 'संरक्षक किट'],
    en: 'Always read the official CIBRC product label for exact crop-pest registration, dosage, and Pre-Harvest Interval (PHI). Never mix incompatible chemicals without jar testing, wear gloves/mask/goggles while spraying, spray downwind away from bees (evening preferred), and never suggest unverified chemical dosages.',
    mr: 'फवारणीपूर्वी बाटलीवरील अधिकृत लेबलवरील पिकांसाठीची शिफारस, मात्रा व काढणीपूर्व कालावधी (PHI) तपासा. हातमोजे व मास्क वापरा, मधमाशांचे संरक्षण करण्यासाठी संध्याकाळी फवारणी करा आणि तज्ज्ञांशिवाय दोन रसायने एकत्र करू नका.'
  },
  {
    id: 'KB-WTH-01',
    topic: 'weather',
    crop: 'General',
    title: 'Spraying Weather Windows (Wind, Rain & Humidity Rules)',
    source: 'IMD Gramin Krishi Mausam Sewa (GKMS)',
    keywords: ['spray window', 'wind', 'drift', 'rain wash-off', 'humidity', 'fog', 'dew', 'फवारणी हवामान', 'वारा', 'पाऊस', 'आर्द्रता', 'हवामान'],
    en: 'Do not spray when wind speed exceeds 15-20 km/h (high spray drift risk) or if rain is expected within 4-6 hours (wash-off wastes inputs). Ideal spraying occurs in calm early morning after dew dries or late afternoon when temperatures are below 32°C.',
    mr: 'वाऱ्याचा वेग १५-२० किमी/तास पेक्षा जास्त असल्यास किंवा पुढील ४-६ तासांत पावसाचा अंदाज असल्यास फवारणी टाळावी. दव सुकल्यानंतर सकाळी लवकर किंवा संध्याकाळी थंड हवेत (<३२°से) फवारणी करणे उत्तम.'
  },
  {
    id: 'KB-WTH-02',
    topic: 'weather',
    crop: 'General',
    title: 'Heatwave & Cold Wave Crop Stress Mitigation',
    source: 'IMD Agromet Advisories / ICAR-CRIDA',
    keywords: ['heatwave', 'heat stress', 'sunburn', 'frost', 'cold wave', 'temperature', 'mulch', 'उष्णतेची लाट', 'थंडी', 'दव', 'तापमान'],
    en: 'During heatwaves (>38-40°C), give light frequent irrigation in evenings, apply straw mulching to cool soil by 2-4°C, and avoid midday foliar sprays (leaf scorch risk). During cold waves (<8°C) or frost alerts, give light evening irrigation (high heat capacity protects roots) and smoke/cover nursery beds.',
    mr: 'उष्णतेच्या लाटेत (>३८-४०°से) संध्याकाळी हलके पाणी द्या, आच्छादन (मल्चिंग) वापरा व दुपारी फवारणी टाळा. कडाक्याच्या थंडीत (<८°से) पिकांचे दव/धुक्यापासून रक्षण करण्यासाठी सायंकाळी हलके सिंचन करा व रोपवाटिकेवर आच्छादन टाका.'
  },
  {
    id: 'KB-GEN-01',
    topic: 'general',
    crop: 'General',
    title: 'Seed Treatment & Nursery Hygiene',
    source: 'ICAR Seed Science / MPKV Practices',
    keywords: ['seed treatment', 'trichoderma', 'germination', 'damping off', 'nursery', 'बीजप्रक्रिया', 'ट्रायकोडर्मा', 'उगवण', 'मर रोग'],
    en: 'Treat seeds before sowing with bio-agents such as Trichoderma viride (4-10 g/kg seed) or recommended seed dressers to protect against seed-borne and soil-borne damping-off fungi. Raised solarized nursery beds improve seedling survival and reduce early root diseases.',
    mr: 'पेरणीपूर्वी बियाणास ट्रायकोडर्मा (४-१० ग्रॅम/किलो बियाणे) किंवा शिफारस केलेल्या जैविक/रासायनिक घटकांची बीजप्रक्रिया केल्यास उगवण चांगली होते व रोपवाटिकेतील मर रोग टळतो.'
  },
  {
    id: 'KB-GEN-02',
    topic: 'general',
    crop: 'Soybean',
    title: 'Soybean & Kharif Pulse Crop Management (Maharashtra)',
    source: 'MPKV Rahuri / ICAR-IISR Indore',
    keywords: ['soybean', 'rhizobium', 'kharif', 'pod', 'yellow mosaic', 'drainage', 'सोयाबीन', 'खरीप', 'रायझोबियम', 'पिवळा मोझॅक'],
    en: 'Inoculate soybean seeds with Rhizobium japonicum + PSB biofertilizer before sowing to boost nitrogen fixation. Plant on broad-bed furrows (BBF) for drainage, monitor girdle beetle and whitefly (Yellow Mosaic Virus vector), and harvest when 95% pods turn yellow-brown to avoid shattering.',
    mr: 'सोयाबीन पेरणीपूर्वी रायझोबियम व पीएसबी जिवाणू संवर्धकाची बीजप्रक्रिया करा, बीबीएफ (BBF) पद्धतीने लागवड करा, चक्रीभुंगा व पांढऱ्या माशीवर (पिवळा मोझॅक) लक्ष ठेवा व ९५% शेंगा पिवळसर-तपकिरी झाल्यावर काढणी करा.'
  },
  {
    id: 'KB-GEN-03',
    topic: 'general',
    crop: 'Onion',
    title: 'Onion Purple Blotch & Storage Curing Guidance',
    source: 'ICAR-DOGR Rajgurunagar (Pune)',
    keywords: ['onion', 'purple blotch', 'thrips', 'curing', 'lasalgaon', 'bulb', 'कांदा', 'करपा', 'सुकवणे', 'प्याज'],
    en: 'Onion Purple Blotch (Alternaria porri) thrives with thrips injury and high humidity—controlling thrips early sharply lowers blotch incidence. Stop irrigation 10-15 days before harvest and cure bulbs in shade for 10-15 days with intact 2-3 cm necks to reduce storage rot.',
    mr: 'कांद्यावरील फुलकिडे नियंत्रणात ठेवल्यास करपा (पर्पल ब्लॉच) रोगाचा धोका कमी होतो. काढणीपूर्वी १०-१५ दिवस पाणी बंद करा आणि कांदे सावलीत १०-१५ दिवस सुकवून (मान २-३ सेमी ठेवून) साठवल्यास सड कमी होते.'
  }
];
