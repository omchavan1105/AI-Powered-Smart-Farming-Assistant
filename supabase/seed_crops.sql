-- Idempotent seed script for Seed & Crop Knowledge Center (32 crops)
-- Safe to re-run: upserts crop_knowledge by slug, crop_varieties by (crop_id, variety_name),
-- and crop_growing_stages by (crop_id, stage_number).

BEGIN;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'wheat', 'Wheat', 'गहू', 'गेहूं',
  'Triticum aestivum', 'cereals', 'Poaceae',
  '/assets/crops/wheat.svg', ARRAY['Rabi']::TEXT[], ARRAY['Alluvial Soil', 'Black Soil', 'Medium Black', 'Clay Loam']::TEXT[],
  6, 7.5, 'moderate',
  110, 145,
  ARRAY['gehu', 'gahu', 'triticum', 'lokwan', 'sharbati']::TEXT[], '{"shortDescription":{"en":"Major Rabi cereal crop grown across irrigated and timely-sown plains of India for grain and straw.","mr":"रब्बी हंगामातील प्रमुख तृणधान्य पीक; सिंचन व वेळेवर पेरणीसाठी उत्तम.","hi":"भारत की प्रमुख रबी अनाज फसल, जो सिंचित मैदानी क्षेत्रों में उगाई जाती है।"},"season":{"seasons":["Rabi"],"bestSowingMonths":{"en":"November (1st–3rd week)","mr":"नोव्हेंबर (पहिला ते तिसरा आठवडा)","hi":"नवंबर (पहला से तीसरा सप्ताह)"},"temperatureC":{"min":10,"max":25,"label":"10–25°C (cool vegetative, warm grain fill)"},"climate":{"en":"Cool, dry winter during tillering; moderate warmth (20–25°C) at maturity.","mr":"वाढीच्या काळात थंड व कोरडे हवामान; दाणे भरताना सौम्य उबदार वातावरण.","hi":"कल्ले निकलते समय ठंडा व शुष्क मौसम तथा दाने पकते समय हल्की गर्मी उपयुक्त।"},"regionalVariations":{"en":"Punjab/Haryana/UP sow by mid-Nov; Maharashtra/MP sow irrigated wheat in Nov and durum under restricted irrigation.","mr":"महाराष्ट्रात बागायती गहू नोव्हेंबर पहिल्या पंधरवड्यात पेरतात; उत्तर भारतात १५ नोव्हेंबरपर्यंत.","hi":"पंजाब, हरियाणा व यूपी में मध्य नवंबर तक; मध्य प्रदेश व महाराष्ट्र में नवंबर में बुवाई।"}},"soil":{"suitableTypes":["Alluvial Soil","Black Soil","Medium Black","Clay Loam"],"suitableTypesLabel":{"en":"Well-drained Clay Loam, Alluvial & Medium Black","mr":"मध्यम ते भारी काळी व गाळाची कसदार जमीन","hi":"दोमट, जलोढ़ व मध्यम काली मिट्टी"},"phMin":6,"phMax":7.5,"soilPreparation":{"en":"Prepare fine, firm seedbed with good moisture conservation; avoid heavy clods.","mr":"भुसभुशीत पण घट्ट वाफसा असलेली जमीन तयार करा; मोठे ढेकूळ फोडा.","hi":"अच्छी नमी के साथ भुरभुरी व समतल क्यारियां तैयार करें।"},"drainage":{"en":"Requires good surface drainage; waterlogging turns seedlings yellow.","mr":"पाण्याचा उत्तम निचरा आवश्यक; पाणी साचल्यास पीक पिवळे पडते.","hi":"उचित जल निकास आवश्यक; जलभराव से पौधे पीले पड़ते हैं।"}},"seedInfo":{"quantityPerAcre":{"en":"40–45 kg/acre (timely); 50 kg/acre (late)","mr":"४०–४५ किलो/एकर (वेळेवर); ५० किलो (उशिरा)","hi":"40–45 किग्रा/एकड़ (समय पर); 50 किग्रा (पछेती)"},"treatment":{"en":"Treat seed with Thiram/Carboxin or Trichoderma viride (4 g/kg) as per KVK/label before sowing to prevent loose smut and seed rot.","mr":"काणी व मर रोगाच्या प्रतिबंधासाठी केव्हीके सल्ल्याने ट्रायकोडर्मा (४ ग्रॅम/किलो) किंवा शिफारस केलेले बुरशीनाशक लावा.","hi":"कंडुआ और जड़ सड़न से बचाव हेतु KVK सलाह से ट्राइकोडर्मा या अनुशंसित बीजोपचार करें।"},"spacing":{"en":"20–22.5 cm row-to-row","mr":"२०–२२.५ सें.मी. ओळीतील अंतर","hi":"20–22.5 सेमी कतार से कतार"},"depth":{"en":"4–5 cm","mr":"४–५ सें.मी.","hi":"4–5 सेमी"},"germinationDays":{"min":5,"max":8,"label":"5–8 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":1600,"maxInrPerAcre":2400,"packNote":{"en":"Indicative certified seed cost ~₹40–55/kg (40 kg bag ~₹1,600–2,200)","mr":"अंदाजे प्रमाणित बियाणे दर ~₹४०–५५/किलो","hi":"अनुमानित प्रमाणित बीज लागत ~₹40–55/किग्रा"},"retailPrices":[{"variety":"HD 2967 / MACS 6222 (Certified)","packSize":"40 kg bag","approxPriceInr":1850,"unit":"₹/40 kg bag","note":"Indicative NSC/state seed estimate"},{"variety":"Lokwan (Lok-1) Certified","packSize":"40 kg bag","approxPriceInr":1950,"unit":"₹/40 kg bag","note":"Indicative retail estimate"}]}},"waterAndFertilizer":{"waterLevel":"moderate","waterRequirementMm":"400–500 mm","waterLabel":{"en":"Moderate (400–500 mm across 5–6 irrigations)","mr":"मध्यम (४००–५०० मि.मी., ५–६ पाळ्या)","hi":"मध्यम (400–500 मिमी, 5–6 सिंचाई)"},"irrigationMethods":{"en":"Border strip / Check basin / Sprinkler","mr":"सारा पद्धत / तुषार सिंचन","hi":"क्यारी / स्प्रिंकलर सिंचाई"},"fertilizerRecommendation":{"en":"ICAR general guideline: ~48 kg N, 24 kg P2O5, 16 kg K2O per acre (50% N + full P & K basal; 50% N at CRI stage 21 DAS). Adjust per Soil Health Card.","mr":"ICAR सर्वसाधारण शिफारस: प्रति एकर ~४८ किलो नत्र, २४ किलो स्फुरद, १६ किलो पालाश (पेरणीवेळी अर्धे नत्र + पूर्ण स्फुरद/पालाश; उरलेले नत्र २१ दिवसांनी). माती परीक्षणानुसार बदल करा.","hi":"ICAR सामान्य दिशानिर्देश: ~48 किग्रा N, 24 किग्रा P2O5, 16 किग्रा K2O/एकड़ (आधा N + पूरा P, K बुवाई पर; शेष N 21 दिन पर)। मृदा स्वास्थ्य कार्ड अनुसार समायोजित करें।"},"organicOptions":{"en":"4–5 tonnes FYM/acre + Azotobacter & PSB seed treatment","mr":"४–५ टन शेणखत/एकर + अझोटोबॅक्टर व पीएसबी","hi":"4–5 टन गोबर खाद/एकड़ + एजोटोबैक्टर व PSB"},"importantNutrients":{"en":"Nitrogen, Phosphorus, Potassium, Zinc (where deficient)","mr":"नत्र, स्फुरद, पालाश व झिंक","hi":"नाइट्रोजन, फास्फोरस, पोटाश व जिंक"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Wheat Rust (Yellow/Brown/Black)","mr":"तांबेरा रोग (पिवळा/तपकिरी)","hi":"गेहूं का रतुआ (पीला/भूरा)"},"symptoms":{"en":"Powdery yellow, orange, or brown pustules in stripes or scattered on leaves.","mr":"पानांवर पिवळ्या किंवा तपकिरी रंगाच्या पुळ्या व पावडर.","hi":"पत्तियों पर पीले या भूरे रंग के पाउडर जैसे धब्बे।"},"prevention":{"en":"Grow rust-resistant varieties like HD 2967, MACS 6222.","mr":"तांबेरा प्रतिकारक वाण (MACS 6222, HD 2967) वापरा.","hi":"रतुआ रोधी किस्में (HD 2967) चुनें।"},"management":{"en":"Consult KVK immediately if pustules appear before booting; avoid excess nitrogen.","mr":"सुरुवातीलाच केव्हीके सल्ल्याने शिफारस केलेली फवारणी करा.","hi":"प्रारंभिक लक्षण दिखने पर KVK की सलाह लें।"}},{"name":{"en":"Loose Smut","mr":"काणी रोग","hi":"अनावृत कंडुआ"},"symptoms":{"en":"Entire wheat ear turns into black powdery spore mass instead of grains.","mr":"लोंबीमध्ये दाण्यांऐवजी काळी भुकटी तयार होते.","hi":"बालियों में दानों की जगह काला चूर्ण बन जाता है।"},"prevention":{"en":"Use certified disease-free seed and pre-sowing seed treatment.","mr":"प्रमाणित बियाणे व बीजप्रक्रिया वापरा.","hi":"प्रमाणित बीज और बीजोपचार अपनाएं।"},"management":{"en":"Carefully uproot infected plants in paper bags and destroy away from field.","mr":"रोगग्रस्त झाडे पिशवीत झाकून उपटून नष्ट करा.","hi":"संक्रमित पौधों को थैली से ढककर उखाड़ें व नष्ट करें।"}}],"pests":[{"name":{"en":"Aphids (Mava)","mr":"मावा (एफिड्स)","hi":"माहू (चेपा)"},"symptoms":{"en":"Colonies suck sap from earheads and flag leaves, secreting sticky honeydew.","mr":"लोंबी व पानांतील रस शोषून चिकट स्त्राव सोडतात.","hi":"बालियों व पत्तियों से रस चूसकर चिपचिपा पदार्थ छोड़ते हैं।"},"prevention":{"en":"Timely sowing and conservation of ladybird beetles.","mr":"वेळेवर पेरणी करा व मित्र कीटक (ढालकिडा) जपा.","hi":"समय पर बुवाई और मित्र कीटों का संरक्षण।"},"management":{"en":"Monitor threshold (10 aphids/earhead); use neem extract or KVK-advised spray.","mr":"आर्थिक नुकसान पातळी ओलांडल्यास निंबोळी अर्क किंवा केव्हीके सल्ल्याने उपाय करा.","hi":"प्रकोप बढ़ने पर नीम अर्क या KVK अनुशंसित उपचार करें।"}},{"name":{"en":"Termites","mr":"वाळवी","hi":"दीमक"},"symptoms":{"en":"Plants dry up in patches; roots eaten underground.","mr":"झाडे पट्ट्यांमध्ये वाळतात व मुळे कुरतडलेली दिसतात.","hi":"पौधे सूख जाते हैं और जड़ें कटी दिखती हैं।"},"prevention":{"en":"Use only fully decomposed FYM; avoid raw crop residues.","mr":"फक्त चांगले कुजलेले शेणखत वापरा.","hi":"केवल अच्छी तरह सड़ी गोबर खाद ही प्रयोग करें।"},"management":{"en":"Light irrigation helps suppress termite activity; follow KVK soil guidance.","mr":"हलके पाणी दिल्याने वाळवी कमी होते; आवश्यकतेनुसार केव्हीके सल्ला घ्या.","hi":"हल्की सिंचाई और KVK सलाह अनुसार प्रबंधन करें।"}}]},"harvest":{"durationDays":{"min":110,"max":145,"label":"110–145 days"},"indicators":{"en":"Straw turns golden yellow and grains harden (~14–16% moisture).","mr":"काड सोनेरी पिवळे होऊन दाणे टणक होतात.","hi":"फसल सुनहरी पीली होकर दाने सख्त हो जाते हैं।"},"expectedYieldPerAcre":{"en":"16–22 quintals/acre (irrigated)","mr":"१६–२२ क्विंटल/एकर (बागायती)","hi":"16–22 क्विंटल/एकड़ (सिंचित)","minQuintal":16,"maxQuintal":22},"storageInstructions":{"en":"Sun-dry grains to <12% moisture and store in clean, dry airtight bins/bags.","mr":"दाणे <१२% ओलाव्यापर्यंत वाळवून स्वच्छ कोरड्या पोत्यात/कोठीत साठवा.","hi":"दानों को 12% से कम नमी तक सुखाकर साफ व सूखे भंडार में रखें।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Punjab","Haryana","Uttar Pradesh","Madhya Pradesh","Rajasthan","Gujarat","Bihar"],"preferredIrrigation":["canal","borewell","sprinkler"],"minFarmSizeRecommendedAcres":0.5}}'::jsonb, 'ICAR-IIWBR Karnal / MPKV Rahuri Package of Practices'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'HD 2967', 'Irrigated Timely', '135–145',
  'Maharashtra, Punjab, Haryana, Uttar Pradesh',
  '40–45 kg/acre (timely); 50 kg/acre (late)',
  1850, '40 kg bag',
  '₹/40 kg bag', 'Indicative NSC/state seed estimate',
  '{"traits":"Rust resistant, high yield (North India)"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'wheat'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'MACS 6222', 'Irrigated Timely', '115–125',
  'Maharashtra, Punjab, Haryana, Uttar Pradesh',
  '40–45 kg/acre (timely); 50 kg/acre (late)',
  1850, '40 kg bag',
  '₹/40 kg bag', 'Indicative NSC/state seed estimate',
  '{"traits":"MPKV/ARI Pune variety for Maharashtra"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'wheat'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Lok-1 (Lokwan)', 'Timely/Late', '110–120',
  'Maharashtra, Punjab, Haryana, Uttar Pradesh',
  '40–45 kg/acre (timely); 50 kg/acre (late)',
  1850, '40 kg bag',
  '₹/40 kg bag', 'Indicative NSC/state seed estimate',
  '{"traits":"Bold amber grain, widely preferred"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'wheat'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'NIDW 295 (Godavari)', 'Durum (Irrigated)', '115–125',
  'Maharashtra, Punjab, Haryana, Uttar Pradesh',
  '40–45 kg/acre (timely); 50 kg/acre (late)',
  1850, '40 kg bag',
  '₹/40 kg bag', 'Indicative NSC/state seed estimate',
  '{"traits":"Suitable for Peninsular India"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'wheat'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Requires good surface drainage; waterlogging turns seedlings yellow.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाण्याचा उत्तम निचरा आवश्यक; पाणी साचल्यास पीक पिवळे पडते.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। उचित जल निकास आवश्यक; जलभराव से पौधे पीले पड़ते हैं।'
FROM public.crop_knowledge WHERE slug = 'wheat'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Prepare fine, firm seedbed with good moisture conservation; avoid heavy clods. Incorporate well-decomposed farmyard manure or compost (4–5 tonnes FYM/acre + Azotobacter & PSB seed treatment). Ideal soil pH: 6–7.5.', 'भुसभुशीत पण घट्ट वाफसा असलेली जमीन तयार करा; मोठे ढेकूळ फोडा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (४–५ टन शेणखत/एकर + अझोटोबॅक्टर व पीएसबी). आदर्श मातीचा सामू (pH): 6–7.5.', 'अच्छी नमी के साथ भुरभुरी व समतल क्यारियां तैयार करें। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (4–5 टन गोबर खाद/एकड़ + एजोटोबैक्टर व PSB)। उपयुक्त मिट्टी का pH: 6–7.5।'
FROM public.crop_knowledge WHERE slug = 'wheat'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (40–45 kg/acre (timely); 50 kg/acre (late)). Recommended varieties: HD 2967, MACS 6222, Lok-1 (Lokwan). Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (४०–४५ किलो/एकर (वेळेवर); ५० किलो (उशिरा)). शिफारस केलेले वाण: HD 2967, MACS 6222, Lok-1 (Lokwan). पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (40–45 किग्रा/एकड़ (समय पर); 50 किग्रा (पछेती))। अनुशंसित किस्में: HD 2967, MACS 6222, Lok-1 (Lokwan)। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'wheat'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Treat seed with Thiram/Carboxin or Trichoderma viride (4 g/kg) as per KVK/label before sowing to prevent loose smut and seed rot.', 'काणी व मर रोगाच्या प्रतिबंधासाठी केव्हीके सल्ल्याने ट्रायकोडर्मा (४ ग्रॅम/किलो) किंवा शिफारस केलेले बुरशीनाशक लावा.', 'कंडुआ और जड़ सड़न से बचाव हेतु KVK सलाह से ट्राइकोडर्मा या अनुशंसित बीजोपचार करें।'
FROM public.crop_knowledge WHERE slug = 'wheat'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (November (1st–3rd week))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during November (1st–3rd week) at spacing 20–22.5 cm row-to-row and depth 4–5 cm. Expected emergence in 5–8 days.', 'नोव्हेंबर (पहिला ते तिसरा आठवडा) मध्ये २०–२२.५ सें.मी. ओळीतील अंतर अंतरावर आणि ४–५ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 5–8 days.', 'नवंबर (पहला से तीसरा सप्ताह) में 20–22.5 सेमी कतार से कतार की दूरी और 4–5 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 5–8 days।'
FROM public.crop_knowledge WHERE slug = 'wheat'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Moderate (400–500 mm across 5–6 irrigations). Preferred methods: Border strip / Check basin / Sprinkler. Avoid both moisture stress during flowering and prolonged waterlogging.', 'मध्यम (४००–५०० मि.मी., ५–६ पाळ्या). योग्य पद्धती: सारा पद्धत / तुषार सिंचन. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'मध्यम (400–500 मिमी, 5–6 सिंचाई)। उपयुक्त विधियां: क्यारी / स्प्रिंकलर सिंचाई। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'wheat'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–61)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR general guideline: ~48 kg N, 24 kg P2O5, 16 kg K2O per acre (50% N + full P & K basal; 50% N at CRI stage 21 DAS). Adjust per Soil Health Card. Key nutrients: Nitrogen, Phosphorus, Potassium, Zinc (where deficient).', 'ICAR सर्वसाधारण शिफारस: प्रति एकर ~४८ किलो नत्र, २४ किलो स्फुरद, १६ किलो पालाश (पेरणीवेळी अर्धे नत्र + पूर्ण स्फुरद/पालाश; उरलेले नत्र २१ दिवसांनी). माती परीक्षणानुसार बदल करा. महत्त्वाची पोषकद्रव्ये: नत्र, स्फुरद, पालाश व झिंक.', 'ICAR सामान्य दिशानिर्देश: ~48 किग्रा N, 24 किग्रा P2O5, 16 किग्रा K2O/एकड़ (आधा N + पूरा P, K बुवाई पर; शेष N 21 दिन पर)। मृदा स्वास्थ्य कार्ड अनुसार समायोजित करें। प्रमुख पोषक तत्व: नाइट्रोजन, फास्फोरस, पोटाश व जिंक।'
FROM public.crop_knowledge WHERE slug = 'wheat'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'wheat'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–116 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Wheat Rust (Yellow/Brown/Black), Loose Smut and Aphids (Mava), Termites. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. तांबेरा रोग (पिवळा/तपकिरी), काणी रोग आणि मावा (एफिड्स), वाळवी साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। गेहूं का रतुआ (पीला/भूरा), अनावृत कंडुआ तथा माहू (चेपा), दीमक की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'wheat'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 46–102',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'wheat'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 110–145',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Straw turns golden yellow and grains harden (~14–16% moisture). Expected yield estimate: 16–22 quintals/acre (irrigated).', 'काड सोनेरी पिवळे होऊन दाणे टणक होतात. अपेक्षित उत्पादन अंदाज: १६–२२ क्विंटल/एकर (बागायती).', 'फसल सुनहरी पीली होकर दाने सख्त हो जाते हैं। अनुमानित उपज: 16–22 क्विंटल/एकड़ (सिंचित)।'
FROM public.crop_knowledge WHERE slug = 'wheat'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Sun-dry grains to <12% moisture and store in clean, dry airtight bins/bags.', 'दाणे <१२% ओलाव्यापर्यंत वाळवून स्वच्छ कोरड्या पोत्यात/कोठीत साठवा.', 'दानों को 12% से कम नमी तक सुखाकर साफ व सूखे भंडार में रखें।'
FROM public.crop_knowledge WHERE slug = 'wheat'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'rice', 'Rice (Paddy)', 'भात (तांदूळ)', 'धान (चावल)',
  'Oryza sativa', 'cereals', 'Poaceae',
  '/assets/crops/rice.svg', ARRAY['Kharif', 'Rabi']::TEXT[], ARRAY['Clay Soil', 'Clay Loam', 'Alluvial Soil', 'Laterite Soil']::TEXT[],
  5.5, 7, 'very_high',
  115, 150,
  ARRAY['paddy', 'dhan', 'chawal', 'bhat', 'indrayani', 'basmati', 'kolam', 'oryza']::TEXT[], '{"shortDescription":{"en":"Staple Kharif food grain crop suited to high-rainfall regions, coastal belts, and canal-irrigated plains.","mr":"जास्त पावसाच्या व कालवा सिंचन भागातील प्रमुख खरीप अन्नधान्य पीक.","hi":"अधिक वर्षा और सिंचित क्षेत्रों की प्रमुख खरीफ खाद्यान्न फसल।"},"season":{"seasons":["Kharif","Rabi"],"bestSowingMonths":{"en":"June–July (Kharif nursery); Dec–Jan (Summer/Rabi paddy)","mr":"जून–जुलै (खरीप रोपवाटिका); डिसें–जाने (उन्हाळी भात)","hi":"जून–जुलाई (खरीफ नर्सरी); दिसंबर–जनवरी (रबी/गर्मी धान)"},"temperatureC":{"min":21,"max":35,"label":"21–35°C (warm & humid)"},"climate":{"en":"Hot and humid climate with assured water or 1,000+ mm monsoon rainfall.","mr":"उष्ण व दमट हवामान आणि भरपूर पाऊस किंवा खात्रीशीर पाणी.","hi":"गर्म एवं आर्द्र जलवायु व भरपूर जल उपलब्धता।"},"regionalVariations":{"en":"Konkan/Western Ghats grow Indrayani & Sahyadri; Punjab/Haryana grow Basmati & PR varieties; Coastal South grows Rabi paddy.","mr":"कोकण व मावळात इंद्रायणी, सह्याद्री वाण; पूर्व विदर्भात साकोली व सिंदखेड वाण.","hi":"कोंकण में इंद्रायणी; पंजाब/हरियाणा में बासमती व PR किस्में; पूर्वी व दक्षिणी भारत में रबी धान।"}},"soil":{"suitableTypes":["Clay Soil","Clay Loam","Alluvial Soil","Laterite Soil"],"suitableTypesLabel":{"en":"Clayey, Clay Loam & Alluvial soils with good water retention","mr":"पाणी धरून ठेवणारी चिकणमाती व गाळाची जमीन","hi":"चिकनी, मटियार दोमट व जलोढ़ मिट्टी"},"phMin":5.5,"phMax":7,"soilPreparation":{"en":"Puddle main field 2–3 times before transplanting to reduce percolation losses and suppress weeds.","mr":"लागवडीपूर्वी चिखलणी (पडलिंग) करा जेणेकरून पाणी झिरपणे व तण कमी होईल.","hi":"रोपाई से पहले 2–3 बार कद्दू (पडलिंग) करें ताकि पानी का रिसाव व खरपतवार कम हों।"},"drainage":{"en":"Maintain 2–5 cm standing water during vegetative phase; drain before harvest.","mr":"वाढीच्या काळात २–५ सें.मी. पाणी ठेवा; कापणीपूर्वी १०–१५ दिवस पाणी काढा.","hi":"बढ़वार में 2–5 सेमी पानी रखें; कटाई से 10–15 दिन पहले खेत सुखाएं।"}},"seedInfo":{"quantityPerAcre":{"en":"12–15 kg/acre (transplanted); 6–8 kg/acre (hybrid/SRI)","mr":"१२–१५ किलो/एकर (रोप लागवड); ६–८ किलो (संकरित/चारसूत्री)","hi":"12–15 किग्रा/एकड़ (रोपाई); 6–8 किग्रा (संकर/SRI)"},"treatment":{"en":"Soak seeds in 3% brine solution to remove chaffy floating grains, wash, then treat with Carbendazim/Trichoderma as advised by KVK.","mr":"३% मिठाच्या द्रावणात तरंगणारे हलके दाणे वेगळे करा, धुवा व केव्हीके सल्ल्याने बीजप्रक्रिया करा.","hi":"3% नमक के घोल से हल्के बीज अलग करें, धोएं और KVK सलाह अनुसार बीजोपचार करें।"},"spacing":{"en":"20 × 15 cm (conventional) or 25 × 25 cm (SRI)","mr":"२० × १५ सें.मी. किंवा २५ × २५ सें.मी. (चारसूत्री/SRI)","hi":"20 × 15 सेमी या 25 × 25 सेमी (SRI विधि)"},"depth":{"en":"2–3 cm transplanting depth","mr":"२–३ सें.मी. खोलीवर रोप लावा","hi":"2–3 सेमी गहराई पर रोपाई"},"germinationDays":{"min":4,"max":7,"label":"4–7 days (nursery); transplant at 21–25 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":900,"maxInrPerAcre":2400,"packNote":{"en":"Indicative certified inbred ~₹60–80/kg; hybrids ~₹250–350/kg","mr":"अंदाजे सुधारित वाण ~₹६०–८०/किलो; संकरित ~₹२५०–३५०/किलो","hi":"अनुमानित उन्नत बीज ~₹60–80/किग्रा; संकर ~₹250–350/किग्रा"},"retailPrices":[{"variety":"Indrayani / Swarna (Certified)","packSize":"10 kg bag","approxPriceInr":700,"unit":"₹/10 kg bag","note":"Indicative state seed corporation rate"},{"variety":"Sahyadri / Hybrid Paddy","packSize":"3 kg pack","approxPriceInr":950,"unit":"₹/3 kg pack","note":"Indicative hybrid retail range"}]}},"waterAndFertilizer":{"waterLevel":"very_high","waterRequirementMm":"1100–1400 mm","waterLabel":{"en":"Very High (1,100–1,400 mm; continuous moist/shallow submergence)","mr":"खूप जास्त (१,१००–१,४०० मि.मी.)","hi":"बहुत अधिक (1,100–1,400 मिमी)"},"irrigationMethods":{"en":"Rainfed bunded / Flooded / Alternate Wetting & Drying (AWD)","mr":"बांधबंदिस्ती / खाचरातील पाणी नियंत्रण","hi":"मेड़बंदी जल संचयन / नहर सिंचाई / AWD"},"fertilizerRecommendation":{"en":"ICAR general range: ~40–48 kg N, 20 kg P2O5, 20 kg K2O per acre in 3 N splits (basal, active tillering, panicle initiation). Adjust per Soil Health Card.","mr":"ICAR सर्वसाधारण शिफारस: ~४०–४८ किलो नत्र, २० किलो स्फुरद, २० किलो पालाश प्रति एकर (नत्र ३ हप्त्यांत). माती परीक्षणानुसार वापरा.","hi":"ICAR सामान्य दिशानिर्देश: ~40–48 किग्रा N, 20 किग्रा P2O5, 20 किग्रा K2O/एकड़ (N तीन किस्तों में)। मृदा जांच अनुसार सुधार करें।"},"organicOptions":{"en":"Green manuring (Dhaincha/Sunhemp), Glyricidia incorporation, Azospirillum & Blue Green Algae","mr":"धैंचा/ताग हिरवळीचे खत, गिरिपुष्प पाला व अझोस्पिरिलम","hi":"ढैंचा/सनई की हरी खाद व नील हरित शैवाल (BGA)"},"importantNutrients":{"en":"Nitrogen, Phosphorus, Potassium, Zinc Sulphate (for Khaira)","mr":"नत्र, स्फुरद, पालाश व झिंक सल्फेट","hi":"नाइट्रोजन, फास्फोरस, पोटाश व जिंक सल्फेट"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Rice Blast (Karpa)","mr":"करपा (ब्लास्ट)","hi":"धान का झोंका (ब्लास्ट)"},"symptoms":{"en":"Spindle/diamond-shaped grey-centered lesions with brown margins on leaves and neck.","mr":"पानांवर व लोंबीच्या मानेवर होडीच्या आकाराचे करडे डाग.","hi":"पत्तियों पर नाव के आकार के भूरे किनारे वाले धब्बे।"},"prevention":{"en":"Avoid excess nitrogen; maintain proper spacing and use resistant varieties.","mr":"जास्त नत्र टाळा; प्रतिकारक वाण वापरा.","hi":"अधिक नाइट्रोजन से बचें और रोगरोधी किस्म बोएं।"},"management":{"en":"Consult local KVK for timely fungicide protection at neck emergence.","mr":"लोंबी बाहेर पडताना लक्षणे दिसल्यास केव्हीके सल्ल्याने उपाय करा.","hi":"लक्षण दिखने पर KVK की सलाह से उपचार करें।"}},{"name":{"en":"Bacterial Leaf Blight","mr":"जिवाणूजन्य करपा","hi":"जीवाणु झुलसा"},"symptoms":{"en":"Water-soaked yellow stripes starting from leaf tips and margins, drying to straw color.","mr":"पानांच्या कडा पिवळ्या होऊन करपतात.","hi":"पत्तियों के किनारों से पीली धारियां सूखती हैं।"},"prevention":{"en":"Drain excess water; avoid clipping seedling tips during transplanting.","mr":"शेतात जास्त पाणी साचू देऊ नका.","hi":"जल निकास सुधारें और संतुलित उर्वरक दें।"},"management":{"en":"Withhold nitrogen top-dressing temporarily and seek KVK guidance.","mr":"तात्पुरते नत्र देणे थांबवा व केव्हीके सल्ला घ्या.","hi":"कुछ समय के लिए नाइट्रोजन रोकें व KVK से परामर्श लें।"}}],"pests":[{"name":{"en":"Yellow Stem Borer","mr":"खोडकिडा","hi":"पीला तना छेदक"},"symptoms":{"en":"Dead hearts in vegetative stage; white empty panicles (\"white ears\") at heading.","mr":"गाभा वाळणे (डेड हार्ट) व पांढरी पोचट लोंबी.","hi":"कल्ले सूखना (डेड हार्ट) व सफेद खाली बालियां।"},"prevention":{"en":"Clip leaf tips of nursery seedlings before transplanting; install pheromone traps (3–4/acre).","mr":"रोपांची टोके कापून लावा; कामगंध सापळे लावा.","hi":"रोपाई से पहले नर्सरी के पत्तों के सिरे काटें व फेरोमोन ट्रैप लगाएं।"},"management":{"en":"Release Trichogramma egg cards or consult KVK above 5% dead heart threshold.","mr":"ट्रायकोकार्ड वापरा किंवा केव्हीके सल्ल्याने नियंत्रण करा.","hi":"ट्राइकोग्रामा कार्ड या KVK सलाह अनुसार नियंत्रण करें।"}},{"name":{"en":"Brown Planthopper (BPH)","mr":"तपकिरी तुडतुडे","hi":"भूरा फुदका (BPH)"},"symptoms":{"en":"Circular patches of dried plants (\"hopper burn\") near water level.","mr":"बांधापासून गोलाकार पट्ट्यांत भात वाळणे (हॉपर बर्न).","hi":"पौधे गोल चकत्तों में सूख जाते हैं (हॉपर बर्न)।"},"prevention":{"en":"Leave alleyways (30 cm path every 2 m) for sunlight and airflow.","mr":"प्रत्येक २ मीटरवर ३० सें.मी. मोकळी वाट सोडा.","hi":"हर 2 मीटर पर हवा व धूप के लिए गली छोड़ें।"},"management":{"en":"Drain field for 3–4 days and consult KVK for targeted control.","mr":"३–४ दिवस पाणी काढा व केव्हीके मार्गदर्शन घ्या.","hi":"3–4 दिन खेत से पानी निकालें और KVK सलाह लें।"}}]},"harvest":{"durationDays":{"min":115,"max":150,"label":"115–150 days"},"indicators":{"en":"80–85% of panicles turn golden straw-colored and lower grains are firm.","mr":"८०–८५% लोंब्या सोनेरी पिवळ्या होतात व दाणे टणक होतात.","hi":"80–85% बालियां सुनहरी हो जाती हैं और दाने सख्त हो जाते हैं।"},"expectedYieldPerAcre":{"en":"18–26 quintals/acre (paddy)","mr":"१८–२६ क्विंटल/एकर (भात)","hi":"18–26 क्विंटल/एकड़ (धान)","minQuintal":18,"maxQuintal":26},"storageInstructions":{"en":"Dry paddy to 12–13% moisture before milling or airtight storage.","mr":"साठवणुकीपूर्वी भात १२–१३% ओलाव्यापर्यंत वाळवा.","hi":"भंडारण से पहले धान को 12–13% नमी तक सुखाएं।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Punjab","Haryana","West Bengal","Uttar Pradesh","Odisha","Andhra Pradesh","Telangana","Tamil Nadu","Chhattisgarh","Assam"],"preferredIrrigation":["canal","borewell","rainfed"],"minFarmSizeRecommendedAcres":0.5}}'::jsonb, 'ICAR-IIRR Hyderabad / Dr. BSKKV Dapoli / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Indrayani', 'Scented Medium', '130–135',
  'Maharashtra, Punjab, Haryana, West Bengal',
  '12–15 kg/acre (transplanted); 6–8 kg/acre (hybrid/SRI)',
  700, '10 kg bag',
  '₹/10 kg bag', 'Indicative state seed corporation rate',
  '{"traits":"Popular aromatic Maharashtra variety"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'rice'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Sahyadri-4', 'Hybrid', '115–120',
  'Maharashtra, Punjab, Haryana, West Bengal',
  '12–15 kg/acre (transplanted); 6–8 kg/acre (hybrid/SRI)',
  700, '10 kg bag',
  '₹/10 kg bag', 'Indicative state seed corporation rate',
  '{"traits":"High-yielding hybrid for Konkan/Maval"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'rice'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Swarna (MTU 7029)', 'Long Duration', '145–150',
  'Maharashtra, Punjab, Haryana, West Bengal',
  '12–15 kg/acre (transplanted); 6–8 kg/acre (hybrid/SRI)',
  700, '10 kg bag',
  '₹/10 kg bag', 'Indicative state seed corporation rate',
  '{"traits":"Widely grown across Eastern & Southern India"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'rice'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Pusa Basmati 1121', 'Basmati', '135–140',
  'Maharashtra, Punjab, Haryana, West Bengal',
  '12–15 kg/acre (transplanted); 6–8 kg/acre (hybrid/SRI)',
  700, '10 kg bag',
  '₹/10 kg bag', 'Indicative state seed corporation rate',
  '{"traits":"Extra-long slender aromatic grain"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'rice'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Maintain 2–5 cm standing water during vegetative phase; drain before harvest.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. वाढीच्या काळात २–५ सें.मी. पाणी ठेवा; कापणीपूर्वी १०–१५ दिवस पाणी काढा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। बढ़वार में 2–5 सेमी पानी रखें; कटाई से 10–15 दिन पहले खेत सुखाएं।'
FROM public.crop_knowledge WHERE slug = 'rice'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Puddle main field 2–3 times before transplanting to reduce percolation losses and suppress weeds. Incorporate well-decomposed farmyard manure or compost (Green manuring (Dhaincha/Sunhemp), Glyricidia incorporation, Azospirillum & Blue Green Algae). Ideal soil pH: 5.5–7.', 'लागवडीपूर्वी चिखलणी (पडलिंग) करा जेणेकरून पाणी झिरपणे व तण कमी होईल. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (धैंचा/ताग हिरवळीचे खत, गिरिपुष्प पाला व अझोस्पिरिलम). आदर्श मातीचा सामू (pH): 5.5–7.', 'रोपाई से पहले 2–3 बार कद्दू (पडलिंग) करें ताकि पानी का रिसाव व खरपतवार कम हों। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (ढैंचा/सनई की हरी खाद व नील हरित शैवाल (BGA))। उपयुक्त मिट्टी का pH: 5.5–7।'
FROM public.crop_knowledge WHERE slug = 'rice'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (12–15 kg/acre (transplanted); 6–8 kg/acre (hybrid/SRI)). Recommended varieties: Indrayani, Sahyadri-4, Swarna (MTU 7029). Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (१२–१५ किलो/एकर (रोप लागवड); ६–८ किलो (संकरित/चारसूत्री)). शिफारस केलेले वाण: Indrayani, Sahyadri-4, Swarna (MTU 7029). पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (12–15 किग्रा/एकड़ (रोपाई); 6–8 किग्रा (संकर/SRI))। अनुशंसित किस्में: Indrayani, Sahyadri-4, Swarna (MTU 7029)। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'rice'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Soak seeds in 3% brine solution to remove chaffy floating grains, wash, then treat with Carbendazim/Trichoderma as advised by KVK.', '३% मिठाच्या द्रावणात तरंगणारे हलके दाणे वेगळे करा, धुवा व केव्हीके सल्ल्याने बीजप्रक्रिया करा.', '3% नमक के घोल से हल्के बीज अलग करें, धोएं और KVK सलाह अनुसार बीजोपचार करें।'
FROM public.crop_knowledge WHERE slug = 'rice'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (June–July (Kharif nursery); Dec–Jan (Summer/Rabi paddy))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during June–July (Kharif nursery); Dec–Jan (Summer/Rabi paddy) at spacing 20 × 15 cm (conventional) or 25 × 25 cm (SRI) and depth 2–3 cm transplanting depth. Expected emergence in 4–7 days (nursery); transplant at 21–25 days.', 'जून–जुलै (खरीप रोपवाटिका); डिसें–जाने (उन्हाळी भात) मध्ये २० × १५ सें.मी. किंवा २५ × २५ सें.मी. (चारसूत्री/SRI) अंतरावर आणि २–३ सें.मी. खोलीवर रोप लावा खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 4–7 days (nursery); transplant at 21–25 days.', 'जून–जुलाई (खरीफ नर्सरी); दिसंबर–जनवरी (रबी/गर्मी धान) में 20 × 15 सेमी या 25 × 25 सेमी (SRI विधि) की दूरी और 2–3 सेमी गहराई पर रोपाई गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 4–7 days (nursery); transplant at 21–25 days।'
FROM public.crop_knowledge WHERE slug = 'rice'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Very High (1,100–1,400 mm; continuous moist/shallow submergence). Preferred methods: Rainfed bunded / Flooded / Alternate Wetting & Drying (AWD). Avoid both moisture stress during flowering and prolonged waterlogging.', 'खूप जास्त (१,१००–१,४०० मि.मी.). योग्य पद्धती: बांधबंदिस्ती / खाचरातील पाणी नियंत्रण. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'बहुत अधिक (1,100–1,400 मिमी)। उपयुक्त विधियां: मेड़बंदी जल संचयन / नहर सिंचाई / AWD। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'rice'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–63)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR general range: ~40–48 kg N, 20 kg P2O5, 20 kg K2O per acre in 3 N splits (basal, active tillering, panicle initiation). Adjust per Soil Health Card. Key nutrients: Nitrogen, Phosphorus, Potassium, Zinc Sulphate (for Khaira).', 'ICAR सर्वसाधारण शिफारस: ~४०–४८ किलो नत्र, २० किलो स्फुरद, २० किलो पालाश प्रति एकर (नत्र ३ हप्त्यांत). माती परीक्षणानुसार वापरा. महत्त्वाची पोषकद्रव्ये: नत्र, स्फुरद, पालाश व झिंक सल्फेट.', 'ICAR सामान्य दिशानिर्देश: ~40–48 किग्रा N, 20 किग्रा P2O5, 20 किग्रा K2O/एकड़ (N तीन किस्तों में)। मृदा जांच अनुसार सुधार करें। प्रमुख पोषक तत्व: नाइट्रोजन, फास्फोरस, पोटाश व जिंक सल्फेट।'
FROM public.crop_knowledge WHERE slug = 'rice'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'rice'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–120 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Rice Blast (Karpa), Bacterial Leaf Blight and Yellow Stem Borer, Brown Planthopper (BPH). Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. करपा (ब्लास्ट), जिवाणूजन्य करपा आणि खोडकिडा, तपकिरी तुडतुडे साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। धान का झोंका (ब्लास्ट), जीवाणु झुलसा तथा पीला तना छेदक, भूरा फुदका (BPH) की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'rice'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 48–105',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'rice'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 115–150',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  '80–85% of panicles turn golden straw-colored and lower grains are firm. Expected yield estimate: 18–26 quintals/acre (paddy).', '८०–८५% लोंब्या सोनेरी पिवळ्या होतात व दाणे टणक होतात. अपेक्षित उत्पादन अंदाज: १८–२६ क्विंटल/एकर (भात).', '80–85% बालियां सुनहरी हो जाती हैं और दाने सख्त हो जाते हैं। अनुमानित उपज: 18–26 क्विंटल/एकड़ (धान)।'
FROM public.crop_knowledge WHERE slug = 'rice'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Dry paddy to 12–13% moisture before milling or airtight storage.', 'साठवणुकीपूर्वी भात १२–१३% ओलाव्यापर्यंत वाळवा.', 'भंडारण से पहले धान को 12–13% नमी तक सुखाएं।'
FROM public.crop_knowledge WHERE slug = 'rice'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'maize', 'Maize (Corn)', 'मका', 'मक्का',
  'Zea mays', 'cereals', 'Poaceae',
  '/assets/crops/maize.svg', ARRAY['Kharif', 'Rabi', 'Zaid']::TEXT[], ARRAY['Alluvial Soil', 'Black Soil', 'Medium Black', 'Red Soil', 'Sandy Loam']::TEXT[],
  5.8, 7.5, 'moderate',
  90, 115,
  ARRAY['corn', 'makka', 'maka', 'zea mays', 'sweet corn', 'bhutta']::TEXT[], '{"shortDescription":{"en":"Versatile Kharif/Rabi/Spring cereal grown for grain, poultry feed, silage, and sweet corn.","mr":"दाणे, मुरघास (सायलेज) आणि स्वीट कॉर्नसाठी तिन्ही हंगामात घेता येणारे बहुपयोगी पीक.","hi":"दाना, चारा (साइलेज) और स्वीट कॉर्न के लिए उगाई जाने वाली बहुपयोगी फसल।"},"season":{"seasons":["Kharif","Rabi","Zaid"],"bestSowingMonths":{"en":"June–July (Kharif); Oct–Nov (Rabi); Feb–Mar (Spring)","mr":"जून–जुलै (खरीप); ऑक्टो–नोव्हें (रब्बी); फेब्रु–मार्च (उन्हाळी)","hi":"जून–जुलाई (खरीफ); अक्तूबर–नवंबर (रबी); फरवरी–मार्च (जायद)"},"temperatureC":{"min":18,"max":32,"label":"18–32°C (frost-sensitive)"},"climate":{"en":"Warm sunny weather with well-distributed rainfall or irrigation.","mr":"उबदार व भरपूर सूर्यप्रकाश असलेले हवामान.","hi":"गर्म और धूप वाला मौसम; पाला सहन नहीं।"},"regionalVariations":{"en":"Maharashtra/MP/Karnataka grow largely Kharif maize; Bihar/AP achieve high yields in Rabi maize.","mr":"महाराष्ट्र व कर्नाटकात खरीप मका प्रमुख; तर बिहारमध्ये रब्बी मका जास्त उत्पादन देतो.","hi":"महाराष्ट्र, मप्र व कर्नाटक में खरीफ मक्का; बिहार व आंध्र में रबी मक्का अधिक उपज देता है।"}},"soil":{"suitableTypes":["Alluvial Soil","Black Soil","Medium Black","Red Soil","Sandy Loam"],"suitableTypesLabel":{"en":"Deep, fertile, well-drained Loamy to Medium Black soils","mr":"चांगला निचरा होणारी सुपीक मध्यम काळी व गाळाची जमीन","hi":"उपजाऊ, अच्छी जल निकास वाली दोमट व मध्यम काली मिट्टी"},"phMin":5.8,"phMax":7.5,"soilPreparation":{"en":"Plough and harrow to deep tilth; form ridges and furrows at 60–75 cm spacing.","mr":"खोल नांगरट व वखरणी करून ६०–७५ सें.मी. अंतरावर सरी-वरंबे पाडा.","hi":"गहरी जुताई कर मिट्टी भुरभुरी बनाएं और 60–75 सेमी पर मेड़-नाली तैयार करें।"},"drainage":{"en":"Highly sensitive to waterlogging; always keep drainage channels clear.","mr":"पाणी साचण्यास अत्यंत संवेदनशील; निचरा चारी ठेवा.","hi":"जलभराव के प्रति बहुत संवेदनशील; जल निकास नालियां बनाएं।"}},"seedInfo":{"quantityPerAcre":{"en":"7–8 kg/acre (grain hybrids); 3–4 kg/acre (sweet corn)","mr":"७–८ किलो/एकर (दाणे मका); ३–४ किलो (स्वीट कॉर्न)","hi":"7–8 किग्रा/एकड़ (दाना मक्का); 3–4 किग्रा (स्वीट कॉर्न)"},"treatment":{"en":"Treat seeds with Trichoderma or KVK-recommended seed protectant against downy mildew and soil-borne pests.","mr":"केवडा व बुरशीजन्य रोगांपासून बचावासाठी केव्हीके सल्ल्याने बीजप्रक्रिया करा.","hi":"तुलासिता व मिट्टी जनित कीटों से बचाव हेतु KVK सलाह से बीजोपचार करें।"},"spacing":{"en":"60 × 20 cm or 75 × 20 cm","mr":"६० × २० सें.मी. किंवा ७५ × २० सें.मी.","hi":"60 × 20 सेमी या 75 × 20 सेमी"},"depth":{"en":"3–5 cm","mr":"३–५ सें.मी.","hi":"3–5 सेमी"},"germinationDays":{"min":4,"max":6,"label":"4–6 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":1600,"maxInrPerAcre":3200,"packNote":{"en":"Indicative hybrid maize seed ~₹250–400/kg (4 kg pack ~₹1,000–1,600)","mr":"अंदाजे संकरित मका बियाणे ~₹२५०–४००/किलो","hi":"अनुमानित संकर मक्का बीज ~₹250–400/किग्रा"},"retailPrices":[{"variety":"Grain Hybrid Maize","packSize":"4 kg bag","approxPriceInr":1350,"unit":"₹/4 kg bag","note":"Indicative retail hybrid range"}]}},"waterAndFertilizer":{"waterLevel":"moderate","waterRequirementMm":"500–700 mm","waterLabel":{"en":"Moderate (500–700 mm; critical at knee-high, tasseling & silking)","mr":"मध्यम (५००–७०० मि.मी.; गुडघा उंची, तुरा व कणीस अवस्था महत्त्वाच्या)","hi":"मध्यम (500–700 मिमी; घुटने तक ऊंचाई, नर मंजरी व रेशे निकलते समय जरूरी)"},"irrigationMethods":{"en":"Furrow / Drip / Sprinkler","mr":"सरी सिंचन / ठिबक / तुषार","hi":"नाली / ड्रिप / स्प्रिंकलर सिंचाई"},"fertilizerRecommendation":{"en":"ICAR general guideline: ~48–60 kg N, 24 kg P2O5, 16–20 kg K2O per acre (N in 3 splits: basal, knee-high, pre-tasseling). Adjust per Soil Health Card.","mr":"ICAR सर्वसाधारण शिफारस: ~४८–६० किलो नत्र, २४ किलो स्फुरद, १६–२० किलो पालाश प्रति एकर (नत्र ३ हप्त्यांत).","hi":"ICAR सामान्य दिशानिर्देश: ~48–60 किग्रा N, 24 किग्रा P2O5, 16–20 किग्रा K2O/एकड़ (N तीन भागों में)।"},"organicOptions":{"en":"4–5 tonnes FYM/acre + Azotobacter & PSB","mr":"४–५ टन शेणखत/एकर + अझोटोबॅक्टर व पीएसबी","hi":"4–5 टन गोबर खाद/एकड़ + एजोटोबैक्टर व PSB"},"importantNutrients":{"en":"Nitrogen, Phosphorus, Potassium, Zinc Sulphate","mr":"नत्र, स्फुरद, पालाश व झिंक","hi":"नाइट्रोजन, फास्फोरस, पोटाश व जिंक"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Turcicum Leaf Blight & Common Rust","mr":"पानांवरील करपा व तांबेरा","hi":"पत्ती झुलसा एवं रतुआ"},"symptoms":{"en":"Cigar-shaped greyish-tan lesions or orange-brown powdery pustules on leaves.","mr":"पानांवर लांबट करडे डाग किंवा तपकिरी पुरळ.","hi":"पत्तियों पर लंबे धूसर धब्बे या नारंगी-भूरे दाने।"},"prevention":{"en":"Grow resistant hybrids and practice crop rotation.","mr":"रोगप्रतिकारक संकरित वाण व पीक फेरपालट वापरा.","hi":"रोगरोधी संकर किस्में व फसल चक्र अपनाएं।"},"management":{"en":"Remove severely infected lower leaves and consult KVK if spread occurs before silking.","mr":"प्रादुर्भाव वाढल्यास केव्हीके सल्ल्याने नियंत्रण करा.","hi":"फैलाव होने पर KVK की सलाह लें।"}},{"name":{"en":"Downy Mildew (Kevda)","mr":"केवडा रोग","hi":"तुलासिता (डाउनी मिल्ड्यू)"},"symptoms":{"en":"Chlorotic yellow streaks on leaves with white downy growth on undersides.","mr":"पानांवर फिकट पिवळ्या पट्ट्या व खाली पांढरी बुरशी.","hi":"पत्तियों पर पीली धारियां और नीचे सफेद फफूंद।"},"prevention":{"en":"Timely sowing and proper drainage.","mr":"वेळेवर पेरणी व उत्तम निचरा.","hi":"समय पर बुवाई व अच्छा जल निकास।"},"management":{"en":"Rogue out infected plants early and follow KVK seed-treatment advisory.","mr":"सुरुवातीला रोगग्रस्त रोपे काढून टाका.","hi":"प्रारंभिक संक्रमित पौधे उखाड़कर नष्ट करें।"}}],"pests":[{"name":{"en":"Fall Armyworm (FAW)","mr":"लष्करी अळी (फॉल आर्मीवर्म)","hi":"फॉल आर्मीवर्म (सैनिक कीट)"},"symptoms":{"en":"Window-pane feeding on whorl leaves, ragged holes, and sawdust-like frass inside whorl.","mr":"पोंग्यातील पानांवर खिडकीसारखी छिद्रे व भुसा दिसतो.","hi":"गोभ की पत्तियों में छेद और बुरादे जैसी विष्ठा।"},"prevention":{"en":"Install 4–5 pheromone traps/acre immediately after germination; intercrop with pulses.","mr":"उगवणीनंतर लगेच कामगंध सापळे लावा; कडधान्य आंतरपीक घ्या.","hi":"अंकुरण के तुरंत बाद फेरोमोन ट्रैप लगाएं।"},"management":{"en":"Apply sand + lime or neem formulation into whorl early; consult KVK for CIBRC-approved larvicides.","mr":"सुरुवातीला पोंग्यात निंबोळी अर्क किंवा केव्हीके सुचवलेले जैविक उपाय करा.","hi":"शुरुआत में गोभ में नीम अर्क डालें और KVK सलाह लें।"}},{"name":{"en":"Stem Borer","mr":"खोडकिडा","hi":"तना छेदक"},"symptoms":{"en":"Pinholes on young leaves and drying of central shoot.","mr":"कोवळ्या पानांवर छिद्रे व मधला कोंब वाळणे.","hi":"नई पत्तियों में छोटे छेद और मध्य कल्ला सूखना।"},"prevention":{"en":"Destroy stubbles after harvest and sow on time.","mr":"कापणीनंतर धसकटे नष्ट करा.","hi":"कटाई के बाद ठूंठ नष्ट करें।"},"management":{"en":"Release Trichogramma chilonis cards or consult KVK.","mr":"ट्रायकोकार्ड वापरा किंवा केव्हीके सल्ला घ्या.","hi":"ट्राइकोग्रामा कार्ड या KVK परामर्श का उपयोग करें।"}}]},"harvest":{"durationDays":{"min":90,"max":115,"label":"90–115 days (grain); 75–85 days (sweet corn)"},"indicators":{"en":"Cob husks dry and turn straw-colored; black layer forms at kernel base.","mr":"कणसाची टरफले वाळतात व दाण्याच्या तळाशी काळा ठिपका दिसतो.","hi":"भुट्टे के छिलके सूख जाते हैं और दाने सख्त हो जाते हैं।"},"expectedYieldPerAcre":{"en":"20–28 quintals/acre (hybrid grain)","mr":"२०–२८ क्विंटल/एकर (संकरित दाणे)","hi":"20–28 क्विंटल/एकड़ (संकर दाना)","minQuintal":20,"maxQuintal":28},"storageInstructions":{"en":"Shell cobs and sun-dry grain to <12% moisture before storage.","mr":"दाणे काढून १२% पेक्षा कमी ओलाव्यापर्यंत वाळवून साठवा.","hi":"दाने निकालकर 12% से कम नमी तक सुखाकर भंडारित करें।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Karnataka","Madhya Pradesh","Bihar","Andhra Pradesh","Telangana","Rajasthan","Uttar Pradesh","Tamil Nadu"],"preferredIrrigation":["drip","sprinkler","canal","borewell","rainfed"],"minFarmSizeRecommendedAcres":0.5}}'::jsonb, 'ICAR-IIMR Ludhiana / MPKV Rahuri Package of Practices'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'DHM 117', 'Single-cross Hybrid', '95–100',
  'Maharashtra, Karnataka, Madhya Pradesh, Bihar',
  '7–8 kg/acre (grain hybrids); 3–4 kg/acre (sweet corn)',
  1350, '4 kg bag',
  '₹/4 kg bag', 'Indicative retail hybrid range',
  '{"traits":"High grain yield, tolerant to lodging"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'maize'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Rajarshi (Kharif/Rabi)', 'Hybrid', '100–110',
  'Maharashtra, Karnataka, Madhya Pradesh, Bihar',
  '7–8 kg/acre (grain hybrids); 3–4 kg/acre (sweet corn)',
  1350, '4 kg bag',
  '₹/4 kg bag', 'Indicative retail hybrid range',
  '{"traits":"Widely adapted MPKV/ICAR hybrid"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'maize'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'HQPM-1', 'Quality Protein Maize', '100–110',
  'Maharashtra, Karnataka, Madhya Pradesh, Bihar',
  '7–8 kg/acre (grain hybrids); 3–4 kg/acre (sweet corn)',
  1350, '4 kg bag',
  '₹/4 kg bag', 'Indicative retail hybrid range',
  '{"traits":"Rich in lysine and tryptophan"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'maize'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Madhuri / Sugar-75', 'Sweet Corn', '75–85',
  'Maharashtra, Karnataka, Madhya Pradesh, Bihar',
  '7–8 kg/acre (grain hybrids); 3–4 kg/acre (sweet corn)',
  1350, '4 kg bag',
  '₹/4 kg bag', 'Indicative retail hybrid range',
  '{"traits":"Fresh cob market variety"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'maize'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Highly sensitive to waterlogging; always keep drainage channels clear.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचण्यास अत्यंत संवेदनशील; निचरा चारी ठेवा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव के प्रति बहुत संवेदनशील; जल निकास नालियां बनाएं।'
FROM public.crop_knowledge WHERE slug = 'maize'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Plough and harrow to deep tilth; form ridges and furrows at 60–75 cm spacing. Incorporate well-decomposed farmyard manure or compost (4–5 tonnes FYM/acre + Azotobacter & PSB). Ideal soil pH: 5.8–7.5.', 'खोल नांगरट व वखरणी करून ६०–७५ सें.मी. अंतरावर सरी-वरंबे पाडा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (४–५ टन शेणखत/एकर + अझोटोबॅक्टर व पीएसबी). आदर्श मातीचा सामू (pH): 5.8–7.5.', 'गहरी जुताई कर मिट्टी भुरभुरी बनाएं और 60–75 सेमी पर मेड़-नाली तैयार करें। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (4–5 टन गोबर खाद/एकड़ + एजोटोबैक्टर व PSB)। उपयुक्त मिट्टी का pH: 5.8–7.5।'
FROM public.crop_knowledge WHERE slug = 'maize'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (7–8 kg/acre (grain hybrids); 3–4 kg/acre (sweet corn)). Recommended varieties: DHM 117, Rajarshi (Kharif/Rabi), HQPM-1. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (७–८ किलो/एकर (दाणे मका); ३–४ किलो (स्वीट कॉर्न)). शिफारस केलेले वाण: DHM 117, Rajarshi (Kharif/Rabi), HQPM-1. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (7–8 किग्रा/एकड़ (दाना मक्का); 3–4 किग्रा (स्वीट कॉर्न))। अनुशंसित किस्में: DHM 117, Rajarshi (Kharif/Rabi), HQPM-1। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'maize'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Treat seeds with Trichoderma or KVK-recommended seed protectant against downy mildew and soil-borne pests.', 'केवडा व बुरशीजन्य रोगांपासून बचावासाठी केव्हीके सल्ल्याने बीजप्रक्रिया करा.', 'तुलासिता व मिट्टी जनित कीटों से बचाव हेतु KVK सलाह से बीजोपचार करें।'
FROM public.crop_knowledge WHERE slug = 'maize'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (June–July (Kharif); Oct–Nov (Rabi); Feb–Mar (Spring))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during June–July (Kharif); Oct–Nov (Rabi); Feb–Mar (Spring) at spacing 60 × 20 cm or 75 × 20 cm and depth 3–5 cm. Expected emergence in 4–6 days.', 'जून–जुलै (खरीप); ऑक्टो–नोव्हें (रब्बी); फेब्रु–मार्च (उन्हाळी) मध्ये ६० × २० सें.मी. किंवा ७५ × २० सें.मी. अंतरावर आणि ३–५ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 4–6 days.', 'जून–जुलाई (खरीफ); अक्तूबर–नवंबर (रबी); फरवरी–मार्च (जायद) में 60 × 20 सेमी या 75 × 20 सेमी की दूरी और 3–5 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 4–6 days।'
FROM public.crop_knowledge WHERE slug = 'maize'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Moderate (500–700 mm; critical at knee-high, tasseling & silking). Preferred methods: Furrow / Drip / Sprinkler. Avoid both moisture stress during flowering and prolonged waterlogging.', 'मध्यम (५००–७०० मि.मी.; गुडघा उंची, तुरा व कणीस अवस्था महत्त्वाच्या). योग्य पद्धती: सरी सिंचन / ठिबक / तुषार. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'मध्यम (500–700 मिमी; घुटने तक ऊंचाई, नर मंजरी व रेशे निकलते समय जरूरी)। उपयुक्त विधियां: नाली / ड्रिप / स्प्रिंकलर सिंचाई। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'maize'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–50)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR general guideline: ~48–60 kg N, 24 kg P2O5, 16–20 kg K2O per acre (N in 3 splits: basal, knee-high, pre-tasseling). Adjust per Soil Health Card. Key nutrients: Nitrogen, Phosphorus, Potassium, Zinc Sulphate.', 'ICAR सर्वसाधारण शिफारस: ~४८–६० किलो नत्र, २४ किलो स्फुरद, १६–२० किलो पालाश प्रति एकर (नत्र ३ हप्त्यांत). महत्त्वाची पोषकद्रव्ये: नत्र, स्फुरद, पालाश व झिंक.', 'ICAR सामान्य दिशानिर्देश: ~48–60 किग्रा N, 24 किग्रा P2O5, 16–20 किग्रा K2O/एकड़ (N तीन भागों में)। प्रमुख पोषक तत्व: नाइट्रोजन, फास्फोरस, पोटाश व जिंक।'
FROM public.crop_knowledge WHERE slug = 'maize'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'maize'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–92 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Turcicum Leaf Blight & Common Rust, Downy Mildew (Kevda) and Fall Armyworm (FAW), Stem Borer. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. पानांवरील करपा व तांबेरा, केवडा रोग आणि लष्करी अळी (फॉल आर्मीवर्म), खोडकिडा साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। पत्ती झुलसा एवं रतुआ, तुलासिता (डाउनी मिल्ड्यू) तथा फॉल आर्मीवर्म (सैनिक कीट), तना छेदक की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'maize'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 38–81',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'maize'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 90–115',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Cob husks dry and turn straw-colored; black layer forms at kernel base. Expected yield estimate: 20–28 quintals/acre (hybrid grain).', 'कणसाची टरफले वाळतात व दाण्याच्या तळाशी काळा ठिपका दिसतो. अपेक्षित उत्पादन अंदाज: २०–२८ क्विंटल/एकर (संकरित दाणे).', 'भुट्टे के छिलके सूख जाते हैं और दाने सख्त हो जाते हैं। अनुमानित उपज: 20–28 क्विंटल/एकड़ (संकर दाना)।'
FROM public.crop_knowledge WHERE slug = 'maize'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Shell cobs and sun-dry grain to <12% moisture before storage.', 'दाणे काढून १२% पेक्षा कमी ओलाव्यापर्यंत वाळवून साठवा.', 'दाने निकालकर 12% से कम नमी तक सुखाकर भंडारित करें।'
FROM public.crop_knowledge WHERE slug = 'maize'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'sorghum', 'Jowar (Sorghum)', 'ज्वारी', 'ज्वार',
  'Sorghum bicolor', 'cereals', 'Poaceae',
  '/assets/crops/sorghum.svg', ARRAY['Kharif', 'Rabi']::TEXT[], ARRAY['Black Soil', 'Medium Black', 'Clay Loam', 'Red Soil']::TEXT[],
  6, 8, 'low',
  105, 130,
  ARRAY['jowar', 'jwari', 'sorghum', 'maldandi', 'shalu']::TEXT[], '{"shortDescription":{"en":"Drought-resilient millet crop prized across Maharashtra and Deccan Plateau for grain and nutritious fodder.","mr":"दुष्काळ सहन करणारे प्रमुख भरडधान्य पीक; धान्य व कडब्यासाठी (चारा) अत्यंत उपयुक्त.","hi":"सूखा-सहिष्णु प्रमुख मोटा अनाज, जो दाने और पौष्टिक चारे दोनों के लिए उगाया जाता है।"},"season":{"seasons":["Kharif","Rabi"],"bestSowingMonths":{"en":"June–July (Kharif); Sept–Oct (Rabi Shalu)","mr":"जून–जुलै (खरीप); सप्टें–ऑक्टो (रब्बी शाळू ज्वारी)","hi":"जून–जुलाई (खरीफ); सितंबर–अक्तूबर (रबी ज्वार)"},"temperatureC":{"min":20,"max":35,"label":"20–35°C (drought-tolerant)"},"climate":{"en":"Semi-arid warm climate; thrives with 400–750 mm rainfall or residual soil moisture.","mr":"निम-शुष्क उबदार हवामान; कमी पावसाच्या भागातही उत्तम.","hi":"अर्ध-शुष्क गर्म जलवायु; कम वर्षा में भी अच्छी उपज।"},"regionalVariations":{"en":"Solapur/Marathwada specialize in Rabi Maldandi (M 35-1) jowar; Vidarbha/MP grow Kharif hybrids.","mr":"पश्चिम महाराष्ट्र व मराठवाड्यात रब्बी मालदांडी (M 35-1) प्रसिद्ध; विदर्भात खरीप संकरित ज्वारी.","hi":"महाराष्ट्र में रबी मालदांडी (M 35-1) प्रसिद्ध; मप्र व विदर्भ में खरीफ ज्वार प्रमुख।"}},"soil":{"suitableTypes":["Black Soil","Medium Black","Clay Loam","Red Soil"],"suitableTypesLabel":{"en":"Medium to Deep Black Cotton Soils & Clay Loam","mr":"मध्यम ते भारी काळी कसदार जमीन","hi":"मध्यम से गहरी काली व दोमट मिट्टी"},"phMin":6,"phMax":8,"soilPreparation":{"en":"2–3 harrowings and bunding/compartmental bunding in Rabi areas to conserve monsoon moisture.","mr":"रब्बी ज्वारीसाठी सरी-वाफे / बंदिस्त वाफे करून पावसाचे पाणी जमिनीत मुरवा.","hi":"रबी ज्वार क्षेत्रों में नमी संरक्षण हेतु खेत में मेड़बंदी और समतलीकरण करें।"},"drainage":{"en":"Avoid standing water in early seedling stage.","mr":"सुरुवातीला पाणी साचू देऊ नका.","hi":"प्रारंभिक अवस्था में जलभराव से बचें।"}},"seedInfo":{"quantityPerAcre":{"en":"4–5 kg/acre","mr":"४–५ किलो/एकर","hi":"4–5 किग्रा/एकड़"},"treatment":{"en":"Treat with Sulphur (4 g/kg) or Thiram/bio-agent as per KVK against grain smut and shoot fly.","mr":"दाणी काणी रोगासाठी गंधक (४ ग्रॅम/किलो) किंवा केव्हीके सल्ल्याने बीजप्रक्रिया करा.","hi":"कंडुआ रोग से बचाव हेतु गंधक (4 ग्राम/किग्रा) या KVK सलाह से बीजोपचार करें।"},"spacing":{"en":"45 × 15 cm","mr":"४५ × १५ सें.मी.","hi":"45 × 15 सेमी"},"depth":{"en":"3–4 cm","mr":"३–४ सें.मी.","hi":"3–4 सेमी"},"germinationDays":{"min":4,"max":6,"label":"4–6 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":350,"maxInrPerAcre":900,"packNote":{"en":"Indicative improved varieties ~₹80–120/kg; hybrids ~₹180–240/kg","mr":"अंदाजे सुधारित वाण ~₹८०–१२०/किलो; संकरित ~₹१८०–२४०/किलो","hi":"अनुमानित उन्नत बीज ~₹80–120/किग्रा; संकर ~₹180–240/किग्रा"},"retailPrices":[{"variety":"M 35-1 / Phule Vasudha","packSize":"5 kg bag","approxPriceInr":480,"unit":"₹/5 kg bag","note":"Indicative SAU/certified seed estimate"}]}},"waterAndFertilizer":{"waterLevel":"low","waterRequirementMm":"350–500 mm","waterLabel":{"en":"Low to Moderate (350–500 mm; thrives rainfed or with 1–2 protective irrigations)","mr":"कमी ते मध्यम (३५०–५०० मि.मी.; जिरायती किंवा १–२ संरक्षित पाळ्या)","hi":"कम से मध्यम (350–500 मिमी; वर्षा आधारित या 1–2 सिंचाई)"},"irrigationMethods":{"en":"Rainfed / Protective Furrow / Sprinkler","mr":"जिरायती / सरी किंवा तुषार सिंचन","hi":"वर्षा आधारित / फव्वारा सिंचाई"},"fertilizerRecommendation":{"en":"ICAR/MPKV rainfed Rabi guideline: ~20 kg N, 10 kg P2O5/acre; irrigated/Kharif hybrid: ~32–40 kg N, 16 kg P2O5, 16 kg K2O/acre. Adjust per Soil Health Card.","mr":"जिरायती रब्बीसाठी: ~२० किलो नत्र, १० किलो स्फुरद/एकर; बागायतीसाठी: ~३२–४० किलो नत्र, १६ किलो स्फुरद, १६ किलो पालाश/एकर.","hi":"बारानी रबी: ~20 किग्रा N, 10 किग्रा P2O5/एकड़; सिंचित: ~32–40 किग्रा N, 16 किग्रा P2O5, 16 किग्रा K2O/एकड़।"},"organicOptions":{"en":"2–3 tonnes FYM/acre + Azospirillum & PSB","mr":"२–३ टन शेणखत/एकर + अझोस्पिरिलम व पीएसबी","hi":"2–3 टन गोबर खाद/एकड़ + एजोस्पिरिलम व PSB"},"importantNutrients":{"en":"Nitrogen, Phosphorus, Potassium, Sulphur","mr":"नत्र, स्फुरद, पालाश व गंधक","hi":"नाइट्रोजन, फास्फोरस, पोटाश व सल्फर"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Grain Mold (Kharif)","mr":"कणसावरील बुरशी","hi":"दाना सड़न (ग्रेन मोल्ड)"},"symptoms":{"en":"Pink, white, or black fungal growth on maturing grains during late rains.","mr":"पावसामुळे परिपक्व कणसातील दाण्यांवर काळी-गुलाबी बुरशी.","hi":"पकते दानों पर गुलाबी या काली फफूंद लगना।"},"prevention":{"en":"Grow mold-tolerant hybrids and harvest promptly at physiological maturity.","mr":"बुरशी प्रतिकारक वाण निवडा व वेळेवर काढणी करा.","hi":"सहिष्णु किस्म चुनें और समय पर कटाई करें।"},"management":{"en":"Dry harvested earheads rapidly before threshing.","mr":"कणसे तात्काळ उन्हात वाळवून मळणी करा.","hi":"बालियों को तुरंत सुखाकर मड़ाई करें।"}},{"name":{"en":"Charcoal Rot (Rabi)","mr":"खोडकुज (चारकोल रॉट)","hi":"चारकोल सड़न"},"symptoms":{"en":"Lodging of stalks at maturity; shredded pith inside lower stem.","mr":"पक्वतेच्या वेळी ताटे वाकून पडतात व खोड पोकळ होते.","hi":"पकने पर तने गिर जाते हैं और अंदर का भाग खोखला दिखता है।"},"prevention":{"en":"Moisture conservation and avoiding excess plant population.","mr":"ओलावा टिकवणे व शिफारस केलेले रोपांचे अंतर राखणे.","hi":"नमी संरक्षण व उचित पौध संख्या बनाए रखना।"},"management":{"en":"Provide protective irrigation at boot/grain-filling if available.","mr":"शक्य असल्यास दाणे भरताना संरक्षित पाणी द्या.","hi":"संभव हो तो दाने भरते समय हल्की सिंचाई दें।"}}],"pests":[{"name":{"en":"Shoot Fly","mr":"खोडमाशी","hi":"तना मक्खी"},"symptoms":{"en":"Drying of central shoot (\"dead heart\") in 1–4 week old seedlings.","mr":"१ ते ४ आठवड्यांच्या पिकाचा मधला कोंब वाळतो.","hi":"1–4 सप्ताह के पौधों का मध्य भाग सूखना (डेड हार्ट)।"},"prevention":{"en":"Sow early within 7 days of monsoon onset (Kharif) or timely in Rabi.","mr":"पेरणी वेळेवर करा; उशिरा पेरणी टाळा.","hi":"समय पर बुवाई करें; देरी से बुवाई बचें।"},"management":{"en":"Remove dead-heart plants and use fish-meal traps or KVK-guided seed treatment.","mr":"कीडग्रस्त रोपे काढा व कामगंध/मासा सापळे वापरा.","hi":"प्रभावित पौधे निकालें व ट्रैप या KVK सलाह अपनाएं।"}},{"name":{"en":"Sugarcane Aphid / Earhead Bug","mr":"मावा / चिका","hi":"माहू / बाली बग"},"symptoms":{"en":"Sticky honeydew on leaves and shriveled grains.","mr":"पानांवर चिकटा व दाणे पोचट होणे.","hi":"पत्तियों पर चिपचिपा पदार्थ व सिकुड़े दाने।"},"prevention":{"en":"Encourage natural predators and avoid moisture stress.","mr":"मित्र कीटकांचे संवर्धन करा.","hi":"मित्र कीटों को बचाएं।"},"management":{"en":"Spray neem seed kernel extract (5%) or seek KVK guidance if severe.","mr":"५% निंबोळी अर्क फवारणी किंवा केव्हीके सल्ला घ्या.","hi":"5% नीम अर्क छिड़काव या KVK परामर्श लें।"}}]},"harvest":{"durationDays":{"min":105,"max":130,"label":"105–130 days"},"indicators":{"en":"Grains become hard and show black layer at base; leaves start yellowing.","mr":"दाणे टणक होऊन तळाशी काळा थर तयार होतो.","hi":"दाने सख्त हो जाते हैं और निचले हिस्से में काला धब्बा दिखता है।"},"expectedYieldPerAcre":{"en":"8–14 quintals/acre (Rabi rainfed); 15–20 quintals/acre (Kharif/irrigated)","mr":"८–१४ क्विंटल/एकर (रब्बी जिरायती); १५–२० क्विंटल (बागायती)","hi":"8–14 क्विंटल/एकड़ (रबी बारानी); 15–20 क्विंटल (सिंचित)","minQuintal":8,"maxQuintal":20},"storageInstructions":{"en":"Dry threshed grain to <11% moisture; store in gunny bags or metal bins with dried neem leaves.","mr":"दाणे ११% पेक्षा कमी ओलाव्यापर्यंत वाळवून कोरड्या जागी साठवा.","hi":"दानों को 11% से कम नमी तक सुखाकर सूखे भंडार में रखें।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Karnataka","Madhya Pradesh","Rajasthan","Telangana","Andhra Pradesh","Tamil Nadu","Gujarat"],"preferredIrrigation":["rainfed","sprinkler","canal","borewell"],"minFarmSizeRecommendedAcres":0.5}}'::jsonb, 'ICAR-IIMR Hyderabad / MPKV Rahuri Dryland Bulletin'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'M 35-1 (Maldandi)', 'Rabi Pureline', '120–130',
  'Maharashtra, Karnataka, Madhya Pradesh, Rajasthan',
  '4–5 kg/acre',
  480, '5 kg bag',
  '₹/5 kg bag', 'Indicative SAU/certified seed estimate',
  '{"traits":"Benchmark grain & sweet fodder quality"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'sorghum'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Phule Vasudha / Phule Revati', 'Rabi Improved', '115–125',
  'Maharashtra, Karnataka, Madhya Pradesh, Rajasthan',
  '4–5 kg/acre',
  480, '5 kg bag',
  '₹/5 kg bag', 'Indicative SAU/certified seed estimate',
  '{"traits":"MPKV Rahuri high-yielding Rabi varieties"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'sorghum'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'CSH 16 / CSH 25', 'Kharif Hybrid', '105–115',
  'Maharashtra, Karnataka, Madhya Pradesh, Rajasthan',
  '4–5 kg/acre',
  480, '5 kg bag',
  '₹/5 kg bag', 'Indicative SAU/certified seed estimate',
  '{"traits":"High yield & grain mold tolerance"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'sorghum'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Avoid standing water in early seedling stage.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. सुरुवातीला पाणी साचू देऊ नका.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। प्रारंभिक अवस्था में जलभराव से बचें।'
FROM public.crop_knowledge WHERE slug = 'sorghum'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  '2–3 harrowings and bunding/compartmental bunding in Rabi areas to conserve monsoon moisture. Incorporate well-decomposed farmyard manure or compost (2–3 tonnes FYM/acre + Azospirillum & PSB). Ideal soil pH: 6–8.', 'रब्बी ज्वारीसाठी सरी-वाफे / बंदिस्त वाफे करून पावसाचे पाणी जमिनीत मुरवा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (२–३ टन शेणखत/एकर + अझोस्पिरिलम व पीएसबी). आदर्श मातीचा सामू (pH): 6–8.', 'रबी ज्वार क्षेत्रों में नमी संरक्षण हेतु खेत में मेड़बंदी और समतलीकरण करें। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (2–3 टन गोबर खाद/एकड़ + एजोस्पिरिलम व PSB)। उपयुक्त मिट्टी का pH: 6–8।'
FROM public.crop_knowledge WHERE slug = 'sorghum'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (4–5 kg/acre). Recommended varieties: M 35-1 (Maldandi), Phule Vasudha / Phule Revati, CSH 16 / CSH 25. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (४–५ किलो/एकर). शिफारस केलेले वाण: M 35-1 (Maldandi), Phule Vasudha / Phule Revati, CSH 16 / CSH 25. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (4–5 किग्रा/एकड़)। अनुशंसित किस्में: M 35-1 (Maldandi), Phule Vasudha / Phule Revati, CSH 16 / CSH 25। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'sorghum'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Treat with Sulphur (4 g/kg) or Thiram/bio-agent as per KVK against grain smut and shoot fly.', 'दाणी काणी रोगासाठी गंधक (४ ग्रॅम/किलो) किंवा केव्हीके सल्ल्याने बीजप्रक्रिया करा.', 'कंडुआ रोग से बचाव हेतु गंधक (4 ग्राम/किग्रा) या KVK सलाह से बीजोपचार करें।'
FROM public.crop_knowledge WHERE slug = 'sorghum'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (June–July (Kharif); Sept–Oct (Rabi Shalu))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during June–July (Kharif); Sept–Oct (Rabi Shalu) at spacing 45 × 15 cm and depth 3–4 cm. Expected emergence in 4–6 days.', 'जून–जुलै (खरीप); सप्टें–ऑक्टो (रब्बी शाळू ज्वारी) मध्ये ४५ × १५ सें.मी. अंतरावर आणि ३–४ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 4–6 days.', 'जून–जुलाई (खरीफ); सितंबर–अक्तूबर (रबी ज्वार) में 45 × 15 सेमी की दूरी और 3–4 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 4–6 days।'
FROM public.crop_knowledge WHERE slug = 'sorghum'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Low to Moderate (350–500 mm; thrives rainfed or with 1–2 protective irrigations). Preferred methods: Rainfed / Protective Furrow / Sprinkler. Avoid both moisture stress during flowering and prolonged waterlogging.', 'कमी ते मध्यम (३५०–५०० मि.मी.; जिरायती किंवा १–२ संरक्षित पाळ्या). योग्य पद्धती: जिरायती / सरी किंवा तुषार सिंचन. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'कम से मध्यम (350–500 मिमी; वर्षा आधारित या 1–2 सिंचाई)। उपयुक्त विधियां: वर्षा आधारित / फव्वारा सिंचाई। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'sorghum'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–58)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR/MPKV rainfed Rabi guideline: ~20 kg N, 10 kg P2O5/acre; irrigated/Kharif hybrid: ~32–40 kg N, 16 kg P2O5, 16 kg K2O/acre. Adjust per Soil Health Card. Key nutrients: Nitrogen, Phosphorus, Potassium, Sulphur.', 'जिरायती रब्बीसाठी: ~२० किलो नत्र, १० किलो स्फुरद/एकर; बागायतीसाठी: ~३२–४० किलो नत्र, १६ किलो स्फुरद, १६ किलो पालाश/एकर. महत्त्वाची पोषकद्रव्ये: नत्र, स्फुरद, पालाश व गंधक.', 'बारानी रबी: ~20 किग्रा N, 10 किग्रा P2O5/एकड़; सिंचित: ~32–40 किग्रा N, 16 किग्रा P2O5, 16 किग्रा K2O/एकड़। प्रमुख पोषक तत्व: नाइट्रोजन, फास्फोरस, पोटाश व सल्फर।'
FROM public.crop_knowledge WHERE slug = 'sorghum'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'sorghum'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–104 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Grain Mold (Kharif), Charcoal Rot (Rabi) and Shoot Fly, Sugarcane Aphid / Earhead Bug. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. कणसावरील बुरशी, खोडकुज (चारकोल रॉट) आणि खोडमाशी, मावा / चिका साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। दाना सड़न (ग्रेन मोल्ड), चारकोल सड़न तथा तना मक्खी, माहू / बाली बग की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'sorghum'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 44–91',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'sorghum'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 105–130',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Grains become hard and show black layer at base; leaves start yellowing. Expected yield estimate: 8–14 quintals/acre (Rabi rainfed); 15–20 quintals/acre (Kharif/irrigated).', 'दाणे टणक होऊन तळाशी काळा थर तयार होतो. अपेक्षित उत्पादन अंदाज: ८–१४ क्विंटल/एकर (रब्बी जिरायती); १५–२० क्विंटल (बागायती).', 'दाने सख्त हो जाते हैं और निचले हिस्से में काला धब्बा दिखता है। अनुमानित उपज: 8–14 क्विंटल/एकड़ (रबी बारानी); 15–20 क्विंटल (सिंचित)।'
FROM public.crop_knowledge WHERE slug = 'sorghum'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Dry threshed grain to <11% moisture; store in gunny bags or metal bins with dried neem leaves.', 'दाणे ११% पेक्षा कमी ओलाव्यापर्यंत वाळवून कोरड्या जागी साठवा.', 'दानों को 11% से कम नमी तक सुखाकर सूखे भंडार में रखें।'
FROM public.crop_knowledge WHERE slug = 'sorghum'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'pearl-millet', 'Bajra (Pearl Millet)', 'बाजरी', 'बाजरा',
  'Cenchrus americanus (Pennisetum glaucum)', 'cereals', 'Poaceae',
  '/assets/crops/pearl-millet.svg', ARRAY['Kharif', 'Zaid']::TEXT[], ARRAY['Sandy Soil', 'Red Soil', 'Medium Black', 'Alluvial Soil']::TEXT[],
  6, 8, 'low',
  70, 90,
  ARRAY['bajra', 'bajri', 'pearl millet', 'pennisetum', 'kambu']::TEXT[], '{"shortDescription":{"en":"Fast-maturing, heat- and drought-tolerant nutri-cereal suited for light sandy to medium soils.","mr":"कमी पावसाच्या हलक्या ते मध्यम जमिनीत येणारे पोषक तृणधान्य पीक.","hi":"कम वर्षा और हल्की से मध्यम मिट्टी में उगने वाली सूखा-रोधी पोषक अनाज फसल।"},"season":{"seasons":["Kharif","Zaid"],"bestSowingMonths":{"en":"June–July (Kharif); Feb–Mar (Summer irrigated)","mr":"जून–जुलै (खरीप); फेब्रु–मार्च (उन्हाळी)","hi":"जून–जुलाई (खरीफ); फरवरी–मार्च (ग्रीष्म)"},"temperatureC":{"min":24,"max":38,"label":"24–38°C (heat tolerant)"},"climate":{"en":"Warm, dry to semi-arid climate; ideal for 300–600 mm rainfall zones.","mr":"उबदार व कोरडे हवामान; कमी पावसाच्या भागासाठी उत्तम.","hi":"गर्म व अर्ध-शुष्क जलवायु; 300–600 मिमी वर्षा क्षेत्र के लिए उपयुक्त।"},"regionalVariations":{"en":"Rajasthan, Gujarat, Haryana, Maharashtra (Nashik, Ahmednagar, Beed) lead production.","mr":"नाशिक, नगर, बीड व धुळे जिल्ह्यांत मोठ्या प्रमाणावर लागवड.","hi":"राजस्थान, गुजरात, हरियाणा और महाराष्ट्र प्रमुख उत्पादक राज्य हैं।"}},"soil":{"suitableTypes":["Sandy Soil","Red Soil","Medium Black","Alluvial Soil"],"suitableTypesLabel":{"en":"Light Sandy Loam to Medium Well-drained Soils","mr":"हलकी ते मध्यम निचऱ्याची जमीन","hi":"हल्की बलुई दोमट से मध्यम जल-निकास वाली मिट्टी"},"phMin":6,"phMax":8,"soilPreparation":{"en":"1 ploughing + 2 harrowings; avoid heavy compaction so fine seeds emerge uniformly.","mr":"१ नांगरट व २ कुळवण्या करून जमीन भुसभुशीत ठेवा.","hi":"1 जुताई व 2 हैरो चलाकर बारीक व समतल खेत तैयार करें।"},"drainage":{"en":"Does not tolerate standing water; provide gentle field slope drainage.","mr":"पाणी साचणे सहन होत नाही; उतारानुसार निचरा ठेवा.","hi":"जलभराव सहन नहीं होता; उचित निकास बनाए रखें।"}},"seedInfo":{"quantityPerAcre":{"en":"1.5–2 kg/acre","mr":"१.५–२ किलो/एकर","hi":"1.5–2 किग्रा/एकड़"},"treatment":{"en":"Treat with 20% brine to remove ergot sclerotia, wash thoroughly, and apply bio-fungicide/KVK-advised seed treatment.","mr":"अरगट टाळण्यासाठी २०% मिठाच्या द्रावणाची प्रक्रिया करून स्वच्छ धुवा व केव्हीके सल्ल्याने बीजप्रक्रिया करा.","hi":"अरगट से बचाव हेतु 20% नमक घोल से बीज साफ कर KVK सलाह से उपचार करें।"},"spacing":{"en":"45 × 12–15 cm","mr":"४५ × १२–१५ सें.मी.","hi":"45 × 12–15 सेमी"},"depth":{"en":"2–3 cm (shallow sowing)","mr":"२–३ सें.मी. (उथळ पेरणी)","hi":"2–3 सेमी (उथली बुवाई)"},"germinationDays":{"min":3,"max":5,"label":"3–5 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":250,"maxInrPerAcre":700,"packNote":{"en":"Indicative hybrid packs ~₹250–350 per 1.5 kg packet","mr":"अंदाजे संकरित बियाणे ~₹२५०–३५० प्रति १.५ किलो पॅकेट","hi":"अनुमानित संकर बीज ~₹250–350 प्रति 1.5 किग्रा पैकेट"},"retailPrices":[{"variety":"Dhanashakti / Hybrid Bajra","packSize":"1.5 kg packet","approxPriceInr":320,"unit":"₹/1.5 kg pack","note":"Indicative retail estimate"}]}},"waterAndFertilizer":{"waterLevel":"low","waterRequirementMm":"300–450 mm","waterLabel":{"en":"Low (300–450 mm; drought hardy, 1–2 irrigations boost grain filling)","mr":"कमी (३००–४५० मि.मी.; टिकाऊ पीक)","hi":"कम (300–450 मिमी; सूखा सहिष्णु)"},"irrigationMethods":{"en":"Rainfed / Sprinkler","mr":"जिरायती / तुषार सिंचन","hi":"वर्षा आधारित / फव्वारा सिंचाई"},"fertilizerRecommendation":{"en":"ICAR rainfed guideline: ~20–24 kg N, 10–12 kg P2O5/acre (irrigated up to 36 kg N). Apply half N + full P basal and remaining N at 25–30 DAS.","mr":"जिरायती: ~२०–२४ किलो नत्र, १०–१२ किलो स्फुरद/एकर; बागायतीसाठी नत्राची मात्रा ३६ किलोपर्यंत वाढवा.","hi":"बारानी: ~20–24 किग्रा N, 10–12 किग्रा P2O5/एकड़; सिंचित में 36 किग्रा N तक दें।"},"organicOptions":{"en":"2–3 tonnes FYM/acre + Azospirillum","mr":"२–३ टन शेणखत/एकर + अझोस्पिरिलम","hi":"2–3 टन गोबर खाद/एकड़ + एजोस्पिरिलम"},"importantNutrients":{"en":"Nitrogen, Phosphorus, Iron, Zinc","mr":"नत्र, स्फुरद, लोह व झिंक","hi":"नाइट्रोजन, फास्फोरस, आयरन व जिंक"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Downy Mildew (Gosavi)","mr":"गोसावी रोग (डाऊनी मिल्ड्यू)","hi":"जोगिया रोग (तुलासिता)"},"symptoms":{"en":"Yellow leaves and earheads transformed into leafy green structures (\"green ear\").","mr":"कणसाऐवजी हिरवे पानांसारखे घोस तयार होतात.","hi":"बालियों के स्थान पर हरी पत्तियों जैसे गुच्छे बनते हैं।"},"prevention":{"en":"Use resistant hybrids (Adishakti/Dhanashakti) and rogue affected plants early.","mr":"प्रतिकारक वाण वापरा व रोगग्रस्त झाडे उपटून टाका.","hi":"रोधी संकर किस्में बोएं व रोगी पौधे उखाड़ें।"},"management":{"en":"Consult KVK for seed treatment and early field sanitation.","mr":"बीजप्रक्रिया व शेत स्वच्छतेसाठी केव्हीके सल्ला घ्या.","hi":"बीजोपचार और स्वच्छता हेतु KVK परामर्श लें।"}},{"name":{"en":"Ergot","mr":"अरगट रोग","hi":"अरगट रोग"},"symptoms":{"en":"Pinkish sticky honeydew droplets on florets turning into dark hard sclerotia.","mr":"कणसावर गुलाबी चिकट थेंब व नंतर काळे कठीण दाणे.","hi":"बालियों पर गुलाबी चिपचिपा द्रव व काले कठोर कण।"},"prevention":{"en":"Brine-float seeds before sowing and sow early.","mr":"मिठाच्या पाण्यात बियाणे निवडून वेळेवर पेरणी करा.","hi":"नमक के घोल से बीज शोधन और समय पर बुवाई।"},"management":{"en":"Remove infected earheads before harvesting to avoid toxic contamination.","mr":"कापणीपूर्वी रोगग्रस्त कणसे वेगळी काढा.","hi":"कटाई से पहले संक्रमित बालियां अलग नष्ट करें।"}}],"pests":[{"name":{"en":"White Grub","mr":"हुमणी अळी","hi":"सफेद लट (व्हाइट ग्रब)"},"symptoms":{"en":"Seedlings wilt and pull out easily because roots are chewed off.","mr":"रोपे वाळून सहजासहजी उपटून येतात.","hi":"पौधे सूख जाते हैं और जड़ कटने से आसानी से उखड़ जाते हैं।"},"prevention":{"en":"Deep summer ploughing and light traps after first monsoon showers.","mr":"उन्हाळी खोल नांगरट व पहिल्या पावसानंतर प्रकाश सापळे लावा.","hi":"गर्मियों में गहरी जुताई व पहली बारिश के बाद प्रकाश प्रपंच लगाएं।"},"management":{"en":"Apply Metarhizium anisopliae or consult KVK for soil drenching.","mr":"मेटारायझियम जैविक बुरशी किंवा केव्हीके सल्ल्याने उपाय करा.","hi":"मेटाराइजियम या KVK अनुशंसित मिट्टी उपचार करें।"}},{"name":{"en":"Blister Beetle","mr":"भुंगेरे (ब्लिस्टर बीटल)","hi":"फफोला भृंग"},"symptoms":{"en":"Beetles feed on pollen and flowers during peak flowering.","mr":"फुलोऱ्याच्या वेळी परागकण खाऊन दाणे भरू देत नाहीत.","hi":"फूल अवस्था में परागकण खाकर दाने बनने से रोकते हैं।"},"prevention":{"en":"Synchronous sowing across neighboring fields.","mr":"परिसरात एकाच वेळी पेरणी करा.","hi":"क्षेत्र में एक साथ समय पर बुवाई।"},"management":{"en":"Collect beetles manually or use neem spray/KVK advice during heavy swarm.","mr":"निंबोळी अर्क फवारणी किंवा केव्हीके सल्ला घ्या.","hi":"नीम स्प्रे या प्रकोप अधिक होने पर KVK सलाह लें।"}}]},"harvest":{"durationDays":{"min":70,"max":90,"label":"70–90 days"},"indicators":{"en":"Grains become hard and dry; leaves turn yellowish-brown.","mr":"दाणे कठीण होऊन पाने पिवळसर तपकिरी होतात.","hi":"दाने कड़े हो जाते हैं और पत्तियां पीली-भूरी पड़ती हैं।"},"expectedYieldPerAcre":{"en":"7–12 quintals/acre (rainfed); 13–18 quintals/acre (irrigated)","mr":"७–१२ क्विंटल/एकर (जिरायती); १३–१८ क्विंटल (बागायती)","hi":"7–12 क्विंटल/एकड़ (बारानी); 13–18 क्विंटल (सिंचित)","minQuintal":7,"maxQuintal":18},"storageInstructions":{"en":"Dry grain below 11% moisture and keep in moisture-proof bins.","mr":"११% पेक्षा कमी ओलाव्यावर हवाबंद कोठीत साठवा.","hi":"11% से कम नमी तक सुखाकर नमी-रोधी भंडार में रखें।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Rajasthan","Gujarat","Haryana","Uttar Pradesh","Karnataka","Madhya Pradesh"],"preferredIrrigation":["rainfed","sprinkler"],"minFarmSizeRecommendedAcres":0.5}}'::jsonb, 'ICAR-AICRP on Pearl Millet / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Dhanashakti', 'Biofortified OPV', '80–85',
  'Maharashtra, Rajasthan, Gujarat, Haryana',
  '1.5–2 kg/acre',
  320, '1.5 kg packet',
  '₹/1.5 kg pack', 'Indicative retail estimate',
  '{"traits":"High iron & zinc, ICRISAT/MPKV"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'pearl-millet'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Adishakti (DHBH 9071)', 'Hybrid', '80–85',
  'Maharashtra, Rajasthan, Gujarat, Haryana',
  '1.5–2 kg/acre',
  320, '1.5 kg packet',
  '₹/1.5 kg pack', 'Indicative retail estimate',
  '{"traits":"Downy mildew tolerant, bold grain"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'pearl-millet'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'HHB 67 Improved', 'Extra Early Hybrid', '65–70',
  'Maharashtra, Rajasthan, Gujarat, Haryana',
  '1.5–2 kg/acre',
  320, '1.5 kg packet',
  '₹/1.5 kg pack', 'Indicative retail estimate',
  '{"traits":"Ideal for arid Rajasthan/low rainfall"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'pearl-millet'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Does not tolerate standing water; provide gentle field slope drainage.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचणे सहन होत नाही; उतारानुसार निचरा ठेवा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव सहन नहीं होता; उचित निकास बनाए रखें।'
FROM public.crop_knowledge WHERE slug = 'pearl-millet'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  '1 ploughing + 2 harrowings; avoid heavy compaction so fine seeds emerge uniformly. Incorporate well-decomposed farmyard manure or compost (2–3 tonnes FYM/acre + Azospirillum). Ideal soil pH: 6–8.', '१ नांगरट व २ कुळवण्या करून जमीन भुसभुशीत ठेवा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (२–३ टन शेणखत/एकर + अझोस्पिरिलम). आदर्श मातीचा सामू (pH): 6–8.', '1 जुताई व 2 हैरो चलाकर बारीक व समतल खेत तैयार करें। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (2–3 टन गोबर खाद/एकड़ + एजोस्पिरिलम)। उपयुक्त मिट्टी का pH: 6–8।'
FROM public.crop_knowledge WHERE slug = 'pearl-millet'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (1.5–2 kg/acre). Recommended varieties: Dhanashakti, Adishakti (DHBH 9071), HHB 67 Improved. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (१.५–२ किलो/एकर). शिफारस केलेले वाण: Dhanashakti, Adishakti (DHBH 9071), HHB 67 Improved. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (1.5–2 किग्रा/एकड़)। अनुशंसित किस्में: Dhanashakti, Adishakti (DHBH 9071), HHB 67 Improved। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'pearl-millet'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Treat with 20% brine to remove ergot sclerotia, wash thoroughly, and apply bio-fungicide/KVK-advised seed treatment.', 'अरगट टाळण्यासाठी २०% मिठाच्या द्रावणाची प्रक्रिया करून स्वच्छ धुवा व केव्हीके सल्ल्याने बीजप्रक्रिया करा.', 'अरगट से बचाव हेतु 20% नमक घोल से बीज साफ कर KVK सलाह से उपचार करें।'
FROM public.crop_knowledge WHERE slug = 'pearl-millet'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (June–July (Kharif); Feb–Mar (Summer irrigated))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during June–July (Kharif); Feb–Mar (Summer irrigated) at spacing 45 × 12–15 cm and depth 2–3 cm (shallow sowing). Expected emergence in 3–5 days.', 'जून–जुलै (खरीप); फेब्रु–मार्च (उन्हाळी) मध्ये ४५ × १२–१५ सें.मी. अंतरावर आणि २–३ सें.मी. (उथळ पेरणी) खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 3–5 days.', 'जून–जुलाई (खरीफ); फरवरी–मार्च (ग्रीष्म) में 45 × 12–15 सेमी की दूरी और 2–3 सेमी (उथली बुवाई) गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 3–5 days।'
FROM public.crop_knowledge WHERE slug = 'pearl-millet'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Low (300–450 mm; drought hardy, 1–2 irrigations boost grain filling). Preferred methods: Rainfed / Sprinkler. Avoid both moisture stress during flowering and prolonged waterlogging.', 'कमी (३००–४५० मि.मी.; टिकाऊ पीक). योग्य पद्धती: जिरायती / तुषार सिंचन. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'कम (300–450 मिमी; सूखा सहिष्णु)। उपयुक्त विधियां: वर्षा आधारित / फव्वारा सिंचाई। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'pearl-millet'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–39)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR rainfed guideline: ~20–24 kg N, 10–12 kg P2O5/acre (irrigated up to 36 kg N). Apply half N + full P basal and remaining N at 25–30 DAS. Key nutrients: Nitrogen, Phosphorus, Iron, Zinc.', 'जिरायती: ~२०–२४ किलो नत्र, १०–१२ किलो स्फुरद/एकर; बागायतीसाठी नत्राची मात्रा ३६ किलोपर्यंत वाढवा. महत्त्वाची पोषकद्रव्ये: नत्र, स्फुरद, लोह व झिंक.', 'बारानी: ~20–24 किग्रा N, 10–12 किग्रा P2O5/एकड़; सिंचित में 36 किग्रा N तक दें। प्रमुख पोषक तत्व: नाइट्रोजन, फास्फोरस, आयरन व जिंक।'
FROM public.crop_knowledge WHERE slug = 'pearl-millet'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'pearl-millet'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–72 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Downy Mildew (Gosavi), Ergot and White Grub, Blister Beetle. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. गोसावी रोग (डाऊनी मिल्ड्यू), अरगट रोग आणि हुमणी अळी, भुंगेरे (ब्लिस्टर बीटल) साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। जोगिया रोग (तुलासिता), अरगट रोग तथा सफेद लट (व्हाइट ग्रब), फफोला भृंग की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'pearl-millet'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 29–63',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'pearl-millet'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 70–90',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Grains become hard and dry; leaves turn yellowish-brown. Expected yield estimate: 7–12 quintals/acre (rainfed); 13–18 quintals/acre (irrigated).', 'दाणे कठीण होऊन पाने पिवळसर तपकिरी होतात. अपेक्षित उत्पादन अंदाज: ७–१२ क्विंटल/एकर (जिरायती); १३–१८ क्विंटल (बागायती).', 'दाने कड़े हो जाते हैं और पत्तियां पीली-भूरी पड़ती हैं। अनुमानित उपज: 7–12 क्विंटल/एकड़ (बारानी); 13–18 क्विंटल (सिंचित)।'
FROM public.crop_knowledge WHERE slug = 'pearl-millet'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Dry grain below 11% moisture and keep in moisture-proof bins.', '११% पेक्षा कमी ओलाव्यावर हवाबंद कोठीत साठवा.', '11% से कम नमी तक सुखाकर नमी-रोधी भंडार में रखें।'
FROM public.crop_knowledge WHERE slug = 'pearl-millet'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'gram', 'Gram (Chickpea)', 'हरभरा (चणा)', 'चना (ग्राम)',
  'Cicer arietinum', 'pulses', 'Fabaceae',
  '/assets/crops/gram.svg', ARRAY['Rabi']::TEXT[], ARRAY['Black Soil', 'Medium Black', 'Alluvial Soil', 'Clay Loam']::TEXT[],
  6, 8, 'low',
  95, 120,
  ARRAY['chana', 'chickpea', 'harbhara', 'bengal gram', 'kabuli', 'cicer']::TEXT[], '{"shortDescription":{"en":"Premier Rabi pulse crop that fixes atmospheric nitrogen and thrives on residual soil moisture.","mr":"रब्बी हंगामातील प्रमुख कडधान्य पीक; हवेतील नत्र स्थिर करते व कमी पाण्यात उत्तम येते.","hi":"रबी की प्रमुख दलहनी फसल, जो नाइट्रोजन स्थिरीकरण करती है और कम सिंचाई में सफल होती है।"},"season":{"seasons":["Rabi"],"bestSowingMonths":{"en":"Mid-October to mid-November","mr":"ऑक्टोबर मध्यानंतर ते नोव्हेंबर मध्यापर्यंत","hi":"मध्य अक्तूबर से मध्य नवंबर"},"temperatureC":{"min":15,"max":30,"label":"15–30°C (cool & dry)"},"climate":{"en":"Cool, dry winter; frost during flowering and excess humidity cause flower drop and blight.","mr":"थंड व कोरडे हवामान; धुके व जास्त ओलावा फुलोऱ्यास हानिकारक.","hi":"ठंडी व शुष्क जलवायु; पाला और अधिक नमी नुकसानदायक।"},"regionalVariations":{"en":"MP, Maharashtra, Rajasthan grow Desi and Kabuli types; rainfed sowing starts earlier in Oct.","mr":"महाराष्ट्रात जिरायती हरभरा ऑक्टोबर दुसऱ्या पंधरवड्यात तर बागायती नोव्हेंबरमध्ये पेरतात.","hi":"मप्र, महाराष्ट्र व राजस्थान में देसी और काबुली चना प्रमुखता से बोया जाता है।"}},"soil":{"suitableTypes":["Black Soil","Medium Black","Alluvial Soil","Clay Loam"],"suitableTypesLabel":{"en":"Medium to Heavy Black & Alluvial Soils with good drainage","mr":"मध्यम ते भारी काळी व गाळाची निचऱ्याची जमीन","hi":"मध्यम से भारी काली व दोमट जल निकास वाली मिट्टी"},"phMin":6,"phMax":8,"soilPreparation":{"en":"Moderate cloddy tilth is acceptable; avoid over-pulverizing or excessive compaction.","mr":"जास्त बारीक भुगा न करता मध्यम भुसभुशीत जमीन ठेवा.","hi":"मिट्टी को अत्यधिक बारीक किए बिना मध्यम भुरभुरी तैयारी पर्याप्त है।"},"drainage":{"en":"Strict drainage required; even 24 hours of waterlogging triggers wilt.","mr":"पाणी साचल्यास मर रोग लागतो; उत्तम निचरा ठेवा.","hi":"जलभराव से उकठा रोग तेजी से फैलता है; उचित निकास रखें।"}},"seedInfo":{"quantityPerAcre":{"en":"25–30 kg/acre (Desi); 35–40 kg/acre (Kabuli)","mr":"२५–३० किलो/एकर (देशी); ३५–४० किलो (काबुली)","hi":"25–30 किग्रा/एकड़ (देसी); 35–40 किग्रा (काबुली)"},"treatment":{"en":"Treat with Trichoderma viride (4 g/kg) followed by Rhizobium + PSB culture (25 g/kg each) in shade before sowing.","mr":"पेरणीपूर्वी ट्रायकोडर्मा (४ ग्रॅम/किलो) व नंतर रायझोबियम + पीएसबी (२५ ग्रॅम/किलो) चोळून सावलीत वाळवा.","hi":"बुवाई से पहले ट्राइकोडर्मा (4 ग्राम/किग्रा) और फिर राइजोबियम + PSB से बीजोपचार करें।"},"spacing":{"en":"30 × 10 cm (Desi); 45 × 10 cm (Kabuli)","mr":"३० × १० सें.मी. (देशी); ४५ × १० सें.मी. (काबुली)","hi":"30 × 10 सेमी (देसी); 45 × 10 सेमी (काबुली)"},"depth":{"en":"5–7 cm (deeper in dryland for moisture)","mr":"५–७ सें.मी. (जिरायतीत ओलाव्यासाठी थोडे खोल)","hi":"5–7 सेमी"},"germinationDays":{"min":6,"max":9,"label":"6–9 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":2400,"maxInrPerAcre":4500,"packNote":{"en":"Indicative certified Desi seed ~₹85–110/kg; Kabuli ~₹120–150/kg","mr":"अंदाजे देशी बियाणे ~₹८५–११०/किलो; काबुली ~₹१२०–१५०/किलो","hi":"अनुमानित देसी बीज ~₹85–110/किग्रा; काबुली ~₹120–150/किग्रा"},"retailPrices":[{"variety":"Vijay / Jaki 9218 (Certified)","packSize":"30 kg bag","approxPriceInr":2900,"unit":"₹/30 kg bag","note":"Indicative state seed rate"}]}},"waterAndFertilizer":{"waterLevel":"low","waterRequirementMm":"250–350 mm","waterLabel":{"en":"Low (250–350 mm; 1–2 light irrigations at branching & pod filling)","mr":"कमी (२५०–३५० मि.मी.; फांद्या व घाटे भरताना १–२ हलके पाणी)","hi":"कम (250–350 मिमी; शाखा व फली भरते समय 1–2 हल्की सिंचाई)"},"irrigationMethods":{"en":"Rainfed / Sprinkler (light) / Drip","mr":"जिरायती / तुषार (हलके) / ठिबक","hi":"वर्षा आधारित / हल्की फव्वारा / ड्रिप"},"fertilizerRecommendation":{"en":"ICAR pulse guideline: ~10 kg N, 20 kg P2O5, 0–12 kg K2O per acre as basal dose (nitrogen fixation supplies most N). Adjust per Soil Health Card.","mr":"ICAR शिफारस: पेरणीवेळी ~१० किलो नत्र, २० किलो स्फुरद प्रति एकर (नत्र स्थिर करणारे पीक असल्याने जास्त नत्र टाळा).","hi":"ICAR दिशानिर्देश: बुवाई पर ~10 किग्रा N, 20 किग्रा P2O5/एकड़ (राइजोबियम से N पूर्ति होती है)।"},"organicOptions":{"en":"2 tonnes FYM/acre + Rhizobium + PSB + Trichoderma enriched compost","mr":"२ टन शेणखत/एकर + रायझोबियम + पीएसबी","hi":"2 टन गोबर खाद/एकड़ + राइजोबियम + PSB"},"importantNutrients":{"en":"Phosphorus, Sulphur, Boron, Molybdenum","mr":"स्फुरद, गंधक, बोरॉन","hi":"फास्फोरस, सल्फर, बोरॉन"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Fusarium Wilt (Mar)","mr":"मर रोग (विल्ट)","hi":"उकठा रोग (विल्ट)"},"symptoms":{"en":"Drooping and drying of whole plants in patches; dark brown xylem when stem is split.","mr":"झाडे हिरवी असतानाच कोमेजून वाळतात; खोड चिरल्यास आत काळी रेघ दिसते.","hi":"पौधे अचानक मुरझाकर सूख जाते हैं; तना चीरने पर अंदर कालापन दिखता है।"},"prevention":{"en":"Grow wilt-resistant varieties (Vijay, Digvijay, Jaki 9218), 3-year crop rotation, Trichoderma seed treatment.","mr":"मर प्रतिकारक वाण, ३ वर्षे पीक फेरपालट व ट्रायकोडर्मा बीजप्रक्रिया.","hi":"उकठा रोधी किस्में, 3 वर्षीय फसल चक्र और ट्राइकोडर्मा बीजोपचार।"},"management":{"en":"Avoid excess irrigation in heavy soils; uproot wilted plants.","mr":"अति सिंचन टाळा व वाळलेली झाडे काढून नष्ट करा.","hi":"अधिक सिंचाई से बचें व रोगी पौधे निकालें।"}},{"name":{"en":"Dry Root Rot","mr":"कोरडा मूळकूज","hi":"सूखा जड़ सड़न"},"symptoms":{"en":"Sudden drying during warm spells; taproot brittle and lacks lateral roots.","mr":"उष्ण हवामानात झाडे वाळतात व सोटमूळ ठिसूळ होते.","hi":"गर्मी बढ़ने पर पौधे सूखते हैं और मुख्य जड़ भंगुर हो जाती है।"},"prevention":{"en":"Timely sowing and conserve moisture.","mr":"वेळेवर पेरणी करा.","hi":"समय पर बुवाई करें।"},"management":{"en":"Light protective irrigation if dry spell coincides with podding.","mr":"घाटे भरताना जास्त ताण असल्यास हलके पाणी द्या.","hi":"सूखा पड़ने पर हल्की सिंचाई दें।"}}],"pests":[{"name":{"en":"Pod Borer (Helicoverpa armigera)","mr":"घाटे अळी","hi":"फली छेदक (इल्ली)"},"symptoms":{"en":"Green/brown caterpillars bore circular holes into pods and eat developing seeds.","mr":"अळी घाट्यांना गोल छिद्र पाडून आतील दाणे खाते.","hi":"सुंडी फलियों में गोल छेद कर अंदर के दाने खाती है।"},"prevention":{"en":"Install 20–25 bird perches/acre and 4–5 pheromone traps/acre; nipping at 35–40 DAS boosts branching.","mr":"एकरी २०–२५ पक्षी थांबे व ४–५ कामगंध सापळे लावा; शेंडे खुडणी करा.","hi":"प्रति एकड़ 20–25 पक्षी मचान और 4–5 फेरोमोन ट्रैप लगाएं।"},"management":{"en":"Spray HaNPV / neem seed extract (5%) at egg/early instar stage; consult KVK for threshold control.","mr":"लहान अळी अवस्थेत एचएएनपीव्ही (HaNPV) किंवा ५% निंबोळी अर्क वापरा; केव्हीके मार्गदर्शन घ्या.","hi":"प्रारंभिक अवस्था में HaNPV या 5% नीम अर्क का छिड़काव करें।"}},{"name":{"en":"Cutworm","mr":"कातरणारी अळी","hi":"कटुआ इल्ली"},"symptoms":{"en":"Young seedlings cut cleanly at ground level overnight.","mr":"रात्रीच्या वेळी जमिनीलगत कोवळी रोपे कापली जातात.","hi":"रात में जमीन की सतह से नए पौधे कट जाते हैं।"},"prevention":{"en":"Deep summer ploughing and clean bunds.","mr":"उन्हाळी खोल नांगरट व स्वच्छ बांध.","hi":"गहरी जुताई व साफ मेड़ें।"},"management":{"en":"Light irrigation or KVK-guided baiting if localized.","mr":"प्रादुर्भाव दिसताच केव्हीके सल्ल्याने उपाय करा.","hi":"प्रकोप दिखने पर KVK सलाह अनुसार प्रबंधन करें।"}}]},"harvest":{"durationDays":{"min":95,"max":120,"label":"95–120 days"},"indicators":{"en":"Leaves turn reddish-brown and fall; pods turn straw-yellow and rattle.","mr":"पाने गळून घाटे पिवळसर तपकिरी व खुळखुळणारे होतात.","hi":"पत्तियां झड़ जाती हैं और फलियां भूरे-पीले रंग की होकर खनखनाने लगती हैं।"},"expectedYieldPerAcre":{"en":"6–10 quintals/acre (rainfed); 10–13 quintals/acre (irrigated)","mr":"६–१० क्विंटल/एकर (जिरायती); १०–१३ क्विंटल (बागायती)","hi":"6–10 क्विंटल/एकड़ (बारानी); 10–13 क्विंटल (सिंचित)","minQuintal":6,"maxQuintal":13},"storageInstructions":{"en":"Dry seed to 9–10% moisture; store in airtight bins to prevent pulse beetle (bruchids).","mr":"९–१०% ओलाव्यावर हवाबंद साठवा जेणेकरून भुंगे (किडे) लागू नयेत.","hi":"9–10% नमी तक सुखाकर एयरटाइट बिन में रखें ताकि घुन न लगे।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Madhya Pradesh","Rajasthan","Karnataka","Uttar Pradesh","Gujarat","Andhra Pradesh"],"preferredIrrigation":["rainfed","sprinkler","drip"],"minFarmSizeRecommendedAcres":0.5}}'::jsonb, 'ICAR-IIPR Kanpur / MPKV Rahuri Pulse Production Guide'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Vijay', 'Desi Wilt-Resistant', '105–110',
  'Maharashtra, Madhya Pradesh, Rajasthan, Karnataka',
  '25–30 kg/acre (Desi); 35–40 kg/acre (Kabuli)',
  2900, '30 kg bag',
  '₹/30 kg bag', 'Indicative state seed rate',
  '{"traits":"Popular MPKV variety for rainfed/irrigated areas"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'gram'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Digvijay', 'Desi Bold Seed', '105–110',
  'Maharashtra, Madhya Pradesh, Rajasthan, Karnataka',
  '25–30 kg/acre (Desi); 35–40 kg/acre (Kabuli)',
  2900, '30 kg bag',
  '₹/30 kg bag', 'Indicative state seed rate',
  '{"traits":"Wilt tolerant, bold yellow-brown grain"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'gram'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Jaki 9218', 'Desi High Yield', '100–110',
  'Maharashtra, Madhya Pradesh, Rajasthan, Karnataka',
  '25–30 kg/acre (Desi); 35–40 kg/acre (Kabuli)',
  2900, '30 kg bag',
  '₹/30 kg bag', 'Indicative state seed rate',
  '{"traits":"PDKV Akola / MP widely grown variety"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'gram'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'PKV Kabuli-2 / Kripa', 'Kabuli Extra Bold', '110–120',
  'Maharashtra, Madhya Pradesh, Rajasthan, Karnataka',
  '25–30 kg/acre (Desi); 35–40 kg/acre (Kabuli)',
  2900, '30 kg bag',
  '₹/30 kg bag', 'Indicative state seed rate',
  '{"traits":"High market value irrigated Kabuli"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'gram'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Strict drainage required; even 24 hours of waterlogging triggers wilt.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचल्यास मर रोग लागतो; उत्तम निचरा ठेवा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव से उकठा रोग तेजी से फैलता है; उचित निकास रखें।'
FROM public.crop_knowledge WHERE slug = 'gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Moderate cloddy tilth is acceptable; avoid over-pulverizing or excessive compaction. Incorporate well-decomposed farmyard manure or compost (2 tonnes FYM/acre + Rhizobium + PSB + Trichoderma enriched compost). Ideal soil pH: 6–8.', 'जास्त बारीक भुगा न करता मध्यम भुसभुशीत जमीन ठेवा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (२ टन शेणखत/एकर + रायझोबियम + पीएसबी). आदर्श मातीचा सामू (pH): 6–8.', 'मिट्टी को अत्यधिक बारीक किए बिना मध्यम भुरभुरी तैयारी पर्याप्त है। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (2 टन गोबर खाद/एकड़ + राइजोबियम + PSB)। उपयुक्त मिट्टी का pH: 6–8।'
FROM public.crop_knowledge WHERE slug = 'gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (25–30 kg/acre (Desi); 35–40 kg/acre (Kabuli)). Recommended varieties: Vijay, Digvijay, Jaki 9218. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (२५–३० किलो/एकर (देशी); ३५–४० किलो (काबुली)). शिफारस केलेले वाण: Vijay, Digvijay, Jaki 9218. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (25–30 किग्रा/एकड़ (देसी); 35–40 किग्रा (काबुली))। अनुशंसित किस्में: Vijay, Digvijay, Jaki 9218। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Treat with Trichoderma viride (4 g/kg) followed by Rhizobium + PSB culture (25 g/kg each) in shade before sowing.', 'पेरणीपूर्वी ट्रायकोडर्मा (४ ग्रॅम/किलो) व नंतर रायझोबियम + पीएसबी (२५ ग्रॅम/किलो) चोळून सावलीत वाळवा.', 'बुवाई से पहले ट्राइकोडर्मा (4 ग्राम/किग्रा) और फिर राइजोबियम + PSB से बीजोपचार करें।'
FROM public.crop_knowledge WHERE slug = 'gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (Mid-October to mid-November)',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during Mid-October to mid-November at spacing 30 × 10 cm (Desi); 45 × 10 cm (Kabuli) and depth 5–7 cm (deeper in dryland for moisture). Expected emergence in 6–9 days.', 'ऑक्टोबर मध्यानंतर ते नोव्हेंबर मध्यापर्यंत मध्ये ३० × १० सें.मी. (देशी); ४५ × १० सें.मी. (काबुली) अंतरावर आणि ५–७ सें.मी. (जिरायतीत ओलाव्यासाठी थोडे खोल) खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 6–9 days.', 'मध्य अक्तूबर से मध्य नवंबर में 30 × 10 सेमी (देसी); 45 × 10 सेमी (काबुली) की दूरी और 5–7 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 6–9 days।'
FROM public.crop_knowledge WHERE slug = 'gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Low (250–350 mm; 1–2 light irrigations at branching & pod filling). Preferred methods: Rainfed / Sprinkler (light) / Drip. Avoid both moisture stress during flowering and prolonged waterlogging.', 'कमी (२५०–३५० मि.मी.; फांद्या व घाटे भरताना १–२ हलके पाणी). योग्य पद्धती: जिरायती / तुषार (हलके) / ठिबक. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'कम (250–350 मिमी; शाखा व फली भरते समय 1–2 हल्की सिंचाई)। उपयुक्त विधियां: वर्षा आधारित / हल्की फव्वारा / ड्रिप। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–52)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR pulse guideline: ~10 kg N, 20 kg P2O5, 0–12 kg K2O per acre as basal dose (nitrogen fixation supplies most N). Adjust per Soil Health Card. Key nutrients: Phosphorus, Sulphur, Boron, Molybdenum.', 'ICAR शिफारस: पेरणीवेळी ~१० किलो नत्र, २० किलो स्फुरद प्रति एकर (नत्र स्थिर करणारे पीक असल्याने जास्त नत्र टाळा). महत्त्वाची पोषकद्रव्ये: स्फुरद, गंधक, बोरॉन.', 'ICAR दिशानिर्देश: बुवाई पर ~10 किग्रा N, 20 किग्रा P2O5/एकड़ (राइजोबियम से N पूर्ति होती है)। प्रमुख पोषक तत्व: फास्फोरस, सल्फर, बोरॉन।'
FROM public.crop_knowledge WHERE slug = 'gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–96 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Fusarium Wilt (Mar), Dry Root Rot and Pod Borer (Helicoverpa armigera), Cutworm. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. मर रोग (विल्ट), कोरडा मूळकूज आणि घाटे अळी, कातरणारी अळी साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। उकठा रोग (विल्ट), सूखा जड़ सड़न तथा फली छेदक (इल्ली), कटुआ इल्ली की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 40–84',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 95–120',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Leaves turn reddish-brown and fall; pods turn straw-yellow and rattle. Expected yield estimate: 6–10 quintals/acre (rainfed); 10–13 quintals/acre (irrigated).', 'पाने गळून घाटे पिवळसर तपकिरी व खुळखुळणारे होतात. अपेक्षित उत्पादन अंदाज: ६–१० क्विंटल/एकर (जिरायती); १०–१३ क्विंटल (बागायती).', 'पत्तियां झड़ जाती हैं और फलियां भूरे-पीले रंग की होकर खनखनाने लगती हैं। अनुमानित उपज: 6–10 क्विंटल/एकड़ (बारानी); 10–13 क्विंटल (सिंचित)।'
FROM public.crop_knowledge WHERE slug = 'gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Dry seed to 9–10% moisture; store in airtight bins to prevent pulse beetle (bruchids).', '९–१०% ओलाव्यावर हवाबंद साठवा जेणेकरून भुंगे (किडे) लागू नयेत.', '9–10% नमी तक सुखाकर एयरटाइट बिन में रखें ताकि घुन न लगे।'
FROM public.crop_knowledge WHERE slug = 'gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'pigeon-pea', 'Pigeon Pea (Tur / Arhar)', 'तूर', 'अरहर (तूर)',
  'Cajanus cajan', 'pulses', 'Fabaceae',
  '/assets/crops/pigeon-pea.svg', ARRAY['Kharif']::TEXT[], ARRAY['Black Soil', 'Medium Black', 'Red Soil', 'Alluvial Soil']::TEXT[],
  6, 7.8, 'low',
  140, 185,
  ARRAY['tur', 'toor', 'arhar', 'red gram', 'cajanus']::TEXT[], '{"shortDescription":{"en":"Deep-rooted Kharif pulse ideal for intercropping with soybean/cotton and dryland resilience.","mr":"सोयाबीन व कापसासोबत आंतरपीक म्हणून लोकप्रिय असलेले खोल मुळांचे खरीप कडधान्य.","hi":"गहरी जड़ वाली खरीफ दलहनी फसल, सोयाबीन और कपास के साथ अंतर-फसल के लिए उत्तम।"},"season":{"seasons":["Kharif"],"bestSowingMonths":{"en":"June to mid-July (with monsoon onset)","mr":"जून ते जुलै मध्यापर्यंत (मॉन्सूनच्या पहिल्या पावसानंतर)","hi":"जून से मध्य जुलाई (मानसून आगमन पर)"},"temperatureC":{"min":22,"max":35,"label":"22–35°C (frost-sensitive)"},"climate":{"en":"Warm tropical/subtropical climate; dry weather preferred during flowering & podding.","mr":"उबदार हवामान; फुलोरा व शेंगा भरताना कोरडे हवामान उत्तम.","hi":"गर्म जलवायु; फूल व फली अवस्था में शुष्क मौसम उपयुक्त।"},"regionalVariations":{"en":"Maharashtra/Karnataka grow BSMR 736, BDN 711 (150–180 days); North India grows early Pusa 992 (130–145 days).","mr":"मराठवाडा व विदर्भात BSMR 736, BDN 711, PKV Tara प्रमुख; सोयाबीनसोबत ४:२ किंवा ६:२ आंतरपीक.","hi":"महाराष्ट्र व कर्नाटक में मध्यम-दीर्घ अवधि; उत्तर भारत में अगेती किस्में।"}},"soil":{"suitableTypes":["Black Soil","Medium Black","Red Soil","Alluvial Soil"],"suitableTypesLabel":{"en":"Well-drained Medium Black, Red & Loamy Soils","mr":"चांगला निचरा असलेली मध्यम काळी व तांबडी जमीन","hi":"अच्छी जल निकास वाली मध्यम काली, लाल व दोमट मिट्टी"},"phMin":6,"phMax":7.8,"soilPreparation":{"en":"1 deep ploughing + 2 harrowings; ridge-furrow or raised bed sowing protects against monsoon waterlogging.","mr":"गादीवाफा (BBF) किंवा सरी-वरंब्यावर पेरणी केल्यास पावसाच्या पाण्यापासून संरक्षण होते.","hi":"मेड़-नाली या उठी हुई क्यारी (BBF) पर बुवाई से जलभराव से बचाव होता है।"},"drainage":{"en":"Never allow stagnant water; Phytophthora blight worsens in poorly drained low spots.","mr":"पाणी साचू देऊ नका; सखल भागात पाण्याचा निचरा करा.","hi":"जलभराव से फाइटोफ्थोरा झुलसा बढ़ता है; निकास सुनिश्चित करें।"}},"seedInfo":{"quantityPerAcre":{"en":"4–5 kg/acre (sole crop); 1.5–2 kg/acre (intercrop)","mr":"४–५ किलो/एकर (सलग); १.५–२ किलो (आंतरपीक)","hi":"4–5 किग्रा/एकड़ (एकल); 1.5–2 किग्रा (अंतर-फसल)"},"treatment":{"en":"Treat with Trichoderma (4 g/kg) and Rhizobium + PSB before sowing.","mr":"ट्रायकोडर्मा (४ ग्रॅम/किलो) व रायझोबियम + पीएसबी बीजप्रक्रिया करा.","hi":"बुवाई से पहले ट्राइकोडर्मा व राइजोबियम + PSB से बीजोपचार करें।"},"spacing":{"en":"90 × 20 cm or 120 × 30 cm (sole); row-intercrop 4:2 or 6:2","mr":"९० × २० सें.मी. किंवा १२० × ३० सें.मी. (सलग)","hi":"90 × 20 सेमी या 120 × 30 सेमी"},"depth":{"en":"4–5 cm","mr":"४–५ सें.मी.","hi":"4–5 सेमी"},"germinationDays":{"min":5,"max":8,"label":"5–8 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":600,"maxInrPerAcre":1000,"packNote":{"en":"Indicative certified seed ~₹140–180/kg","mr":"अंदाजे प्रमाणित बियाणे ~₹१४०–१८०/किलो","hi":"अनुमानित प्रमाणित बीज ~₹140–180/किग्रा"},"retailPrices":[{"variety":"BDN 711 / BSMR 736 (Certified)","packSize":"3 kg bag","approxPriceInr":480,"unit":"₹/3 kg bag","note":"Indicative SAU/certified estimate"}]}},"waterAndFertilizer":{"waterLevel":"low","waterRequirementMm":"400–600 mm","waterLabel":{"en":"Low to Moderate (mostly Kharif rainfed; 1–2 irrigations at branching & pod fill double yield)","mr":"कमी ते मध्यम (प्रामुख्याने पावसावर; फुलोरा व शेंगा भरताना १–२ पाळ्या फायदेशीर)","hi":"कम से मध्यम (वर्षा आधारित; फूल व फली अवस्था में सिंचाई लाभदायक)"},"irrigationMethods":{"en":"Rainfed / Protective Drip or Furrow","mr":"जिरायती / संरक्षित ठिबक किंवा सरी सिंचन","hi":"वर्षा आधारित / ड्रिप या नाली सिंचाई"},"fertilizerRecommendation":{"en":"ICAR general basal dose: ~10 kg N, 20 kg P2O5, 10 kg K2O per acre + 8 kg Sulphur/acre where deficient. Adjust per Soil Health Card.","mr":"ICAR शिफारस: पेरणीवेळी ~१० किलो नत्र, २० किलो स्फुरद, १० किलो पालाश प्रति एकर.","hi":"ICAR दिशानिर्देश: बुवाई पर ~10 किग्रा N, 20 किग्रा P2O5, 10 किग्रा K2O/एकड़।"},"organicOptions":{"en":"2–3 tonnes FYM/acre + Rhizobium & PSB","mr":"२–३ टन शेणखत/एकर + रायझोबियम व पीएसबी","hi":"2–3 टन गोबर खाद/एकड़ + राइजोबियम व PSB"},"importantNutrients":{"en":"Phosphorus, Sulphur, Zinc, Boron","mr":"स्फुरद, गंधक, झिंक व बोरॉन","hi":"फास्फोरस, सल्फर, जिंक व बोरॉन"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Fusarium Wilt & Sterility Mosaic","mr":"मर रोग व वांझ रोग","hi":"उकठा व बांझपन मोजेक"},"symptoms":{"en":"Sudden wilting or bushy stunted plants with pale mosaic leaves and no pods.","mr":"झाडे वाळणे किंवा झुडपासारखी वाढून शेंगा न लागणे.","hi":"पौधों का सूखना या झाड़ीदार वृद्धि व फली न बनना।"},"prevention":{"en":"Use dual-resistant varieties (BSMR 736, Asha) and intercrop with sorghum/soybean.","mr":"दुहेरी प्रतिकारक वाण वापरा व पिकांची फेरपालट करा.","hi":"दोहरी रोगरोधी किस्में बोएं व अंतर-फसल लें।"},"management":{"en":"Uproot sterility-mosaic affected plants early to check mite vectors.","mr":"वांध रोगग्रस्त झाडे वेळीच उपटून नष्ट करा.","hi":"बांझपन प्रभावित पौधे तुरंत नष्ट करें।"}},{"name":{"en":"Phytophthora Stem Blight","mr":"फायटोप्थोरा खोड करपा","hi":"फाइटोफ्थोरा तना झुलसा"},"symptoms":{"en":"Brown sunken lesions girdling stem near soil surface after heavy rain.","mr":"अतिपावसानंतर जमिनीलगत खोडावर काळे-तपकिरी चट्टे.","hi":"भारी वर्षा के बाद जमीन के पास तने पर धब्बे।"},"prevention":{"en":"Sow on ridges/BBF and maintain clear field drainage.","mr":"गादीवाफ्यावर लागवड व निचरा चारी ठेवा.","hi":"मेड़ पर बुवाई और जल निकास सुनिश्चित करें।"},"management":{"en":"Consult KVK for protective drenching if waterlogging occurred.","mr":"गरज भासल्यास केव्हीके सल्ल्याने उपाय करा.","hi":"आवश्यकतानुसार KVK परामर्श लें।"}}],"pests":[{"name":{"en":"Pod Borer (Helicoverpa) & Maruca Webbing","mr":"घाटे अळी व शेंगा पोखरणारी अळी","hi":"फली छेदक व फली जाला कीट"},"symptoms":{"en":"Webbed flowers/pods and bored holes in developing pods.","mr":"फुले व शेंगा जाळीत गुंडाळणे व शेंगांना छिद्र.","hi":"फूल व फलियां जाले में लिपटना और छेद दिखना।"},"prevention":{"en":"Bird perches (20/acre), pheromone traps, and nipping at 45–50 DAS.","mr":"पक्षी थांबे, कामगंध सापळे व निपिंग करा.","hi":"पक्षी मचान व फेरोमोन ट्रैप लगाएं।"},"management":{"en":"Spray neem extract (5%) or HaNPV at flowering; consult KVK for threshold sprays.","mr":"फुलोऱ्यापासून ५% निंबोळी अर्क / HaNPV वापरा; जास्त प्रादुर्भावात केव्हीके सल्ला घ्या.","hi":"फूल अवस्था में 5% नीम अर्क / HaNPV व KVK सलाह अपनाएं।"}},{"name":{"en":"Pod Fly","mr":"शेंगमाशी","hi":"फली मक्खी"},"symptoms":{"en":"Maggots damage seeds inside pods with tiny pinhead exit holes.","mr":"शेंगेतील दाणे किडतात व लहान छिद्र दिसते.","hi":"फली के अंदर दाने खराब होते हैं व छोटे छिद्र दिखते हैं।"},"prevention":{"en":"Timely sowing and avoid staggered flowering.","mr":"वेळेवर पेरणी करा.","hi":"समय पर बुवाई करें।"},"management":{"en":"Monitor late-maturing varieties closely and follow KVK spray schedule.","mr":"मध्यम-उशिरा वाणांवर लक्ष ठेवून केव्हीके सल्ला घ्या.","hi":"पछेती किस्मों की निगरानी कर KVK से सलाह लें।"}}]},"harvest":{"durationDays":{"min":140,"max":185,"label":"140–185 days"},"indicators":{"en":"75–80% of pods turn dry brown and leaves begin shedding.","mr":"७५–८०% शेंगा तपकिरी होऊन वाळतात.","hi":"75–80% फलियां भूरी व सूखी हो जाती हैं।"},"expectedYieldPerAcre":{"en":"6–10 quintals/acre (sole crop)","mr":"६–१० क्विंटल/एकर (सलग पीक)","hi":"6–10 क्विंटल/एकड़ (एकल फसल)","minQuintal":6,"maxQuintal":10},"storageInstructions":{"en":"Sun-dry clean grain to 9% moisture; store in airtight bins/bags.","mr":"दाणे ९% ओलाव्यापर्यंत वाळवून हवाबंद साठवा.","hi":"दानों को 9% नमी तक सुखाकर हवाबंद भंडारित करें।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Karnataka","Madhya Pradesh","Uttar Pradesh","Gujarat","Telangana","Jharkhand","Odisha"],"preferredIrrigation":["rainfed","drip","sprinkler"],"minFarmSizeRecommendedAcres":0.5}}'::jsonb, 'ICAR-IIPR / VNMKV Parbhani / PDKV Akola'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'BDN 711', 'Wilt/Sterility Mosaic Tolerant', '150–160',
  'Maharashtra, Karnataka, Madhya Pradesh, Uttar Pradesh',
  '4–5 kg/acre (sole crop); 1.5–2 kg/acre (intercrop)',
  480, '3 kg bag',
  '₹/3 kg bag', 'Indicative SAU/certified estimate',
  '{"traits":"White seeded, suitable for light-medium soils"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'pigeon-pea'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'BSMR 736', 'Medium-Late Resistant', '170–180',
  'Maharashtra, Karnataka, Madhya Pradesh, Uttar Pradesh',
  '4–5 kg/acre (sole crop); 1.5–2 kg/acre (intercrop)',
  480, '3 kg bag',
  '₹/3 kg bag', 'Indicative SAU/certified estimate',
  '{"traits":"Red seeded, wilt & sterility mosaic resistant"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'pigeon-pea'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'PKV Tara', 'Medium Duration', '175–180',
  'Maharashtra, Karnataka, Madhya Pradesh, Uttar Pradesh',
  '4–5 kg/acre (sole crop); 1.5–2 kg/acre (intercrop)',
  480, '3 kg bag',
  '₹/3 kg bag', 'Indicative SAU/certified estimate',
  '{"traits":"PDKV Akola variety for Vidarbha/Marathwada"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'pigeon-pea'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'ICPL 87119 (Asha)', 'Medium-Late', '165–175',
  'Maharashtra, Karnataka, Madhya Pradesh, Uttar Pradesh',
  '4–5 kg/acre (sole crop); 1.5–2 kg/acre (intercrop)',
  480, '3 kg bag',
  '₹/3 kg bag', 'Indicative SAU/certified estimate',
  '{"traits":"Dual disease resistant"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'pigeon-pea'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Never allow stagnant water; Phytophthora blight worsens in poorly drained low spots.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचू देऊ नका; सखल भागात पाण्याचा निचरा करा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव से फाइटोफ्थोरा झुलसा बढ़ता है; निकास सुनिश्चित करें।'
FROM public.crop_knowledge WHERE slug = 'pigeon-pea'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  '1 deep ploughing + 2 harrowings; ridge-furrow or raised bed sowing protects against monsoon waterlogging. Incorporate well-decomposed farmyard manure or compost (2–3 tonnes FYM/acre + Rhizobium & PSB). Ideal soil pH: 6–7.8.', 'गादीवाफा (BBF) किंवा सरी-वरंब्यावर पेरणी केल्यास पावसाच्या पाण्यापासून संरक्षण होते. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (२–३ टन शेणखत/एकर + रायझोबियम व पीएसबी). आदर्श मातीचा सामू (pH): 6–7.8.', 'मेड़-नाली या उठी हुई क्यारी (BBF) पर बुवाई से जलभराव से बचाव होता है। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (2–3 टन गोबर खाद/एकड़ + राइजोबियम व PSB)। उपयुक्त मिट्टी का pH: 6–7.8।'
FROM public.crop_knowledge WHERE slug = 'pigeon-pea'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (4–5 kg/acre (sole crop); 1.5–2 kg/acre (intercrop)). Recommended varieties: BDN 711, BSMR 736, PKV Tara. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (४–५ किलो/एकर (सलग); १.५–२ किलो (आंतरपीक)). शिफारस केलेले वाण: BDN 711, BSMR 736, PKV Tara. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (4–5 किग्रा/एकड़ (एकल); 1.5–2 किग्रा (अंतर-फसल))। अनुशंसित किस्में: BDN 711, BSMR 736, PKV Tara। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'pigeon-pea'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Treat with Trichoderma (4 g/kg) and Rhizobium + PSB before sowing.', 'ट्रायकोडर्मा (४ ग्रॅम/किलो) व रायझोबियम + पीएसबी बीजप्रक्रिया करा.', 'बुवाई से पहले ट्राइकोडर्मा व राइजोबियम + PSB से बीजोपचार करें।'
FROM public.crop_knowledge WHERE slug = 'pigeon-pea'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (June to mid-July (with monsoon onset))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during June to mid-July (with monsoon onset) at spacing 90 × 20 cm or 120 × 30 cm (sole); row-intercrop 4:2 or 6:2 and depth 4–5 cm. Expected emergence in 5–8 days.', 'जून ते जुलै मध्यापर्यंत (मॉन्सूनच्या पहिल्या पावसानंतर) मध्ये ९० × २० सें.मी. किंवा १२० × ३० सें.मी. (सलग) अंतरावर आणि ४–५ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 5–8 days.', 'जून से मध्य जुलाई (मानसून आगमन पर) में 90 × 20 सेमी या 120 × 30 सेमी की दूरी और 4–5 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 5–8 days।'
FROM public.crop_knowledge WHERE slug = 'pigeon-pea'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Low to Moderate (mostly Kharif rainfed; 1–2 irrigations at branching & pod fill double yield). Preferred methods: Rainfed / Protective Drip or Furrow. Avoid both moisture stress during flowering and prolonged waterlogging.', 'कमी ते मध्यम (प्रामुख्याने पावसावर; फुलोरा व शेंगा भरताना १–२ पाळ्या फायदेशीर). योग्य पद्धती: जिरायती / संरक्षित ठिबक किंवा सरी सिंचन. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'कम से मध्यम (वर्षा आधारित; फूल व फली अवस्था में सिंचाई लाभदायक)। उपयुक्त विधियां: वर्षा आधारित / ड्रिप या नाली सिंचाई। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'pigeon-pea'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–77)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR general basal dose: ~10 kg N, 20 kg P2O5, 10 kg K2O per acre + 8 kg Sulphur/acre where deficient. Adjust per Soil Health Card. Key nutrients: Phosphorus, Sulphur, Zinc, Boron.', 'ICAR शिफारस: पेरणीवेळी ~१० किलो नत्र, २० किलो स्फुरद, १० किलो पालाश प्रति एकर. महत्त्वाची पोषकद्रव्ये: स्फुरद, गंधक, झिंक व बोरॉन.', 'ICAR दिशानिर्देश: बुवाई पर ~10 किग्रा N, 20 किग्रा P2O5, 10 किग्रा K2O/एकड़। प्रमुख पोषक तत्व: फास्फोरस, सल्फर, जिंक व बोरॉन।'
FROM public.crop_knowledge WHERE slug = 'pigeon-pea'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'pigeon-pea'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–148 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Fusarium Wilt & Sterility Mosaic, Phytophthora Stem Blight and Pod Borer (Helicoverpa) & Maruca Webbing, Pod Fly. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. मर रोग व वांझ रोग, फायटोप्थोरा खोड करपा आणि घाटे अळी व शेंगा पोखरणारी अळी, शेंगमाशी साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। उकठा व बांझपन मोजेक, फाइटोफ्थोरा तना झुलसा तथा फली छेदक व फली जाला कीट, फली मक्खी की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'pigeon-pea'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 59–130',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'pigeon-pea'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 140–185',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  '75–80% of pods turn dry brown and leaves begin shedding. Expected yield estimate: 6–10 quintals/acre (sole crop).', '७५–८०% शेंगा तपकिरी होऊन वाळतात. अपेक्षित उत्पादन अंदाज: ६–१० क्विंटल/एकर (सलग पीक).', '75–80% फलियां भूरी व सूखी हो जाती हैं। अनुमानित उपज: 6–10 क्विंटल/एकड़ (एकल फसल)।'
FROM public.crop_knowledge WHERE slug = 'pigeon-pea'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Sun-dry clean grain to 9% moisture; store in airtight bins/bags.', 'दाणे ९% ओलाव्यापर्यंत वाळवून हवाबंद साठवा.', 'दानों को 9% नमी तक सुखाकर हवाबंद भंडारित करें।'
FROM public.crop_knowledge WHERE slug = 'pigeon-pea'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'green-gram', 'Green Gram (Moong)', 'मूग', 'मूंग (हरा चना)',
  'Vigna radiata', 'pulses', 'Fabaceae',
  '/assets/crops/green-gram.svg', ARRAY['Kharif', 'Zaid']::TEXT[], ARRAY['Black Soil', 'Medium Black', 'Alluvial Soil', 'Red Soil', 'Sandy Loam']::TEXT[],
  6.2, 7.5, 'low',
  55, 75,
  ARRAY['moong', 'mung', 'mug', 'vigna radiata', 'greengram']::TEXT[], '{"shortDescription":{"en":"Short-duration (60–75 days) Kharif and Summer pulse that improves soil fertility and offers quick cash return.","mr":"अल्प मुदतीचे (६०–७५ दिवस) खरीप व उन्हाळी कडधान्य पीक; जमिनीची सुपीकता वाढवते.","hi":"कम अवधि (60–75 दिन) की खरीफ व ग्रीष्म दलहनी फसल, जो मिट्टी की उर्वरा शक्ति बढ़ाती है।"},"season":{"seasons":["Kharif","Zaid"],"bestSowingMonths":{"en":"June–July (Kharif); Feb–March (Zaid/Summer)","mr":"जून–जुलै (खरीप); फेब्रु–मार्च (उन्हाळी)","hi":"जून–जुलाई (खरीफ); फरवरी–मार्च (गर्मी/जायद)"},"temperatureC":{"min":25,"max":35,"label":"25–35°C"},"climate":{"en":"Warm weather with moderate moisture; dry weather during pod picking prevents sprouting.","mr":"उबदार हवामान; शेंगा काढणीच्या वेळी कोरडे वातावरण उत्तम.","hi":"गर्म मौसम; कटाई के समय सूखा मौसम आवश्यक।"},"regionalVariations":{"en":"Maharashtra/Rajasthan grow Kharif Moong; North India & Gujarat also grow Summer Moong after wheat/mustard.","mr":"महाराष्ट्रात खरीप व कोकण/पश्चिम भागात उन्हाळी मूग घेतला जातो.","hi":"महाराष्ट्र व राजस्थान में खरीफ; उत्तर भारत में गेहूं के बाद ग्रीष्म मूंग लोकप्रिय।"}},"soil":{"suitableTypes":["Black Soil","Medium Black","Alluvial Soil","Red Soil","Sandy Loam"],"suitableTypesLabel":{"en":"Well-drained Loamy to Medium Black Soils","mr":"चांगला निचरा होणारी मध्यम काळी व पोयट्याची जमीन","hi":"अच्छी जल निकास वाली दोमट व मध्यम काली मिट्टी"},"phMin":6.2,"phMax":7.5,"soilPreparation":{"en":"1 light ploughing and 2 harrowings to prepare clean, level seedbed.","mr":"१ नांगरट व २ वखरण्या करून जमीन समतल करा.","hi":"1 हल्की जुताई व 2 हैरो से समतल खेत तैयार करें।"},"drainage":{"en":"Avoid heavy water-retentive clay and salinity.","mr":"पाणी साचणारी व क्षारयुक्त जमीन टाळा.","hi":"जलभराव व क्षारीय मिट्टी से बचें।"}},"seedInfo":{"quantityPerAcre":{"en":"6–8 kg/acre (Kharif); 8–10 kg/acre (Summer)","mr":"६–८ किलो/एकर (खरीप); ८–१० किलो (उन्हाळी)","hi":"6–8 किग्रा/एकड़ (खरीफ); 8–10 किग्रा (गर्मी)"},"treatment":{"en":"Treat with Trichoderma (4 g/kg) and Rhizobium + PSB culture before sowing.","mr":"पेरणीपूर्वी ट्रायकोडर्मा, रायझोबियम व पीएसबी बीजप्रक्रिया करा.","hi":"बुवाई से पहले ट्राइकोडर्मा, राइजोबियम व PSB से बीजोपचार करें।"},"spacing":{"en":"30 × 10 cm","mr":"३० × १० सें.मी.","hi":"30 × 10 सेमी"},"depth":{"en":"3–4 cm","mr":"३–४ सें.मी.","hi":"3–4 सेमी"},"germinationDays":{"min":3,"max":5,"label":"3–5 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":900,"maxInrPerAcre":1450,"packNote":{"en":"Indicative certified seed ~₹130–165/kg","mr":"अंदाजे प्रमाणित बियाणे ~₹१३०–१६५/किलो","hi":"अनुमानित प्रमाणित बीज ~₹130–165/किग्रा"},"retailPrices":[{"variety":"BM 2003-2 / Virat (Certified)","packSize":"4 kg bag","approxPriceInr":600,"unit":"₹/4 kg bag","note":"Indicative certified seed range"}]}},"waterAndFertilizer":{"waterLevel":"low","waterRequirementMm":"250–350 mm","waterLabel":{"en":"Low (250–350 mm; Summer crop needs 3–4 light irrigations)","mr":"कमी (२५०–३५० मि.मी.; उन्हाळ्यात ३–४ हलक्या पाळ्या)","hi":"कम (250–350 मिमी; गर्मी में 3–4 हल्की सिंचाई)"},"irrigationMethods":{"en":"Rainfed (Kharif) / Sprinkler / Drip","mr":"जिरायती (खरीप) / तुषार / ठिबक","hi":"वर्षा आधारित / फव्वारा / ड्रिप"},"fertilizerRecommendation":{"en":"ICAR basal guideline: ~8–10 kg N, 16–20 kg P2O5 per acre + 8 kg Sulphur/acre. Adjust per Soil Health Card.","mr":"ICAR शिफारस: पेरणीवेळी ~८–१० किलो नत्र, १६–२० किलो स्फुरद व ८ किलो गंधक प्रति एकर.","hi":"ICAR दिशानिर्देश: बुवाई पर ~8–10 किग्रा N, 16–20 किग्रा P2O5 व 8 किग्रा सल्फर/एकड़।"},"organicOptions":{"en":"2 tonnes FYM/acre + Rhizobium + PSB","mr":"२ टन शेणखत/एकर + रायझोबियम व पीएसबी","hi":"2 टन गोबर खाद/एकड़ + राइजोबियम व PSB"},"importantNutrients":{"en":"Phosphorus, Sulphur, Zinc","mr":"स्फुरद, गंधक व झिंक","hi":"फास्फोरस, सल्फर व जिंक"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Yellow Mosaic Virus (MYMV)","mr":"पिवळा मोझॅक विषाणू","hi":"पीला मोजेक विषाणु (MYMV)"},"symptoms":{"en":"Bright yellow patches alternating with green on leaves, stunted pods.","mr":"पानांवर पिवळे व हिरवे ठिपके पडून वाढ खुंटते.","hi":"पत्तियों पर चमकीले पीले धब्बे और फलियां छोटी रह जाती हैं।"},"prevention":{"en":"Grow resistant varieties (Virat, BM 2003-2) and control whitefly vectors early.","mr":"प्रतिकारक वाण निवडा व पांढऱ्या माशीवर नियंत्रण ठेवा.","hi":"रोधी किस्में बोएं व सफेद मक्खी को नियंत्रित करें।"},"management":{"en":"Uproot infected plants immediately and install yellow sticky traps (6–8/acre).","mr":"रोगग्रस्त झाडे उपटा व पिवळे चिकट सापळे लावा.","hi":"प्रभावित पौधे उखाड़ें व पीले चिपचिपे ट्रैप लगाएं।"}},{"name":{"en":"Powdery Mildew","mr":"भुरी रोग","hi":"चूर्णिल आसिता (पाउडरी मिल्ड्यू)"},"symptoms":{"en":"White talcum-like powdery coating on upper leaf surfaces during cool nights.","mr":"पानांवर पांढऱ्या भुकटीसारखा थर दिसतो.","hi":"पत्तियों की ऊपरी सतह पर सफेद पाउडर जैसी परत।"},"prevention":{"en":"Timely sowing and tolerant varieties.","mr":"वेळेवर पेरणी व सहनशील वाण.","hi":"समय पर बुवाई व सहनशील किस्में।"},"management":{"en":"Consult KVK for wettable sulphur / fungicide guidance at first sign.","mr":"लक्षणे दिसताच केव्हीके सल्ल्याने पाण्यात मिसळणाऱ्या गंधकाचा वापर करा.","hi":"शुरुआती लक्षण दिखने पर KVK सलाह लें।"}}],"pests":[{"name":{"en":"Whitefly & Thrips","mr":"पांढरी माशी व फुलकिडे","hi":"सफेद मक्खी व थ्रिप्स"},"symptoms":{"en":"Suck sap from young shoots, spread MYMV, and cause flower drop.","mr":"रस शोषून पिवळा मोझॅक पसरवतात व फुलगळ होते.","hi":"रस चूसकर पीला मोजेक फैलाते हैं व फूल झड़ते हैं।"},"prevention":{"en":"Yellow/blue sticky traps and border crops like maize.","mr":"पिवळे/निळे चिकट सापळे व कडेला मका सापळा पीक.","hi":"पीले/नीले चिपचिपे ट्रैप व मेड़ पर मक्का।"},"management":{"en":"Spray 5% neem extract early; consult KVK if threshold exceeded.","mr":"सुरुवातीला ५% निंबोळी अर्क फवारा.","hi":"शुरुआत में 5% नीम अर्क छिड़कें।"}},{"name":{"en":"Spotted Pod Borer (Maruca)","mr":"शेंगा पोखरणारी अळी","hi":"चित्तीदार फली छेदक"},"symptoms":{"en":"Caterpillars web flowers/pods and feed inside.","mr":"फुले व शेंगा गुंडाळून अळी खाते.","hi":"सुंडी फूल और फलियों को जोड़कर खाती है।"},"prevention":{"en":"Monitor at bud initiation stage.","mr":"कळ्या येताच निरीक्षण करा.","hi":"कलियां बनते समय निगरानी रखें।"},"management":{"en":"Consult KVK for recommended biological/safe control.","mr":"केव्हीके सल्ल्याने योग्य नियंत्रण करा.","hi":"KVK सलाह अनुसार सुरक्षित प्रबंधन करें।"}}]},"harvest":{"durationDays":{"min":55,"max":75,"label":"55–75 days"},"indicators":{"en":"80% of pods turn black/dark brown; pick synchronously or harvest at 85% maturity.","mr":"८०% शेंगा काळ्या-तपकिरी होतात तेव्हा तोडणी/कापणी करा.","hi":"80% फलियां काली-भूरी होने पर तुड़ाई/कटाई करें।"},"expectedYieldPerAcre":{"en":"3.5–6 quintals/acre","mr":"३.५–६ क्विंटल/एकर","hi":"3.5–6 क्विंटल/एकड़","minQuintal":3.5,"maxQuintal":6},"storageInstructions":{"en":"Sun-dry clean seed to 8–9% moisture and store in airtight containers.","mr":"८–९% ओलाव्यापर्यंत वाळवून हवाबंद साठवा.","hi":"8–9% नमी तक सुखाकर एयरटाइट डब्बों में रखें।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Rajasthan","Madhya Pradesh","Gujarat","Uttar Pradesh","Bihar","Andhra Pradesh","Odisha"],"preferredIrrigation":["rainfed","sprinkler","drip"],"minFarmSizeRecommendedAcres":0.5}}'::jsonb, 'ICAR-IIPR / MPKV Rahuri Package of Practices'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'BM 2003-2', 'Kharif/Summer', '65–70',
  'Maharashtra, Rajasthan, Madhya Pradesh, Gujarat',
  '6–8 kg/acre (Kharif); 8–10 kg/acre (Summer)',
  600, '4 kg bag',
  '₹/4 kg bag', 'Indicative certified seed range',
  '{"traits":"Bold shiny grain, powdery mildew tolerant"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'green-gram'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Phule Chetak (PM 707-5)', 'Kharif', '65–70',
  'Maharashtra, Rajasthan, Madhya Pradesh, Gujarat',
  '6–8 kg/acre (Kharif); 8–10 kg/acre (Summer)',
  600, '4 kg bag',
  '₹/4 kg bag', 'Indicative certified seed range',
  '{"traits":"MPKV Rahuri high-yielding variety"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'green-gram'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Virat (IPM 205-7)', 'Summer Extra Early', '52–58',
  'Maharashtra, Rajasthan, Madhya Pradesh, Gujarat',
  '6–8 kg/acre (Kharif); 8–10 kg/acre (Summer)',
  600, '4 kg bag',
  '₹/4 kg bag', 'Indicative certified seed range',
  '{"traits":"MYMV resistant, synchronous maturity"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'green-gram'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Kopargaon', 'Traditional Improved', '60–65',
  'Maharashtra, Rajasthan, Madhya Pradesh, Gujarat',
  '6–8 kg/acre (Kharif); 8–10 kg/acre (Summer)',
  600, '4 kg bag',
  '₹/4 kg bag', 'Indicative certified seed range',
  '{"traits":"Widely grown in Maharashtra"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'green-gram'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Avoid heavy water-retentive clay and salinity.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचणारी व क्षारयुक्त जमीन टाळा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव व क्षारीय मिट्टी से बचें।'
FROM public.crop_knowledge WHERE slug = 'green-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  '1 light ploughing and 2 harrowings to prepare clean, level seedbed. Incorporate well-decomposed farmyard manure or compost (2 tonnes FYM/acre + Rhizobium + PSB). Ideal soil pH: 6.2–7.5.', '१ नांगरट व २ वखरण्या करून जमीन समतल करा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (२ टन शेणखत/एकर + रायझोबियम व पीएसबी). आदर्श मातीचा सामू (pH): 6.2–7.5.', '1 हल्की जुताई व 2 हैरो से समतल खेत तैयार करें। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (2 टन गोबर खाद/एकड़ + राइजोबियम व PSB)। उपयुक्त मिट्टी का pH: 6.2–7.5।'
FROM public.crop_knowledge WHERE slug = 'green-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (6–8 kg/acre (Kharif); 8–10 kg/acre (Summer)). Recommended varieties: BM 2003-2, Phule Chetak (PM 707-5), Virat (IPM 205-7). Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (६–८ किलो/एकर (खरीप); ८–१० किलो (उन्हाळी)). शिफारस केलेले वाण: BM 2003-2, Phule Chetak (PM 707-5), Virat (IPM 205-7). पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (6–8 किग्रा/एकड़ (खरीफ); 8–10 किग्रा (गर्मी))। अनुशंसित किस्में: BM 2003-2, Phule Chetak (PM 707-5), Virat (IPM 205-7)। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'green-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Treat with Trichoderma (4 g/kg) and Rhizobium + PSB culture before sowing.', 'पेरणीपूर्वी ट्रायकोडर्मा, रायझोबियम व पीएसबी बीजप्रक्रिया करा.', 'बुवाई से पहले ट्राइकोडर्मा, राइजोबियम व PSB से बीजोपचार करें।'
FROM public.crop_knowledge WHERE slug = 'green-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (June–July (Kharif); Feb–March (Zaid/Summer))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during June–July (Kharif); Feb–March (Zaid/Summer) at spacing 30 × 10 cm and depth 3–4 cm. Expected emergence in 3–5 days.', 'जून–जुलै (खरीप); फेब्रु–मार्च (उन्हाळी) मध्ये ३० × १० सें.मी. अंतरावर आणि ३–४ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 3–5 days.', 'जून–जुलाई (खरीफ); फरवरी–मार्च (गर्मी/जायद) में 30 × 10 सेमी की दूरी और 3–4 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 3–5 days।'
FROM public.crop_knowledge WHERE slug = 'green-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Low (250–350 mm; Summer crop needs 3–4 light irrigations). Preferred methods: Rainfed (Kharif) / Sprinkler / Drip. Avoid both moisture stress during flowering and prolonged waterlogging.', 'कमी (२५०–३५० मि.मी.; उन्हाळ्यात ३–४ हलक्या पाळ्या). योग्य पद्धती: जिरायती (खरीप) / तुषार / ठिबक. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'कम (250–350 मिमी; गर्मी में 3–4 हल्की सिंचाई)। उपयुक्त विधियां: वर्षा आधारित / फव्वारा / ड्रिप। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'green-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–30)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR basal guideline: ~8–10 kg N, 16–20 kg P2O5 per acre + 8 kg Sulphur/acre. Adjust per Soil Health Card. Key nutrients: Phosphorus, Sulphur, Zinc.', 'ICAR शिफारस: पेरणीवेळी ~८–१० किलो नत्र, १६–२० किलो स्फुरद व ८ किलो गंधक प्रति एकर. महत्त्वाची पोषकद्रव्ये: स्फुरद, गंधक व झिंक.', 'ICAR दिशानिर्देश: बुवाई पर ~8–10 किग्रा N, 16–20 किग्रा P2O5 व 8 किग्रा सल्फर/एकड़। प्रमुख पोषक तत्व: फास्फोरस, सल्फर व जिंक।'
FROM public.crop_knowledge WHERE slug = 'green-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'green-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–60 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Yellow Mosaic Virus (MYMV), Powdery Mildew and Whitefly & Thrips, Spotted Pod Borer (Maruca). Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. पिवळा मोझॅक विषाणू, भुरी रोग आणि पांढरी माशी व फुलकिडे, शेंगा पोखरणारी अळी साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। पीला मोजेक विषाणु (MYMV), चूर्णिल आसिता (पाउडरी मिल्ड्यू) तथा सफेद मक्खी व थ्रिप्स, चित्तीदार फली छेदक की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'green-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 25–53',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'green-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 55–75',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  '80% of pods turn black/dark brown; pick synchronously or harvest at 85% maturity. Expected yield estimate: 3.5–6 quintals/acre.', '८०% शेंगा काळ्या-तपकिरी होतात तेव्हा तोडणी/कापणी करा. अपेक्षित उत्पादन अंदाज: ३.५–६ क्विंटल/एकर.', '80% फलियां काली-भूरी होने पर तुड़ाई/कटाई करें। अनुमानित उपज: 3.5–6 क्विंटल/एकड़।'
FROM public.crop_knowledge WHERE slug = 'green-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Sun-dry clean seed to 8–9% moisture and store in airtight containers.', '८–९% ओलाव्यापर्यंत वाळवून हवाबंद साठवा.', '8–9% नमी तक सुखाकर एयरटाइट डब्बों में रखें।'
FROM public.crop_knowledge WHERE slug = 'green-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'black-gram', 'Black Gram (Urad / Udid)', 'उडीद', 'उड़द (काला चना)',
  'Vigna mungo', 'pulses', 'Fabaceae',
  '/assets/crops/black-gram.svg', ARRAY['Kharif', 'Zaid']::TEXT[], ARRAY['Black Soil', 'Medium Black', 'Alluvial Soil', 'Clay Loam']::TEXT[],
  6, 7.5, 'low',
  65, 80,
  ARRAY['urad', 'udid', 'udad', 'vigna mungo', 'blackgram']::TEXT[], '{"shortDescription":{"en":"High-protein Kharif and Summer pulse crop well suited for intercropping and moisture conservation.","mr":"उच्च प्रथिनयुक्त खरीप व उन्हाळी कडधान्य; जमिनीची धूप थांबवण्यास व सुपीकता वाढवण्यास उपयुक्त.","hi":"प्रोटीन से भरपूर खरीफ व ग्रीष्म दलहनी फसल, जो मिट्टी संरक्षण व उर्वरा बढ़ाती है।"},"season":{"seasons":["Kharif","Zaid"],"bestSowingMonths":{"en":"June–July (Kharif); Feb–March (Summer)","mr":"जून–जुलै (खरीप); फेब्रु–मार्च (उन्हाळी)","hi":"जून–जुलाई (खरीफ); फरवरी–मार्च (गर्मी)"},"temperatureC":{"min":25,"max":35,"label":"25–35°C"},"climate":{"en":"Warm humid growing phase followed by bright dry weather at maturity.","mr":"वाढीसाठी उबदार-दमट तर काढणीसाठी कोरडे हवामान.","hi":"वृद्धि के लिए गर्म-आर्द्र और पकते समय शुष्क मौसम।"},"regionalVariations":{"en":"Grown widely in Maharashtra (Latur, Buldhana, Jalgaon), MP, UP, and coastal Andhra/TN.","mr":"लातूर, बुलढाणा, जळगाव व कोकण भागात प्रामुख्याने लागवड.","hi":"महाराष्ट्र, मप्र, यूपी व दक्षिणी राज्यों में मुख्यतः उगाया जाता है।"}},"soil":{"suitableTypes":["Black Soil","Medium Black","Alluvial Soil","Clay Loam"],"suitableTypesLabel":{"en":"Well-drained Medium Black & Loamy Soils","mr":"निचऱ्याची मध्यम काळी व पोयट्याची जमीन","hi":"अच्छी जल निकास वाली काली व दोमट मिट्टी"},"phMin":6,"phMax":7.5,"soilPreparation":{"en":"1 ploughing and 2 harrowings for weed-free, friable seedbed.","mr":"१ नांगरट व २ कुळवण्या करून तणमुक्त वाफसा तयार करा.","hi":"1 जुताई व 2 हैरो चलाकर खरपतवार-मुक्त खेत तैयार करें।"},"drainage":{"en":"Avoid waterlogged low-lying patches.","mr":"पाणी साचणाऱ्या सखल जमिनीत टाळा.","hi":"जलभराव वाली नीची जमीन से बचें।"}},"seedInfo":{"quantityPerAcre":{"en":"6–7 kg/acre (sole); 2–3 kg/acre (intercrop)","mr":"६–७ किलो/एकर (सलग); २–३ किलो (आंतरपीक)","hi":"6–7 किग्रा/एकड़ (एकल); 2–3 किग्रा (अंतर-फसल)"},"treatment":{"en":"Treat with Trichoderma (4 g/kg) and Rhizobium + PSB culture prior to sowing.","mr":"पेरणीपूर्वी ट्रायकोडर्मा, रायझोबियम व पीएसबी बीजप्रक्रिया करा.","hi":"बुवाई से पहले ट्राइकोडर्मा, राइजोबियम व PSB उपचार करें।"},"spacing":{"en":"30 × 10 cm","mr":"३० × १० सें.मी.","hi":"30 × 10 सेमी"},"depth":{"en":"3–4 cm","mr":"३–४ सें.मी.","hi":"3–4 सेमी"},"germinationDays":{"min":4,"max":6,"label":"4–6 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":850,"maxInrPerAcre":1250,"packNote":{"en":"Indicative certified seed ~₹130–160/kg","mr":"अंदाजे प्रमाणित बियाणे ~₹१३०–१६०/किलो","hi":"अनुमानित प्रमाणित बीज ~₹130–160/किग्रा"},"retailPrices":[{"variety":"TAU-1 / TPU-4 (Certified)","packSize":"4 kg bag","approxPriceInr":580,"unit":"₹/4 kg bag","note":"Indicative certified estimate"}]}},"waterAndFertilizer":{"waterLevel":"low","waterRequirementMm":"300–400 mm","waterLabel":{"en":"Low (300–400 mm; rainfed in Kharif, 3 light irrigations in Summer)","mr":"कमी (३००–४०० मि.मी.; खरीप पावसावर)","hi":"कम (300–400 मिमी; खरीफ में वर्षा आधारित)"},"irrigationMethods":{"en":"Rainfed / Sprinkler / Furrow","mr":"जिरायती / तुषार / सरी","hi":"वर्षा आधारित / स्प्रिंकलर"},"fertilizerRecommendation":{"en":"ICAR basal dose: ~8–10 kg N, 16–20 kg P2O5 per acre + 8 kg Sulphur/acre. Adjust per Soil Health Card.","mr":"ICAR शिफारस: पेरणीवेळी ~८–१० किलो नत्र, १६–२० किलो स्फुरद व ८ किलो गंधक प्रति एकर.","hi":"ICAR दिशानिर्देश: ~8–10 किग्रा N, 16–20 किग्रा P2O5 व 8 किग्रा सल्फर/एकड़ (बुवाई पर)।"},"organicOptions":{"en":"2 tonnes FYM/acre + Rhizobium + PSB","mr":"२ टन शेणखत/एकर + रायझोबियम + पीएसबी","hi":"2 टन गोबर खाद/एकड़ + राइजोबियम + PSB"},"importantNutrients":{"en":"Phosphorus, Sulphur, Calcium","mr":"स्फुरद, गंधक व कॅल्शियम","hi":"फास्फोरस, सल्फर व कैल्शियम"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Yellow Mosaic Virus","mr":"पिवळा मोझॅक","hi":"पीला मोजेक"},"symptoms":{"en":"Mottled yellow leaves and reduced pod setting.","mr":"पानांवर पिवळे ठिपके पडून शेंगा कमी लागतात.","hi":"पत्तियों पर पीले धब्बे व कम फलियां।"},"prevention":{"en":"Resistant varieties and early whitefly control.","mr":"प्रतिकारक वाण व पांढरी माशी नियंत्रण.","hi":"रोधी किस्म व सफेद मक्खी नियंत्रण।"},"management":{"en":"Rogue affected plants and install yellow sticky traps.","mr":"रोगग्रस्त रोपे उपटून पिवळे सापळे लावा.","hi":"रोगी पौधे निकालें व पीले ट्रैप लगाएं।"}},{"name":{"en":"Cercospora Leaf Spot & Powdery Mildew","mr":"पानांवरील ठिपके व भुरी","hi":"पत्ती धब्बा व चूर्णिल आसिता"},"symptoms":{"en":"Brown necrotic leaf spots or white powdery growth.","mr":"तपकिरी ठिपके किंवा पांढरी पावडर.","hi":"भूरे धब्बे या सफेद चूर्ण जैसी परत।"},"prevention":{"en":"Crop rotation and clean cultivation.","mr":"पीक फेरपालट व स्वच्छ शेती.","hi":"फसल चक्र व साफ खेत।"},"management":{"en":"Consult KVK at initial appearance.","mr":"प्राथमिक लक्षणे दिसताच केव्हीके सल्ला घ्या.","hi":"प्रारंभिक लक्षण पर KVK परामर्श लें।"}}],"pests":[{"name":{"en":"Hairy Caterpillar & Tobacco Caterpillar","mr":"केसाळ अळी व पाने खाणारी अळी","hi":"रोमिल इल्ली व तंबाकू इल्ली"},"symptoms":{"en":"Gregarious young larvae skeletonize leaves rapidly.","mr":"सुरुवातीला समूहाने पाने खाऊन जाळीदार करतात.","hi":"छोटी सुंडियां समूह में पत्तियों को जालीदार बना देती हैं।"},"prevention":{"en":"Deep ploughing and light/pheromone traps.","mr":"खोल नांगरट व कामगंध सापळे.","hi":"गहरी जुताई व फेरोमोन ट्रैप।"},"management":{"en":"Hand-collect egg masses/early clusters; use neem or KVK-recommended biocontrol.","mr":"अंडीपुंज हाताने गोळा करून नष्ट करा; निंबोळी अर्क वापरा.","hi":"अंडों के गुच्छे हाथ से नष्ट करें व नीम अर्क छिड़कें।"}},{"name":{"en":"Aphids & Whitefly","mr":"मावा व पांढरी माशी","hi":"माहू व सफेद मक्खी"},"symptoms":{"en":"Curling of tender shoots and viral spread.","mr":"कोवळे शेंडे वाकतात व विषाणू पसरतो.","hi":"कोमल टहनियां मुड़ती हैं व वायरस फैलता है।"},"prevention":{"en":"Sticky traps (6/acre) from week 2.","mr":"दुसऱ्या आठवड्यापासून चिकट सापळे लावा.","hi":"दूसरे सप्ताह से चिपचिपे ट्रैप लगाएं।"},"management":{"en":"5% neem extract or KVK guidance.","mr":"५% निंबोळी अर्क किंवा केव्हीके सल्ला.","hi":"5% नीम अर्क या KVK सलाह।"}}]},"harvest":{"durationDays":{"min":65,"max":80,"label":"65–80 days"},"indicators":{"en":"75–85% of pods turn black and dry.","mr":"७५–८५% शेंगा काळ्या पडतात व वाळतात.","hi":"75–85% फलियां काली होकर सूख जाती हैं।"},"expectedYieldPerAcre":{"en":"3.5–5.5 quintals/acre","mr":"३.५–५.५ क्विंटल/एकर","hi":"3.5–5.5 क्विंटल/एकड़","minQuintal":3.5,"maxQuintal":5.5},"storageInstructions":{"en":"Dry to <9% moisture and store in airtight bins/bags.","mr":"९% पेक्षा कमी ओलाव्यापर्यंत वाळवून हवाबंद साठवा.","hi":"9% से कम नमी तक सुखाकर एयरटाइट भंडार में रखें।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Madhya Pradesh","Uttar Pradesh","Rajasthan","Andhra Pradesh","Tamil Nadu","Odisha"],"preferredIrrigation":["rainfed","sprinkler","drip"],"minFarmSizeRecommendedAcres":0.5}}'::jsonb, 'ICAR-IIPR / PDKV Akola / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'TAU-1', 'Kharif Improved', '70–75',
  'Maharashtra, Madhya Pradesh, Uttar Pradesh, Rajasthan',
  '6–7 kg/acre (sole); 2–3 kg/acre (intercrop)',
  580, '4 kg bag',
  '₹/4 kg bag', 'Indicative certified estimate',
  '{"traits":"Bold black seed, widely popular in Maharashtra"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'black-gram'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'TPU-4', 'Kharif/Summer', '70–75',
  'Maharashtra, Madhya Pradesh, Uttar Pradesh, Rajasthan',
  '6–7 kg/acre (sole); 2–3 kg/acre (intercrop)',
  580, '4 kg bag',
  '₹/4 kg bag', 'Indicative certified estimate',
  '{"traits":"Medium bold, powdery mildew tolerant"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'black-gram'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'PDKV Black Gold (AKUH 14-01)', 'Kharif', '70–75',
  'Maharashtra, Madhya Pradesh, Uttar Pradesh, Rajasthan',
  '6–7 kg/acre (sole); 2–3 kg/acre (intercrop)',
  580, '4 kg bag',
  '₹/4 kg bag', 'Indicative certified estimate',
  '{"traits":"High yield, MYMV tolerant"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'black-gram'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Avoid waterlogged low-lying patches.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचणाऱ्या सखल जमिनीत टाळा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव वाली नीची जमीन से बचें।'
FROM public.crop_knowledge WHERE slug = 'black-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  '1 ploughing and 2 harrowings for weed-free, friable seedbed. Incorporate well-decomposed farmyard manure or compost (2 tonnes FYM/acre + Rhizobium + PSB). Ideal soil pH: 6–7.5.', '१ नांगरट व २ कुळवण्या करून तणमुक्त वाफसा तयार करा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (२ टन शेणखत/एकर + रायझोबियम + पीएसबी). आदर्श मातीचा सामू (pH): 6–7.5.', '1 जुताई व 2 हैरो चलाकर खरपतवार-मुक्त खेत तैयार करें। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (2 टन गोबर खाद/एकड़ + राइजोबियम + PSB)। उपयुक्त मिट्टी का pH: 6–7.5।'
FROM public.crop_knowledge WHERE slug = 'black-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (6–7 kg/acre (sole); 2–3 kg/acre (intercrop)). Recommended varieties: TAU-1, TPU-4, PDKV Black Gold (AKUH 14-01). Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (६–७ किलो/एकर (सलग); २–३ किलो (आंतरपीक)). शिफारस केलेले वाण: TAU-1, TPU-4, PDKV Black Gold (AKUH 14-01). पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (6–7 किग्रा/एकड़ (एकल); 2–3 किग्रा (अंतर-फसल))। अनुशंसित किस्में: TAU-1, TPU-4, PDKV Black Gold (AKUH 14-01)। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'black-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Treat with Trichoderma (4 g/kg) and Rhizobium + PSB culture prior to sowing.', 'पेरणीपूर्वी ट्रायकोडर्मा, रायझोबियम व पीएसबी बीजप्रक्रिया करा.', 'बुवाई से पहले ट्राइकोडर्मा, राइजोबियम व PSB उपचार करें।'
FROM public.crop_knowledge WHERE slug = 'black-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (June–July (Kharif); Feb–March (Summer))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during June–July (Kharif); Feb–March (Summer) at spacing 30 × 10 cm and depth 3–4 cm. Expected emergence in 4–6 days.', 'जून–जुलै (खरीप); फेब्रु–मार्च (उन्हाळी) मध्ये ३० × १० सें.मी. अंतरावर आणि ३–४ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 4–6 days.', 'जून–जुलाई (खरीफ); फरवरी–मार्च (गर्मी) में 30 × 10 सेमी की दूरी और 3–4 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 4–6 days।'
FROM public.crop_knowledge WHERE slug = 'black-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Low (300–400 mm; rainfed in Kharif, 3 light irrigations in Summer). Preferred methods: Rainfed / Sprinkler / Furrow. Avoid both moisture stress during flowering and prolonged waterlogging.', 'कमी (३००–४०० मि.मी.; खरीप पावसावर). योग्य पद्धती: जिरायती / तुषार / सरी. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'कम (300–400 मिमी; खरीफ में वर्षा आधारित)। उपयुक्त विधियां: वर्षा आधारित / स्प्रिंकलर। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'black-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–36)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR basal dose: ~8–10 kg N, 16–20 kg P2O5 per acre + 8 kg Sulphur/acre. Adjust per Soil Health Card. Key nutrients: Phosphorus, Sulphur, Calcium.', 'ICAR शिफारस: पेरणीवेळी ~८–१० किलो नत्र, १६–२० किलो स्फुरद व ८ किलो गंधक प्रति एकर. महत्त्वाची पोषकद्रव्ये: स्फुरद, गंधक व कॅल्शियम.', 'ICAR दिशानिर्देश: ~8–10 किग्रा N, 16–20 किग्रा P2O5 व 8 किग्रा सल्फर/एकड़ (बुवाई पर)। प्रमुख पोषक तत्व: फास्फोरस, सल्फर व कैल्शियम।'
FROM public.crop_knowledge WHERE slug = 'black-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'black-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–64 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Yellow Mosaic Virus, Cercospora Leaf Spot & Powdery Mildew and Hairy Caterpillar & Tobacco Caterpillar, Aphids & Whitefly. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. पिवळा मोझॅक, पानांवरील ठिपके व भुरी आणि केसाळ अळी व पाने खाणारी अळी, मावा व पांढरी माशी साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। पीला मोजेक, पत्ती धब्बा व चूर्णिल आसिता तथा रोमिल इल्ली व तंबाकू इल्ली, माहू व सफेद मक्खी की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'black-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 27–56',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'black-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 65–80',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  '75–85% of pods turn black and dry. Expected yield estimate: 3.5–5.5 quintals/acre.', '७५–८५% शेंगा काळ्या पडतात व वाळतात. अपेक्षित उत्पादन अंदाज: ३.५–५.५ क्विंटल/एकर.', '75–85% फलियां काली होकर सूख जाती हैं। अनुमानित उपज: 3.5–5.5 क्विंटल/एकड़।'
FROM public.crop_knowledge WHERE slug = 'black-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Dry to <9% moisture and store in airtight bins/bags.', '९% पेक्षा कमी ओलाव्यापर्यंत वाळवून हवाबंद साठवा.', '9% से कम नमी तक सुखाकर एयरटाइट भंडार में रखें।'
FROM public.crop_knowledge WHERE slug = 'black-gram'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'soybean', 'Soybean', 'सोयाबीन', 'सोयाबीन',
  'Glycine max', 'oilseeds', 'Fabaceae',
  '/assets/crops/soybean.svg', ARRAY['Kharif']::TEXT[], ARRAY['Black Soil', 'Medium Black', 'Alluvial Soil', 'Clay Loam']::TEXT[],
  6, 7, 'moderate',
  85, 110,
  ARRAY['soya', 'glycine max', 'js 335', 'phule sangam']::TEXT[], '{"shortDescription":{"en":"Leading Kharif oilseed and protein crop across Central and Western India; thrives on well-drained black soils.","mr":"मध्य व पश्चिम भारतातील प्रमुख खरीप तेलबिया आणि प्रथिनयुक्त पीक.","hi":"मध्य एवं पश्चिम भारत की प्रमुख खरीफ तिलहन और प्रोटीन फसल।"},"season":{"seasons":["Kharif"],"bestSowingMonths":{"en":"Mid-June to 1st week of July (after 75–100 mm rain)","mr":"१५ जून ते ७ जुलै (७५–१०० मि.मी. पावसानंतर)","hi":"मध्य जून से जुलाई प्रथम सप्ताह (75–100 मिमी वर्षा के बाद)"},"temperatureC":{"min":22,"max":32,"label":"22–32°C"},"climate":{"en":"Warm, moist monsoon climate with good sunshine during pod filling.","mr":"उबदार व पावसाळी हवामान; शेंगा भरताना स्वच्छ सूर्यप्रकाश उत्तम.","hi":"गर्म-आर्द्र मानसून मौसम; फली भरते समय धूप उपयुक्त।"},"regionalVariations":{"en":"Madhya Pradesh & Maharashtra (Marathwada/Vidarbha/Western MH) produce >80% of India’s soybean.","mr":"मराठवाडा, विदर्भ व पश्चिम महाराष्ट्रात (सांगली/कोल्हापूर/सातारा) मुख्य पीक.","hi":"मध्य प्रदेश और महाराष्ट्र भारत के प्रमुख सोयाबीन उत्पादक क्षेत्र हैं।"}},"soil":{"suitableTypes":["Black Soil","Medium Black","Alluvial Soil","Clay Loam"],"suitableTypesLabel":{"en":"Well-drained Medium to Deep Black Loamy Soils","mr":"उत्तम निचऱ्याची मध्यम ते भारी काळी कसदार जमीन","hi":"अच्छी जल निकास वाली मध्यम से गहरी काली दोमट मिट्टी"},"phMin":6,"phMax":7,"soilPreparation":{"en":"Broad Bed Furrow (BBF) system recommended by ICAR-IISR to avoid both drought stress and waterlogging.","mr":"ICAR शिफारशीनुसार बीबीएफ (रुंद वरंबा सरी) पद्धतीने पेरणी केल्यास पाणी साचणे व कोरड्या ताणापासून बचाव होतो.","hi":"ICAR-IISR द्वारा अनुशंसित चौड़ी मेड़ नाली (BBF) प्रणाली जलभराव व सूखे दोनों से बचाती है।"},"drainage":{"en":"Critical; standing water causes root rot and chlorosis.","mr":"पाण्याचा निचरा अत्यावश्यक; पाणी साचल्यास पिवळेपणा व मूळकूज होते.","hi":"जल निकास अत्यंत आवश्यक; जलभराव से जड़ सड़न होती है।"}},"seedInfo":{"quantityPerAcre":{"en":"24–30 kg/acre (depending on seed test weight; check germination >70%)","mr":"२४–३० किलो/एकर (बियाण्यांची उगवण क्षमता >७०% तपासा)","hi":"24–30 किग्रा/एकड़ (अंकुरण >70% जांचें)"},"treatment":{"en":"Handle seeds gently! Treat with Trichoderma/bio-fungicide, then Rhizobium japonicum + PSB slurry in shade just before sowing.","mr":"सोयाबीन बियाणे नाजूक असल्याने हलक्या हाताने ट्रायकोडर्मा आणि नंतर रायझोबियम + पीएसबी प्रक्रिया करा.","hi":"बीज कोमल होते हैं—हल्के हाथ से ट्राइकोडर्मा व राइजोबियम + PSB उपचार करें।"},"spacing":{"en":"45 × 5–7 cm (or 30 × 10 cm for early JS 95-60)","mr":"४५ × ५–७ सें.मी. (लवकर येणाऱ्या वाणासाठी ३० × १० सें.मी.)","hi":"45 × 5–7 सेमी"},"depth":{"en":"3–4 cm (never >5 cm or emergence fails)","mr":"३–४ सें.मी. (५ सें.मी. पेक्षा खोल पेरू नका)","hi":"3–4 सेमी (5 सेमी से अधिक गहरा न बोएं)"},"germinationDays":{"min":4,"max":6,"label":"4–6 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":2400,"maxInrPerAcre":3600,"packNote":{"en":"Indicative certified seed ~₹95–120/kg (30 kg bag ~₹2,850–3,600)","mr":"अंदाजे प्रमाणित बियाणे ~₹९५–१२०/किलो (३० किलो बॅग)","hi":"अनुमानित प्रमाणित बीज ~₹95–120/किग्रा (30 किग्रा बैग)"},"retailPrices":[{"variety":"JS 335 / Phule Sangam (Certified)","packSize":"30 kg bag","approxPriceInr":3100,"unit":"₹/30 kg bag","note":"Indicative state seed corporation range"}]}},"waterAndFertilizer":{"waterLevel":"moderate","waterRequirementMm":"450–650 mm","waterLabel":{"en":"Moderate (450–650 mm; protective irrigation at flowering/pod fill if dry spell >15 days)","mr":"मध्यम (४५०–६५० मि.मी.; फुलोरा/शेंगा भरताना खंड पडल्यास पाणी द्या)","hi":"मध्यम (450–650 मिमी; फूल व फली भरते समय सूखे में सिंचाई)"},"irrigationMethods":{"en":"Rainfed (BBF) / Sprinkler / Drip","mr":"जिरायती (बीबीएफ) / तुषार सिंचन","hi":"वर्षा आधारित (BBF) / स्प्रिंकलर"},"fertilizerRecommendation":{"en":"ICAR-IISR basal guideline: ~10–12 kg N, 24 kg P2O5, 16 kg K2O, 8–10 kg Sulphur per acre at sowing. Adjust per Soil Health Card.","mr":"ICAR शिफारस: पेरणीवेळी ~१०–१२ किलो नत्र, २४ किलो स्फुरद, १६ किलो पालाश व ८–१० किलो गंधक प्रति एकर.","hi":"ICAR-IISR दिशानिर्देश: बुवाई पर ~10–12 किग्रा N, 24 किग्रा P2O5, 16 किग्रा K2O व 8–10 किग्रा सल्फर/एकड़।"},"organicOptions":{"en":"2–3 tonnes FYM/acre + Rhizobium japonicum + PSB + Sulphur","mr":"२–३ टन शेणखत/एकर + रायझोबियम + पीएसबी","hi":"2–3 टन गोबर खाद/एकड़ + राइजोबियम + PSB"},"importantNutrients":{"en":"Phosphorus, Sulphur, Potassium, Boron, Zinc","mr":"स्फुरद, गंधक, पालाश, बोरॉन","hi":"फास्फोरस, सल्फर, पोटाश, बोरॉन"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Soybean Rust (Phakopsora)","mr":"सोयाबीन तांबेरा","hi":"सोयाबीन रतुआ"},"symptoms":{"en":"Tiny tan-brown pustules on leaf undersides causing premature defoliation.","mr":"पानांच्या खालच्या बाजूला तपकिरी पुरळ पडून पानगळ होते.","hi":"पत्तियों के नीचे छोटे भूरे दाने और समय से पहले पत्ते झड़ना।"},"prevention":{"en":"Grow rust-tolerant varieties (KDS 726/Phule Sangam) and timely sowing.","mr":"तांबेरा सहनशील वाण (फुले संगम) वापरा.","hi":"रतुआ सहनशील किस्में बोएं।"},"management":{"en":"Consult KVK immediately when lower-leaf pustules appear during flowering.","mr":"फुलोऱ्यात लक्षणे दिसल्यास केव्हीके सल्ल्याने उपाय करा.","hi":"फूल आने पर लक्षण दिखते ही KVK सलाह लें।"}},{"name":{"en":"Yellow Mosaic & Collar Rot","mr":"पिवळा मोझॅक व कॉलर रॉट","hi":"पीला मोजेक व कॉलर सड़न"},"symptoms":{"en":"Yellow mottling on leaves or rotting at soil line in wet weather.","mr":"पानांवर पिवळे डाग किंवा जमिनीलगत खोड कुजणे.","hi":"पत्तियों पर पीले धब्बे या जमीन के पास तना सड़ना।"},"prevention":{"en":"BBF planting, Trichoderma seed treatment, and whitefly traps.","mr":"बीबीएफ पेरणी, ट्रायकोडर्मा प्रक्रिया व पिवळे सापळे.","hi":"BBF बुवाई, ट्राइकोडर्मा उपचार व पीले ट्रैप।"},"management":{"en":"Uproot mosaic plants early and avoid over-irrigation.","mr":"सुरुवातीलाच रोगट रोपे काढून टाका.","hi":"संक्रमित पौधे शुरुआती अवस्था में निकालें।"}}],"pests":[{"name":{"en":"Girdle Beetle (Chakri Bhunga)","mr":"चक्री भुंगा","hi":"गर्डल बीटल (चक्र भृंग)"},"symptoms":{"en":"Two parallel ring cuts on stem/petiole causing upper leaf/plant to droop.","mr":"खोडावर किंवा देठावर दोन समांतर काप पडून वरचा भाग वाळतो.","hi":"तने पर दो समानांतर कट बनने से ऊपरी भाग मुरझाकर झुक जाता है।"},"prevention":{"en":"Deep summer ploughing and timely weeding.","mr":"उन्हाळी खोल नांगरट व वेळेवर तण नियंत्रण.","hi":"गहरी जुताई व समय पर निराई।"},"management":{"en":"Collect and destroy girdled shoots immediately; consult KVK if >5% plants affected.","mr":"कापलेले शेंडे त्वरित तोडून नष्ट करा; जास्त प्रादुर्भावात केव्हीके सल्ला घ्या.","hi":"कटे हुए सिरे तुरंत तोड़कर नष्ट करें व KVK सलाह लें।"}},{"name":{"en":"Spodoptera & Semilooper Caterpillars","mr":"पाने खाणारी अळी व उंट अळी","hi":"स्पोडोप्टेरा व सेमीलूपर इल्ली"},"symptoms":{"en":"Defoliation of leaves and nibbling of young pods.","mr":"पाने वेगाने खाऊन चाळणीसारखी होतात.","hi":"सुंडियां पत्तियों और नई फलियों को खा जाती हैं।"},"prevention":{"en":"Install 4–5 pheromone traps and 15 bird perches per acre.","mr":"कामगंध सापळे (४–५/एकर) व पक्षी थांबे लावा.","hi":"फेरोमोन ट्रैप व पक्षी मचान लगाएं।"},"management":{"en":"Use neem extract (5%) or Bacillus thuringiensis (Bt) early; consult KVK above ETL.","mr":"लहान अळीवर निंबोळी अर्क / बीटी (Bt) वापरा; केव्हीके सल्ल्याने उपाय करा.","hi":"छोटी इल्ली पर नीम अर्क या Bt का उपयोग करें।"}}]},"harvest":{"durationDays":{"min":85,"max":110,"label":"85–110 days"},"indicators":{"en":"90–95% of pods turn yellow-brown and leaves drop naturally; seeds rattle inside pods.","mr":"९०–९५% शेंगा पिवळट-तपकिरी होऊन पाने गळतात.","hi":"90–95% फलियां पीली-भूरी हो जाती हैं और पत्तियां झड़ जाती हैं।"},"expectedYieldPerAcre":{"en":"7–12 quintals/acre","mr":"७–१२ क्विंटल/एकर","hi":"7–12 क्विंटल/एकड़","minQuintal":7,"maxQuintal":12},"storageInstructions":{"en":"Thresh gently at 12–13% moisture (avoid seed coat cracking), then dry to 10% for storage.","mr":"१२–१३% ओलाव्यावर हळुवार मळणी करून १०% ओलाव्यापर्यंत वाळवून साठवा.","hi":"12–13% नमी पर हल्की मड़ाई कर 10% नमी तक सुखाकर भंडारित करें।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Madhya Pradesh","Rajasthan","Karnataka","Telangana","Gujarat"],"preferredIrrigation":["rainfed","sprinkler","drip"],"minFarmSizeRecommendedAcres":0.5}}'::jsonb, 'ICAR-IISR Indore / MPKV Rahuri Soybean Package'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'JS 335', 'Popular Standard', '95–100',
  'Maharashtra, Madhya Pradesh, Rajasthan, Karnataka',
  '24–30 kg/acre (depending on seed test weight; check germination >70%)',
  3100, '30 kg bag',
  '₹/30 kg bag', 'Indicative state seed corporation range',
  '{"traits":"Wide adaptability, purple flowers"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'soybean'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'KDS 726 (Phule Sangam)', 'High Yield Rust-Tolerant', '100–105',
  'Maharashtra, Madhya Pradesh, Rajasthan, Karnataka',
  '24–30 kg/acre (depending on seed test weight; check germination >70%)',
  3100, '30 kg bag',
  '₹/30 kg bag', 'Indicative state seed corporation range',
  '{"traits":"MPKV Rahuri variety for Western/Central MH"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'soybean'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'JS 95-60', 'Extra Early', '82–88',
  'Maharashtra, Madhya Pradesh, Rajasthan, Karnataka',
  '24–30 kg/acre (depending on seed test weight; check germination >70%)',
  3100, '30 kg bag',
  '₹/30 kg bag', 'Indicative state seed corporation range',
  '{"traits":"Escapes late-season drought"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'soybean'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'MAUS 158 / JS 20-34', 'Short-Medium', '90–98',
  'Maharashtra, Madhya Pradesh, Rajasthan, Karnataka',
  '24–30 kg/acre (depending on seed test weight; check germination >70%)',
  3100, '30 kg bag',
  '₹/30 kg bag', 'Indicative state seed corporation range',
  '{"traits":"Good mechanical harvest suitability"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'soybean'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Critical; standing water causes root rot and chlorosis.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाण्याचा निचरा अत्यावश्यक; पाणी साचल्यास पिवळेपणा व मूळकूज होते.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जल निकास अत्यंत आवश्यक; जलभराव से जड़ सड़न होती है।'
FROM public.crop_knowledge WHERE slug = 'soybean'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Broad Bed Furrow (BBF) system recommended by ICAR-IISR to avoid both drought stress and waterlogging. Incorporate well-decomposed farmyard manure or compost (2–3 tonnes FYM/acre + Rhizobium japonicum + PSB + Sulphur). Ideal soil pH: 6–7.', 'ICAR शिफारशीनुसार बीबीएफ (रुंद वरंबा सरी) पद्धतीने पेरणी केल्यास पाणी साचणे व कोरड्या ताणापासून बचाव होतो. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (२–३ टन शेणखत/एकर + रायझोबियम + पीएसबी). आदर्श मातीचा सामू (pH): 6–7.', 'ICAR-IISR द्वारा अनुशंसित चौड़ी मेड़ नाली (BBF) प्रणाली जलभराव व सूखे दोनों से बचाती है। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (2–3 टन गोबर खाद/एकड़ + राइजोबियम + PSB)। उपयुक्त मिट्टी का pH: 6–7।'
FROM public.crop_knowledge WHERE slug = 'soybean'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (24–30 kg/acre (depending on seed test weight; check germination >70%)). Recommended varieties: JS 335, KDS 726 (Phule Sangam), JS 95-60. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (२४–३० किलो/एकर (बियाण्यांची उगवण क्षमता >७०% तपासा)). शिफारस केलेले वाण: JS 335, KDS 726 (Phule Sangam), JS 95-60. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (24–30 किग्रा/एकड़ (अंकुरण >70% जांचें))। अनुशंसित किस्में: JS 335, KDS 726 (Phule Sangam), JS 95-60। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'soybean'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Handle seeds gently! Treat with Trichoderma/bio-fungicide, then Rhizobium japonicum + PSB slurry in shade just before sowing.', 'सोयाबीन बियाणे नाजूक असल्याने हलक्या हाताने ट्रायकोडर्मा आणि नंतर रायझोबियम + पीएसबी प्रक्रिया करा.', 'बीज कोमल होते हैं—हल्के हाथ से ट्राइकोडर्मा व राइजोबियम + PSB उपचार करें।'
FROM public.crop_knowledge WHERE slug = 'soybean'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (Mid-June to 1st week of July (after 75–100 mm rain))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during Mid-June to 1st week of July (after 75–100 mm rain) at spacing 45 × 5–7 cm (or 30 × 10 cm for early JS 95-60) and depth 3–4 cm (never >5 cm or emergence fails). Expected emergence in 4–6 days.', '१५ जून ते ७ जुलै (७५–१०० मि.मी. पावसानंतर) मध्ये ४५ × ५–७ सें.मी. (लवकर येणाऱ्या वाणासाठी ३० × १० सें.मी.) अंतरावर आणि ३–४ सें.मी. (५ सें.मी. पेक्षा खोल पेरू नका) खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 4–6 days.', 'मध्य जून से जुलाई प्रथम सप्ताह (75–100 मिमी वर्षा के बाद) में 45 × 5–7 सेमी की दूरी और 3–4 सेमी (5 सेमी से अधिक गहरा न बोएं) गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 4–6 days।'
FROM public.crop_knowledge WHERE slug = 'soybean'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Moderate (450–650 mm; protective irrigation at flowering/pod fill if dry spell >15 days). Preferred methods: Rainfed (BBF) / Sprinkler / Drip. Avoid both moisture stress during flowering and prolonged waterlogging.', 'मध्यम (४५०–६५० मि.मी.; फुलोरा/शेंगा भरताना खंड पडल्यास पाणी द्या). योग्य पद्धती: जिरायती (बीबीएफ) / तुषार सिंचन. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'मध्यम (450–650 मिमी; फूल व फली भरते समय सूखे में सिंचाई)। उपयुक्त विधियां: वर्षा आधारित (BBF) / स्प्रिंकलर। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'soybean'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–47)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR-IISR basal guideline: ~10–12 kg N, 24 kg P2O5, 16 kg K2O, 8–10 kg Sulphur per acre at sowing. Adjust per Soil Health Card. Key nutrients: Phosphorus, Sulphur, Potassium, Boron, Zinc.', 'ICAR शिफारस: पेरणीवेळी ~१०–१२ किलो नत्र, २४ किलो स्फुरद, १६ किलो पालाश व ८–१० किलो गंधक प्रति एकर. महत्त्वाची पोषकद्रव्ये: स्फुरद, गंधक, पालाश, बोरॉन.', 'ICAR-IISR दिशानिर्देश: बुवाई पर ~10–12 किग्रा N, 24 किग्रा P2O5, 16 किग्रा K2O व 8–10 किग्रा सल्फर/एकड़। प्रमुख पोषक तत्व: फास्फोरस, सल्फर, पोटाश, बोरॉन।'
FROM public.crop_knowledge WHERE slug = 'soybean'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'soybean'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–88 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Soybean Rust (Phakopsora), Yellow Mosaic & Collar Rot and Girdle Beetle (Chakri Bhunga), Spodoptera & Semilooper Caterpillars. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. सोयाबीन तांबेरा, पिवळा मोझॅक व कॉलर रॉट आणि चक्री भुंगा, पाने खाणारी अळी व उंट अळी साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। सोयाबीन रतुआ, पीला मोजेक व कॉलर सड़न तथा गर्डल बीटल (चक्र भृंग), स्पोडोप्टेरा व सेमीलूपर इल्ली की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'soybean'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 36–77',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'soybean'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 85–110',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  '90–95% of pods turn yellow-brown and leaves drop naturally; seeds rattle inside pods. Expected yield estimate: 7–12 quintals/acre.', '९०–९५% शेंगा पिवळट-तपकिरी होऊन पाने गळतात. अपेक्षित उत्पादन अंदाज: ७–१२ क्विंटल/एकर.', '90–95% फलियां पीली-भूरी हो जाती हैं और पत्तियां झड़ जाती हैं। अनुमानित उपज: 7–12 क्विंटल/एकड़।'
FROM public.crop_knowledge WHERE slug = 'soybean'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Thresh gently at 12–13% moisture (avoid seed coat cracking), then dry to 10% for storage.', '१२–१३% ओलाव्यावर हळुवार मळणी करून १०% ओलाव्यापर्यंत वाळवून साठवा.', '12–13% नमी पर हल्की मड़ाई कर 10% नमी तक सुखाकर भंडारित करें।'
FROM public.crop_knowledge WHERE slug = 'soybean'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'groundnut', 'Groundnut (Peanut)', 'भुईमूग', 'मूंगफली',
  'Arachis hypogaea', 'oilseeds', 'Fabaceae',
  '/assets/crops/groundnut.svg', ARRAY['Kharif', 'Zaid']::TEXT[], ARRAY['Sandy Loam', 'Red Soil', 'Alluvial Soil', 'Medium Black']::TEXT[],
  6, 7.5, 'moderate',
  95, 120,
  ARRAY['peanut', 'bhuimug', 'mungfali', 'arachis', 'singdana']::TEXT[], '{"shortDescription":{"en":"High-value oilseed legume grown in Kharif and Summer in friable, calcium-rich light to medium soils.","mr":"तेल व खाण्यासाठी खरीप आणि उन्हाळी हंगामात भुसभुशीत जमिनीत घेण्यात येणारे प्रमुख तेलबिया पीक.","hi":"खरीफ और गर्मी में भुरभुरी मिट्टी में उगाई जाने वाली प्रमुख तिलहन फसल।"},"season":{"seasons":["Kharif","Zaid"],"bestSowingMonths":{"en":"June–July (Kharif); Jan–Feb (Summer irrigated)","mr":"जून–जुलै (खरीप); जाने–फेब्रु (उन्हाळी)","hi":"जून–जुलाई (खरीफ); जनवरी–फरवरी (गर्मी)"},"temperatureC":{"min":22,"max":33,"label":"22–33°C"},"climate":{"en":"Warm, sunny climate; bright sunshine during pegging and pod development boosts oil %.","mr":"उबदार व सूर्यप्रकाशित हवामान; आऱ्या जमिनीत जाताना ओलावा हवा.","hi":"गर्म एवं धूप वाला मौसम; सुइयां मिट्टी में जाते समय नमी जरूरी।"},"regionalVariations":{"en":"Gujarat, Rajasthan, AP, Tamil Nadu, and Maharashtra (Western MH/Konkan Summer & Kharif).","mr":"पश्चिम महाराष्ट्र, धुळे व कोकणात खरीप व उन्हाळी भुईमूग मोठ्या प्रमाणावर घेतला जातो.","hi":"गुजरात, राजस्थान, आंध्र, तमिलनाडु और महाराष्ट्र प्रमुख उत्पादक हैं।"}},"soil":{"suitableTypes":["Sandy Loam","Red Soil","Alluvial Soil","Medium Black"],"suitableTypesLabel":{"en":"Well-drained Sandy Loam, Red & Friable Medium Soils","mr":"भुसभुशीत वाळूमिश्रित पोयट्याची, तांबडी व मध्यम जमीन","hi":"भुरभुरी बलुई दोमट, लाल व हल्की मध्यम मिट्टी"},"phMin":6,"phMax":7.5,"soilPreparation":{"en":"Fine, loose tilth up to 15 cm depth is essential so pegs penetrate easily.","mr":"आऱ्या (पेग्स) जमिनीत सहज जाण्यासाठी वरची १५ सें.मी. माती अत्यंत भुसभुशीत ठेवा.","hi":"सुइयों के मिट्टी में आसानी से जाने हेतु ऊपरी 15 सेमी मिट्टी भुरभुरी बनाएं।"},"drainage":{"en":"Heavy sticky clay cracks and hinders pod digging; ensure good drainage.","mr":"अति चिकट जमीन टाळा व निचरा राखा.","hi":"कठोर चिकनी मिट्टी से बचें व उचित जल निकास रखें।"}},"seedInfo":{"quantityPerAcre":{"en":"40–45 kg kernels/acre (bunch); 35 kg/acre (spreading)","mr":"४०–४५ किलो दाणे/एकर (उपटे वाण)","hi":"40–45 किग्रा दाने/एकड़ (गुच्छेदार किस्में)"},"treatment":{"en":"Shell pods only 4–5 days before sowing. Treat kernels gently with Trichoderma + Rhizobium + PSB.","mr":"पेरणीपूर्वी ४–५ दिवस आधी शेंगा फोडा; हलक्या हाताने ट्रायकोडर्मा व रायझोबियम लावा.","hi":"बुवाई से 4–5 दिन पहले फली तोड़ें; हल्के हाथ से ट्राइकोडर्मा व राइजोबियम उपचार करें।"},"spacing":{"en":"30 × 10 cm (Kharif/Summer bunch)","mr":"३० × १० सें.मी.","hi":"30 × 10 सेमी"},"depth":{"en":"4–5 cm","mr":"४–५ सें.मी.","hi":"4–5 सेमी"},"germinationDays":{"min":5,"max":8,"label":"5–8 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":4800,"maxInrPerAcre":6500,"packNote":{"en":"Indicative certified groundnut pods/kernels equivalent ~₹120–150/kg kernels","mr":"अंदाजे प्रमाणित बियाणे दाणे ~₹१२०–१५०/किलो","hi":"अनुमानित प्रमाणित बीज दाने ~₹120–150/किग्रा"},"retailPrices":[{"variety":"TAG 24 / JL 501 Pods/Kernels","packSize":"30 kg pods bag","approxPriceInr":3200,"unit":"₹/30 kg pods","note":"Indicative SAU/certified estimate (~20 kg kernels)"}]}},"waterAndFertilizer":{"waterLevel":"moderate","waterRequirementMm":"450–600 mm","waterLabel":{"en":"Moderate (450–600 mm; critical at flowering, pegging & pod filling)","mr":"मध्यम (४५०–६०० मि.मी.; आऱ्या सुटताना व शेंगा भरताना ओलावा गरजेचा)","hi":"मध्यम (450–600 मिमी; सुइयां निकलते व फली भरते समय जरूरी)"},"irrigationMethods":{"en":"Sprinkler / Drip / Check basin","mr":"तुषार / ठिबक / वाफा पद्धत","hi":"स्प्रिंकलर / ड्रिप / क्यारी सिंचाई"},"fertilizerRecommendation":{"en":"ICAR basal guideline: ~10 kg N, 20 kg P2O5, 10 kg K2O + 100–200 kg Gypsum/acre at pegging (30–35 DAS) for Calcium & Sulphur. Adjust per Soil Health Card.","mr":"ICAR शिफारस: ~१० किलो नत्र, २० किलो स्फुरद, १० किलो पालाश/एकर + आऱ्या सुटताना (३०–३५ दिवसांनी) १००–२०० किलो जिप्सम.","hi":"ICAR दिशानिर्देश: ~10 किग्रा N, 20 किग्रा P2O5, 10 किग्रा K2O/एकड़ + 30–35 दिन पर 100–200 किग्रा जिप्सम।"},"organicOptions":{"en":"4 tonnes FYM/acre + Gypsum + Rhizobium & PSB","mr":"४ टन शेणखत/एकर + जिप्सम + रायझोबियम","hi":"4 टन गोबर खाद/एकड़ + जिप्सम + राइजोबियम"},"importantNutrients":{"en":"Calcium (for pod filling), Sulphur, Phosphorus, Boron","mr":"कॅल्शियम (शेंगा भरण्यासाठी), गंधक, स्फुरद, बोरॉन","hi":"कैल्शियम (दाने भरने हेतु), सल्फर, फास्फोरस, बोरॉन"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Tikka Leaf Spot (Early & Late)","mr":"टिक्का रोग","hi":"टिक्का पत्ती धब्बा"},"symptoms":{"en":"Circular dark brown/black spots with yellow halos causing leaf drop.","mr":"पानांवर काळे-तपकिरी गोल ठिपके व पिवळे वलय.","hi":"पत्तियों पर गहरे भूरे-काले गोल धब्बे और पीला घेरा।"},"prevention":{"en":"Crop rotation with cereals and tolerant varieties.","mr":"तृणधान्य पिकासोबत फेरपालट करा.","hi":"अनाज फसलों के साथ फसल चक्र अपनाएं।"},"management":{"en":"Consult KVK for protective fungicide spray around 35–45 DAS if spots appear.","mr":"लक्षणे दिसताच केव्हीके सल्ल्याने नियंत्रण करा.","hi":"लक्षण दिखने पर KVK सलाह अनुसार नियंत्रण करें।"}},{"name":{"en":"Collar Rot / Stem Rot","mr":"खोड व बुंधा कुजणे","hi":"कॉलर सड़न / तना सड़न"},"symptoms":{"en":"White mycelial growth at stem base with mustard-seed-like sclerotia.","mr":"बुंध्याजवळ पांढरी बुरशी व मोहरीसारखे दाणे.","hi":"तने के आधार पर सफेद फफूंद व राई जैसे दाने।"},"prevention":{"en":"Trichoderma seed & soil enrichment; avoid burying crop residue near collar.","mr":"ट्रायकोडर्मा बीजप्रक्रिया व जमिनीत वापर करा.","hi":"ट्राइकोडर्मा से बीज व भूमि उपचार करें।"},"management":{"en":"Avoid excessive moisture and rogue infected clumps.","mr":"जास्त ओलावा टाळा व रोगट झाडे काढा.","hi":"अधिक नमी से बचें व संक्रमित पौधे निकालें।"}}],"pests":[{"name":{"en":"Leaf Miner & Thrips","mr":"पाने पोखरणारी अळी व फुलकिडे","hi":"लीफ माइनर व थ्रिप्स"},"symptoms":{"en":"Blotched/folded leaves and curled young leaflets (bud necrosis risk).","mr":"पानांवर पांढरट चट्टे व पाने गुंडाळली जातात.","hi":"पत्तियों पर सफेद सुरंगें और कोमल पत्ते मुड़ना।"},"prevention":{"en":"Intercrop with bajra/sorghum (4:1) and place sticky traps.","mr":"बाजरी/ज्वारी आंतरपीक व चिकट सापळे लावा.","hi":"बाजरा/ज्वार अंतर-फसल व चिपचिपे ट्रैप लगाएं।"},"management":{"en":"Apply 5% neem extract early; consult KVK if severe.","mr":"५% निंबोळी अर्क किंवा केव्हीके मार्गदर्शन घ्या.","hi":"5% नीम अर्क या KVK सलाह लें।"}},{"name":{"en":"White Grub","mr":"हुमणी अळी","hi":"सफेद लट"},"symptoms":{"en":"Patches of plants wilt suddenly as roots and pods are eaten.","mr":"मुळे व शेंगा कुरतडल्याने झाडे वाळतात.","hi":"जड़ें व फलियां कटने से पौधे सूख जाते हैं।"},"prevention":{"en":"Light traps for adult beetles at monsoon onset.","mr":"पावसाच्या सुरुवातीला भुंगेरे पकडण्यासाठी प्रकाश सापळे.","hi":"मानसून शुरुआत में प्रकाश प्रपंच लगाएं।"},"management":{"en":"Bio-control with Metarhizium or KVK-guided soil application.","mr":"मेटारायझियम किंवा केव्हीके सल्ल्याने उपाय करा.","hi":"मेटाराइजियम या KVK परामर्श से उपचार करें।"}}]},"harvest":{"durationDays":{"min":95,"max":120,"label":"95–120 days"},"indicators":{"en":"Lower leaves yellow and drop; inner pod shell turns dark brown/black with prominent veins.","mr":"खालची पाने पिवळी पडून गळतात व शेंगेच्या आतील साल काळसर होते.","hi":"निचली पत्तियां पीली पड़कर झड़ती हैं और फली का भीतरी भाग गहरा भूरा हो जाता है।"},"expectedYieldPerAcre":{"en":"7–10 quintals/acre (Kharif); 11–15 quintals/acre (Summer)","mr":"७–१० क्विंटल/एकर (खरीप); ११–१५ क्विंटल (उन्हाळी)","hi":"7–10 क्विंटल/एकड़ (खरीफ); 11–15 क्विंटल (गर्मी)","minQuintal":7,"maxQuintal":15},"storageInstructions":{"en":"Dry pods quickly to <8% moisture (prevents aflatoxin mold) and store in dry, airy bags.","mr":"शेंगा ८% पेक्षा कमी ओलाव्यापर्यंत वाळवा (अफ्लाटॉक्सिन बुरशी टाळण्यासाठी) व कोरड्या जागी साठवा.","hi":"फलियों को 8% से कम नमी तक सुखाएं (एफ्लाटॉक्सिन से बचाव) व सूखी जगह रखें।"}},"suitabilityProfile":{"suitableStates":["Gujarat","Rajasthan","Maharashtra","Andhra Pradesh","Tamil Nadu","Karnataka","Madhya Pradesh"],"preferredIrrigation":["sprinkler","drip","rainfed"],"minFarmSizeRecommendedAcres":0.5}}'::jsonb, 'ICAR-DGR Junagadh / MPKV Rahuri Groundnut Guide'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'TAG 24', 'Bunch (Spanish)', '100–105',
  'Gujarat, Rajasthan, Maharashtra, Andhra Pradesh',
  '40–45 kg kernels/acre (bunch); 35 kg/acre (spreading)',
  3200, '30 kg pods bag',
  '₹/30 kg pods', 'Indicative SAU/certified estimate (~20 kg kernels)',
  '{"traits":"Compact, high harvest index (Kharif/Summer)"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'groundnut'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Phule Unnati (RHRG 6083)', 'Bunch', '115–120',
  'Gujarat, Rajasthan, Maharashtra, Andhra Pradesh',
  '40–45 kg kernels/acre (bunch); 35 kg/acre (spreading)',
  3200, '30 kg pods bag',
  '₹/30 kg pods', 'Indicative SAU/certified estimate (~20 kg kernels)',
  '{"traits":"MPKV Rahuri high-yielding Summer/Kharif variety"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'groundnut'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'TG 26 / JL 501', 'Bunch', '95–105',
  'Gujarat, Rajasthan, Maharashtra, Andhra Pradesh',
  '40–45 kg kernels/acre (bunch); 35 kg/acre (spreading)',
  3200, '30 kg pods bag',
  '₹/30 kg pods', 'Indicative SAU/certified estimate (~20 kg kernels)',
  '{"traits":"Early maturing, bold kernels"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'groundnut'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Heavy sticky clay cracks and hinders pod digging; ensure good drainage.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. अति चिकट जमीन टाळा व निचरा राखा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। कठोर चिकनी मिट्टी से बचें व उचित जल निकास रखें।'
FROM public.crop_knowledge WHERE slug = 'groundnut'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Fine, loose tilth up to 15 cm depth is essential so pegs penetrate easily. Incorporate well-decomposed farmyard manure or compost (4 tonnes FYM/acre + Gypsum + Rhizobium & PSB). Ideal soil pH: 6–7.5.', 'आऱ्या (पेग्स) जमिनीत सहज जाण्यासाठी वरची १५ सें.मी. माती अत्यंत भुसभुशीत ठेवा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (४ टन शेणखत/एकर + जिप्सम + रायझोबियम). आदर्श मातीचा सामू (pH): 6–7.5.', 'सुइयों के मिट्टी में आसानी से जाने हेतु ऊपरी 15 सेमी मिट्टी भुरभुरी बनाएं। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (4 टन गोबर खाद/एकड़ + जिप्सम + राइजोबियम)। उपयुक्त मिट्टी का pH: 6–7.5।'
FROM public.crop_knowledge WHERE slug = 'groundnut'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (40–45 kg kernels/acre (bunch); 35 kg/acre (spreading)). Recommended varieties: TAG 24, Phule Unnati (RHRG 6083), TG 26 / JL 501. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (४०–४५ किलो दाणे/एकर (उपटे वाण)). शिफारस केलेले वाण: TAG 24, Phule Unnati (RHRG 6083), TG 26 / JL 501. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (40–45 किग्रा दाने/एकड़ (गुच्छेदार किस्में))। अनुशंसित किस्में: TAG 24, Phule Unnati (RHRG 6083), TG 26 / JL 501। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'groundnut'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Shell pods only 4–5 days before sowing. Treat kernels gently with Trichoderma + Rhizobium + PSB.', 'पेरणीपूर्वी ४–५ दिवस आधी शेंगा फोडा; हलक्या हाताने ट्रायकोडर्मा व रायझोबियम लावा.', 'बुवाई से 4–5 दिन पहले फली तोड़ें; हल्के हाथ से ट्राइकोडर्मा व राइजोबियम उपचार करें।'
FROM public.crop_knowledge WHERE slug = 'groundnut'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (June–July (Kharif); Jan–Feb (Summer irrigated))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during June–July (Kharif); Jan–Feb (Summer irrigated) at spacing 30 × 10 cm (Kharif/Summer bunch) and depth 4–5 cm. Expected emergence in 5–8 days.', 'जून–जुलै (खरीप); जाने–फेब्रु (उन्हाळी) मध्ये ३० × १० सें.मी. अंतरावर आणि ४–५ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 5–8 days.', 'जून–जुलाई (खरीफ); जनवरी–फरवरी (गर्मी) में 30 × 10 सेमी की दूरी और 4–5 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 5–8 days।'
FROM public.crop_knowledge WHERE slug = 'groundnut'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Moderate (450–600 mm; critical at flowering, pegging & pod filling). Preferred methods: Sprinkler / Drip / Check basin. Avoid both moisture stress during flowering and prolonged waterlogging.', 'मध्यम (४५०–६०० मि.मी.; आऱ्या सुटताना व शेंगा भरताना ओलावा गरजेचा). योग्य पद्धती: तुषार / ठिबक / वाफा पद्धत. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'मध्यम (450–600 मिमी; सुइयां निकलते व फली भरते समय जरूरी)। उपयुक्त विधियां: स्प्रिंकलर / ड्रिप / क्यारी सिंचाई। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'groundnut'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–52)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR basal guideline: ~10 kg N, 20 kg P2O5, 10 kg K2O + 100–200 kg Gypsum/acre at pegging (30–35 DAS) for Calcium & Sulphur. Adjust per Soil Health Card. Key nutrients: Calcium (for pod filling), Sulphur, Phosphorus, Boron.', 'ICAR शिफारस: ~१० किलो नत्र, २० किलो स्फुरद, १० किलो पालाश/एकर + आऱ्या सुटताना (३०–३५ दिवसांनी) १००–२०० किलो जिप्सम. महत्त्वाची पोषकद्रव्ये: कॅल्शियम (शेंगा भरण्यासाठी), गंधक, स्फुरद, बोरॉन.', 'ICAR दिशानिर्देश: ~10 किग्रा N, 20 किग्रा P2O5, 10 किग्रा K2O/एकड़ + 30–35 दिन पर 100–200 किग्रा जिप्सम। प्रमुख पोषक तत्व: कैल्शियम (दाने भरने हेतु), सल्फर, फास्फोरस, बोरॉन।'
FROM public.crop_knowledge WHERE slug = 'groundnut'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'groundnut'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–96 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Tikka Leaf Spot (Early & Late), Collar Rot / Stem Rot and Leaf Miner & Thrips, White Grub. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. टिक्का रोग, खोड व बुंधा कुजणे आणि पाने पोखरणारी अळी व फुलकिडे, हुमणी अळी साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। टिक्का पत्ती धब्बा, कॉलर सड़न / तना सड़न तथा लीफ माइनर व थ्रिप्स, सफेद लट की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'groundnut'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 40–84',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'groundnut'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 95–120',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Lower leaves yellow and drop; inner pod shell turns dark brown/black with prominent veins. Expected yield estimate: 7–10 quintals/acre (Kharif); 11–15 quintals/acre (Summer).', 'खालची पाने पिवळी पडून गळतात व शेंगेच्या आतील साल काळसर होते. अपेक्षित उत्पादन अंदाज: ७–१० क्विंटल/एकर (खरीप); ११–१५ क्विंटल (उन्हाळी).', 'निचली पत्तियां पीली पड़कर झड़ती हैं और फली का भीतरी भाग गहरा भूरा हो जाता है। अनुमानित उपज: 7–10 क्विंटल/एकड़ (खरीफ); 11–15 क्विंटल (गर्मी)।'
FROM public.crop_knowledge WHERE slug = 'groundnut'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Dry pods quickly to <8% moisture (prevents aflatoxin mold) and store in dry, airy bags.', 'शेंगा ८% पेक्षा कमी ओलाव्यापर्यंत वाळवा (अफ्लाटॉक्सिन बुरशी टाळण्यासाठी) व कोरड्या जागी साठवा.', 'फलियों को 8% से कम नमी तक सुखाएं (एफ्लाटॉक्सिन से बचाव) व सूखी जगह रखें।'
FROM public.crop_knowledge WHERE slug = 'groundnut'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'sunflower', 'Sunflower', 'सूर्यफूल', 'सूरजमुखी',
  'Helianthus annuus', 'oilseeds', 'Asteraceae',
  '/assets/crops/sunflower.svg', ARRAY['Kharif', 'Rabi', 'Zaid']::TEXT[], ARRAY['Black Soil', 'Medium Black', 'Alluvial Soil', 'Red Soil']::TEXT[],
  6.5, 8, 'moderate',
  85, 105,
  ARRAY['suryaphool', 'surajmukhi', 'helianthus']::TEXT[], '{"shortDescription":{"en":"Photo-insensitive oilseed crop adaptable to Kharif, Rabi, and Summer seasons.","mr":"तिन्ही हंगामात घेता येणारे व ४०–४२% तेल देणारे प्रमुख तेलबिया पीक.","hi":"खरीफ, रबी और गर्मी तीनों मौसमों में उगाई जाने वाली प्रमुख तिलहन फसल।"},"season":{"seasons":["Kharif","Rabi","Zaid"],"bestSowingMonths":{"en":"June–July (Kharif); Oct–Nov (Rabi); Jan–Feb (Spring)","mr":"जून–जुलै (खरीप); ऑक्टो–नोव्हें (रब्बी); जाने–फेब्रु (उन्हाळी)","hi":"जून–जुलाई; अक्तूबर–नवंबर; जनवरी–फरवरी"},"temperatureC":{"min":18,"max":32,"label":"18–32°C"},"climate":{"en":"Moderate climate; bright sunny days during flowering aid bee pollination and seed set.","mr":"समशीतोष्ण व उबदार हवामान; फुलोऱ्यात मधमाश्यांमुळे परागीभवन चांगले होते.","hi":"सौम्य व धूप वाला मौसम; फूल अवस्था में मधुमक्खियों से अच्छा परागण होता है।"},"regionalVariations":{"en":"Karnataka, Maharashtra (Marathwada), AP, and Punjab/Haryana (Spring) grow sunflower hybrids.","mr":"मराठवाडा व पश्चिम महाराष्ट्रात रब्बी व उन्हाळी सूर्यफूल लोकप्रिय.","hi":"कर्नाटक, महाराष्ट्र, आंध्र प्रदेश और पंजाब में मुख्यतः उगाया जाता है।"}},"soil":{"suitableTypes":["Black Soil","Medium Black","Alluvial Soil","Red Soil"],"suitableTypesLabel":{"en":"Deep Well-drained Black & Loamy Soils","mr":"खोल, मध्यम काळी व निचऱ्याची जमीन","hi":"गहरी, अच्छी जल निकास वाली काली व दोमट मिट्टी"},"phMin":6.5,"phMax":8,"soilPreparation":{"en":"1 ploughing + 2 harrowings; form ridges and furrows at 60 cm.","mr":"१ नांगरट व २ कुळवण्या करून ६० सें.मी. सऱ्या पाडा.","hi":"1 जुताई व 2 हैरो चलाकर 60 सेमी की मेड़ें बनाएं।"},"drainage":{"en":"Sensitive to standing water; keep field well drained.","mr":"पाणी साचण्यास संवेदनशील; निचरा राखा.","hi":"जलभराव से बचें; उचित जल निकास आवश्यक।"}},"seedInfo":{"quantityPerAcre":{"en":"2–2.5 kg/acre (hybrids); 3–3.5 kg/acre (OPV)","mr":"२–२.५ किलो/एकर (संकरित); ३–३.५ किलो (सुधारित)","hi":"2–2.5 किग्रा/एकड़ (संकर); 3–3.5 किग्रा (उन्नत)"},"treatment":{"en":"Treat seed with Trichoderma (4 g/kg) or KVK-advised systemic fungicide against downy mildew and collar rot.","mr":"केवडा व बुंधा कुजणे टाळण्यासाठी केव्हीके सल्ल्याने बीजप्रक्रिया करा.","hi":"तुलासिता व जड़ सड़न से बचाव हेतु KVK सलाह से बीजोपचार करें।"},"spacing":{"en":"60 × 30 cm (hybrids); 45 × 30 cm (OPV)","mr":"६० × ३० सें.मी. (संकरित); ४५ × ३० सें.मी.","hi":"60 × 30 सेमी (संकर); 45 × 30 सेमी"},"depth":{"en":"3–4 cm","mr":"३–४ सें.मी.","hi":"3–4 सेमी"},"germinationDays":{"min":5,"max":7,"label":"5–7 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":1100,"maxInrPerAcre":1900,"packNote":{"en":"Indicative hybrid seed ~₹500–750/kg (2 kg pack ~₹1,000–1,500)","mr":"अंदाजे संकरित बियाणे ~₹५००–७५०/किलो","hi":"अनुमानित संकर बीज ~₹500–750/किग्रा"},"retailPrices":[{"variety":"KBSH-44 / Hybrid Sunflower","packSize":"2 kg pack","approxPriceInr":1350,"unit":"₹/2 kg pack","note":"Indicative retail hybrid range"}]}},"waterAndFertilizer":{"waterLevel":"moderate","waterRequirementMm":"400–550 mm","waterLabel":{"en":"Moderate (400–550 mm; critical at star-bud, flowering & seed filling)","mr":"मध्यम (४००–५५० मि.मी.; कळी, फुलोरा व दाणे भरताना पाणी गरजेचे)","hi":"मध्यम (400–550 मिमी; कली, फूल व दाने भरते समय आवश्यक)"},"irrigationMethods":{"en":"Furrow / Drip / Sprinkler (avoid overhead during flowering)","mr":"सरी / ठिबक सिंचन (फुलोऱ्यात तुषार टाळा)","hi":"नाली / ड्रिप (फूल समय फव्वारा टालें)"},"fertilizerRecommendation":{"en":"ICAR guideline: ~24 kg N, 24 kg P2O5, 16 kg K2O + 8–10 kg Sulphur/acre. Boron spray (0.2%) at ray-floret stage improves seed setting.","mr":"ICAR शिफारस: ~२४ किलो नत्र, २४ किलो स्फुरद, १६ किलो पालाश + ८–१० किलो गंधक प्रति एकर; फुलोऱ्यात बोरॉन फवारणी उपयुक्त.","hi":"ICAR दिशानिर्देश: ~24 किग्रा N, 24 किग्रा P2O5, 16 किग्रा K2O + 8–10 किग्रा सल्फर/एकड़।"},"organicOptions":{"en":"3 tonnes FYM/acre + Azotobacter & PSB","mr":"३ टन शेणखत/एकर + अझोटोबॅक्टर व पीएसबी","hi":"3 टन गोबर खाद/एकड़ + एजोटोबैक्टर व PSB"},"importantNutrients":{"en":"Boron, Sulphur, Nitrogen, Phosphorus, Potassium","mr":"बोरॉन, गंधक, नत्र, स्फुरद, पालाश","hi":"बोरॉन, सल्फर, नाइट्रोजन, फास्फोरस, पोटाश"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Alternaria Leaf Blight","mr":"अल्टरनेरिया करपा","hi":"अल्टरनेरिया पत्ती झुलसा"},"symptoms":{"en":"Dark brown concentric spots on leaves leading to premature drying.","mr":"पानांवर तपकिरी गोलाकार डाग पडून पाने वाळतात.","hi":"पत्तियों पर गहरे भूरे गोल धब्बे व झुलसना।"},"prevention":{"en":"Crop rotation and disease-free seed.","mr":"पीक फेरपालट व रोगमुक्त बियाणे.","hi":"फसल चक्र व स्वस्थ बीज।"},"management":{"en":"Consult KVK at initial appearance.","mr":"लक्षणे दिसताच केव्हीके सल्ला घ्या.","hi":"प्रारंभिक लक्षण पर KVK परामर्श लें।"}},{"name":{"en":"Necrosis Virus (SND)","mr":"नेक्रोसिस विषाणू","hi":"नेक्रोसिस विषाणु"},"symptoms":{"en":"Necrotic streaks on upper leaves and twisting of flower head.","mr":"शेंड्याकडील पाने काळी पडून कणीस वाकते.","hi":"ऊपरी पत्तियों पर काली धारियां और फूल मुड़ना।"},"prevention":{"en":"Control thrips and keep fields free of Parthenium weed.","mr":"फुलकिडे नियंत्रण व काँग्रेस गवत (पार्थेनियम) नष्ट करा.","hi":"थ्रिप्स नियंत्रण व गाजर घास नष्ट करें।"},"management":{"en":"Uproot infected plants early.","mr":"रोगग्रस्त रोपे वेळीच उपटा.","hi":"संक्रमित पौधे तुरंत उखाड़ें।"}}],"pests":[{"name":{"en":"Capitulum Borer (Helicoverpa)","mr":"फूल/कणीस पोखरणारी अळी","hi":"मुंडक छेदक इल्ली"},"symptoms":{"en":"Larvae feed on developing seeds inside flower head.","mr":"अळी सूर्यफुलाच्या तबकडीतील दाणे खाते.","hi":"सुंडी फूल के अंदर बनते बीजों को खाती है।"},"prevention":{"en":"4–5 pheromone traps/acre and 15 bird perches/acre.","mr":"कामगंध सापळे व पक्षी थांबे लावा.","hi":"फेरोमोन ट्रैप व पक्षी मचान लगाएं।"},"management":{"en":"Use HaNPV / neem spray; never spray broad-spectrum insecticides during mid-day when honeybees forage!","mr":"मधमाश्यांच्या संरक्षणासाठी दिवसा कडक उन्हात फवारणी टाळा; सायंकाळी HaNPV / निंबोळी अर्क वापरा.","hi":"मधुमक्खियों को बचाने के लिए दोपहर में रासायनिक स्प्रे न करें; शाम को HaNPV/नीम अपनाएं।"}},{"name":{"en":"Birds (Parrots at maturity)","mr":"पोपट / पक्षी त्रास","hi":"पक्षी (तोते) नुकसान"},"symptoms":{"en":"Birds peck out ripening seeds from heads.","mr":"दाणे भरल्यावर पक्षी तबकडीतील दाणे खातात.","hi":"पके बीजों को पक्षी खा जाते हैं।"},"prevention":{"en":"Reflective ribbons and timely scaring.","mr":"चमकत्या फिती लावणे व रखवाली.","hi":"चमकती पट्टियां व समय पर रखवाली।"},"management":{"en":"Harvest promptly once back of head turns lemon-yellow.","mr":"फुलाची मागची बाजू पिवळी होताच कापणी करा.","hi":"मुंडक का पिछला भाग पीला पड़ते ही कटाई करें।"}}]},"harvest":{"durationDays":{"min":85,"max":105,"label":"85–105 days"},"indicators":{"en":"Back of flower head turns lemon-yellow and outer bracts dry brown.","mr":"फुलाची मागील बाजू लिंबासारखी पिवळी होते.","hi":"मुंडक का पिछला भाग नींबू जैसा पीला पड़ जाता है।"},"expectedYieldPerAcre":{"en":"5–8 quintals/acre (rainfed); 8–12 quintals/acre (irrigated)","mr":"५–८ क्विंटल/एकर (जिरायती); ८–१२ क्विंटल (बागायती)","hi":"5–8 क्विंटल/एकड़ (बारानी); 8–12 क्विंटल (सिंचित)","minQuintal":5,"maxQuintal":12},"storageInstructions":{"en":"Dry threshed seeds to <9% moisture before storage.","mr":"दाणे ९% पेक्षा कमी ओलाव्यापर्यंत वाळवून साठवा.","hi":"बीजों को 9% से कम नमी तक सुखाकर रखें।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Karnataka","Andhra Pradesh","Telangana","Punjab","Haryana","Bihar"],"preferredIrrigation":["drip","sprinkler","rainfed"],"minFarmSizeRecommendedAcres":0.5}}'::jsonb, 'ICAR-IIOR Hyderabad / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'KBSH-44', 'Hybrid', '95–100',
  'Maharashtra, Karnataka, Andhra Pradesh, Telangana',
  '2–2.5 kg/acre (hybrids); 3–3.5 kg/acre (OPV)',
  1350, '2 kg pack',
  '₹/2 kg pack', 'Indicative retail hybrid range',
  '{"traits":"High seed & oil yield, downy mildew tolerant"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'sunflower'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Phule Bhaskar (SS-0808)', 'OPV', '90–95',
  'Maharashtra, Karnataka, Andhra Pradesh, Telangana',
  '2–2.5 kg/acre (hybrids); 3–3.5 kg/acre (OPV)',
  1350, '2 kg pack',
  '₹/2 kg pack', 'Indicative retail hybrid range',
  '{"traits":"MPKV Rahuri variety for Maharashtra"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'sunflower'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'DRSH-1', 'Hybrid', '95–100',
  'Maharashtra, Karnataka, Andhra Pradesh, Telangana',
  '2–2.5 kg/acre (hybrids); 3–3.5 kg/acre (OPV)',
  1350, '2 kg pack',
  '₹/2 kg pack', 'Indicative retail hybrid range',
  '{"traits":"ICAR-IIOR high oil hybrid"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'sunflower'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Sensitive to standing water; keep field well drained.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचण्यास संवेदनशील; निचरा राखा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव से बचें; उचित जल निकास आवश्यक।'
FROM public.crop_knowledge WHERE slug = 'sunflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  '1 ploughing + 2 harrowings; form ridges and furrows at 60 cm. Incorporate well-decomposed farmyard manure or compost (3 tonnes FYM/acre + Azotobacter & PSB). Ideal soil pH: 6.5–8.', '१ नांगरट व २ कुळवण्या करून ६० सें.मी. सऱ्या पाडा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (३ टन शेणखत/एकर + अझोटोबॅक्टर व पीएसबी). आदर्श मातीचा सामू (pH): 6.5–8.', '1 जुताई व 2 हैरो चलाकर 60 सेमी की मेड़ें बनाएं। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (3 टन गोबर खाद/एकड़ + एजोटोबैक्टर व PSB)। उपयुक्त मिट्टी का pH: 6.5–8।'
FROM public.crop_knowledge WHERE slug = 'sunflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (2–2.5 kg/acre (hybrids); 3–3.5 kg/acre (OPV)). Recommended varieties: KBSH-44, Phule Bhaskar (SS-0808), DRSH-1. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (२–२.५ किलो/एकर (संकरित); ३–३.५ किलो (सुधारित)). शिफारस केलेले वाण: KBSH-44, Phule Bhaskar (SS-0808), DRSH-1. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (2–2.5 किग्रा/एकड़ (संकर); 3–3.5 किग्रा (उन्नत))। अनुशंसित किस्में: KBSH-44, Phule Bhaskar (SS-0808), DRSH-1। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'sunflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Treat seed with Trichoderma (4 g/kg) or KVK-advised systemic fungicide against downy mildew and collar rot.', 'केवडा व बुंधा कुजणे टाळण्यासाठी केव्हीके सल्ल्याने बीजप्रक्रिया करा.', 'तुलासिता व जड़ सड़न से बचाव हेतु KVK सलाह से बीजोपचार करें।'
FROM public.crop_knowledge WHERE slug = 'sunflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (June–July (Kharif); Oct–Nov (Rabi); Jan–Feb (Spring))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during June–July (Kharif); Oct–Nov (Rabi); Jan–Feb (Spring) at spacing 60 × 30 cm (hybrids); 45 × 30 cm (OPV) and depth 3–4 cm. Expected emergence in 5–7 days.', 'जून–जुलै (खरीप); ऑक्टो–नोव्हें (रब्बी); जाने–फेब्रु (उन्हाळी) मध्ये ६० × ३० सें.मी. (संकरित); ४५ × ३० सें.मी. अंतरावर आणि ३–४ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 5–7 days.', 'जून–जुलाई; अक्तूबर–नवंबर; जनवरी–फरवरी में 60 × 30 सेमी (संकर); 45 × 30 सेमी की दूरी और 3–4 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 5–7 days।'
FROM public.crop_knowledge WHERE slug = 'sunflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Moderate (400–550 mm; critical at star-bud, flowering & seed filling). Preferred methods: Furrow / Drip / Sprinkler (avoid overhead during flowering). Avoid both moisture stress during flowering and prolonged waterlogging.', 'मध्यम (४००–५५० मि.मी.; कळी, फुलोरा व दाणे भरताना पाणी गरजेचे). योग्य पद्धती: सरी / ठिबक सिंचन (फुलोऱ्यात तुषार टाळा). फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'मध्यम (400–550 मिमी; कली, फूल व दाने भरते समय आवश्यक)। उपयुक्त विधियां: नाली / ड्रिप (फूल समय फव्वारा टालें)। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'sunflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–47)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR guideline: ~24 kg N, 24 kg P2O5, 16 kg K2O + 8–10 kg Sulphur/acre. Boron spray (0.2%) at ray-floret stage improves seed setting. Key nutrients: Boron, Sulphur, Nitrogen, Phosphorus, Potassium.', 'ICAR शिफारस: ~२४ किलो नत्र, २४ किलो स्फुरद, १६ किलो पालाश + ८–१० किलो गंधक प्रति एकर; फुलोऱ्यात बोरॉन फवारणी उपयुक्त. महत्त्वाची पोषकद्रव्ये: बोरॉन, गंधक, नत्र, स्फुरद, पालाश.', 'ICAR दिशानिर्देश: ~24 किग्रा N, 24 किग्रा P2O5, 16 किग्रा K2O + 8–10 किग्रा सल्फर/एकड़। प्रमुख पोषक तत्व: बोरॉन, सल्फर, नाइट्रोजन, फास्फोरस, पोटाश।'
FROM public.crop_knowledge WHERE slug = 'sunflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'sunflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–84 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Alternaria Leaf Blight, Necrosis Virus (SND) and Capitulum Borer (Helicoverpa), Birds (Parrots at maturity). Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. अल्टरनेरिया करपा, नेक्रोसिस विषाणू आणि फूल/कणीस पोखरणारी अळी, पोपट / पक्षी त्रास साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। अल्टरनेरिया पत्ती झुलसा, नेक्रोसिस विषाणु तथा मुंडक छेदक इल्ली, पक्षी (तोते) नुकसान की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'sunflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 36–74',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'sunflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 85–105',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Back of flower head turns lemon-yellow and outer bracts dry brown. Expected yield estimate: 5–8 quintals/acre (rainfed); 8–12 quintals/acre (irrigated).', 'फुलाची मागील बाजू लिंबासारखी पिवळी होते. अपेक्षित उत्पादन अंदाज: ५–८ क्विंटल/एकर (जिरायती); ८–१२ क्विंटल (बागायती).', 'मुंडक का पिछला भाग नींबू जैसा पीला पड़ जाता है। अनुमानित उपज: 5–8 क्विंटल/एकड़ (बारानी); 8–12 क्विंटल (सिंचित)।'
FROM public.crop_knowledge WHERE slug = 'sunflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Dry threshed seeds to <9% moisture before storage.', 'दाणे ९% पेक्षा कमी ओलाव्यापर्यंत वाळवून साठवा.', 'बीजों को 9% से कम नमी तक सुखाकर रखें।'
FROM public.crop_knowledge WHERE slug = 'sunflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'mustard', 'Mustard (Mohri / Sarson)', 'मोहरी', 'सरसों (राई)',
  'Brassica juncea', 'oilseeds', 'Brassicaceae',
  '/assets/crops/mustard.svg', ARRAY['Rabi']::TEXT[], ARRAY['Alluvial Soil', 'Sandy Loam', 'Medium Black', 'Black Soil']::TEXT[],
  6, 7.8, 'low',
  110, 140,
  ARRAY['sarson', 'rai', 'mohri', 'brassica', 'rapeseed']::TEXT[], '{"shortDescription":{"en":"Low-water Rabi oilseed crop with high oil content (38–42%) and rapid winter growth.","mr":"कमी पाण्यात येणारे रब्बी हंगामातील प्रमुख तेलबिया पीक.","hi":"कम पानी में उगने वाली रबी की प्रमुख तिलहन फसल (38–42% तेल)।"},"season":{"seasons":["Rabi"],"bestSowingMonths":{"en":"October (2nd–4th week)","mr":"ऑक्टोबर (दुसरा ते चौथा आठवडा)","hi":"अक्तूबर (मध्य से अंतिम सप्ताह)"},"temperatureC":{"min":10,"max":25,"label":"10–25°C (cool dry winter)"},"climate":{"en":"Cool, dry winter; frost and cloudy weather at flowering increase aphid & blight risk.","mr":"थंड व कोरडे हवामान; ढगाळ हवामानात मावा वाढतो.","hi":"ठंडी व शुष्क जलवायु; बदली मौसम में माहू का प्रकोप बढ़ता है।"},"regionalVariations":{"en":"Rajasthan, Haryana, MP, UP grow extensively; in Maharashtra grown as Rabi sole/intercrop with wheat or gram.","mr":"महाराष्ट्रात गहू किंवा हरभऱ्यासोबत मिश्रपीक/बांधावर किंवा सलग रब्बी पीक म्हणून घेतले जाते.","hi":"राजस्थान, हरियाणा, मप्र और यूपी में बड़े पैमाने पर खेती होती है।"}},"soil":{"suitableTypes":["Alluvial Soil","Sandy Loam","Medium Black","Black Soil"],"suitableTypesLabel":{"en":"Well-drained Sandy Loam to Medium Loam Soils","mr":"निचऱ्याची पोयट्याची व मध्यम जमीन","hi":"अच्छी जल निकास वाली बलुई दोमट से मध्यम दोमट मिट्टी"},"phMin":6,"phMax":7.8,"soilPreparation":{"en":"Fine, smooth seedbed required because mustard seed is very small.","mr":"बियाणे बारीक असल्याने जमीन अत्यंत भुसभुशीत व समतल तयार करा.","hi":"बीज बहुत छोटा होने से बारीक व समतल क्यारियां तैयार करें।"},"drainage":{"en":"Avoid waterlogged and saline-alkali depressions.","mr":"पाणी साचणारी जमीन टाळा.","hi":"जलभराव वाली भूमि से बचें।"}},"seedInfo":{"quantityPerAcre":{"en":"1.5–2 kg/acre","mr":"१.५–२ किलो/एकर","hi":"1.5–2 किग्रा/एकड़"},"treatment":{"en":"Treat with Trichoderma or KVK-recommended seed dressing against white rust and Alternaria.","mr":"पांढरा तांबेरा व करपा टाळण्यासाठी केव्हीके सल्ल्याने बीजप्रक्रिया करा.","hi":"सफेद रतुआ व झुलसा से बचाव हेतु KVK सलाह से बीजोपचार करें।"},"spacing":{"en":"30 × 10 cm or 45 × 15 cm (thin at 15–20 DAS)","mr":"३० × १० सें.मी. किंवा ४५ × १५ सें.मी. (विरळणी करा)","hi":"30 × 10 सेमी या 45 × 15 सेमी (15–20 दिन पर विरलीकरण)"},"depth":{"en":"2–3 cm","mr":"२–३ सें.मी.","hi":"2–3 सेमी"},"germinationDays":{"min":4,"max":6,"label":"4–6 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":200,"maxInrPerAcre":450,"packNote":{"en":"Indicative certified seed ~₹100–160/kg; hybrids ~₹350–500/kg","mr":"अंदाजे सुधारित बियाणे ~₹१००–१६०/किलो","hi":"अनुमानित उन्नत बीज ~₹100–160/किग्रा"},"retailPrices":[{"variety":"Pusa Mustard / Varuna (Certified)","packSize":"2 kg pack","approxPriceInr":280,"unit":"₹/2 kg pack","note":"Indicative certified estimate"}]}},"waterAndFertilizer":{"waterLevel":"low","waterRequirementMm":"250–350 mm","waterLabel":{"en":"Low (250–350 mm; 2 irrigations at pre-flowering 30–35 DAS and pod filling 60–65 DAS)","mr":"कमी (२५०–३५० मि.मी.; फुलोरा व शेंगा भरताना २ पाळ्या)","hi":"कम (250–350 मिमी; फूल व फली भरते समय 2 सिंचाई)"},"irrigationMethods":{"en":"Check basin / Sprinkler","mr":"वाफा / तुषार सिंचन","hi":"क्यारी / फव्वारा सिंचाई"},"fertilizerRecommendation":{"en":"ICAR irrigated guideline: ~32–40 kg N, 16 kg P2O5, 10–12 kg K2O + 8–10 kg Sulphur/acre. Sulphur is vital for oil content.","mr":"ICAR शिफारस: ~३२–४० किलो नत्र, १६ किलो स्फुरद, १०–१२ किलो पालाश + ८–१० किलो गंधक प्रति एकर.","hi":"ICAR दिशानिर्देश: ~32–40 किग्रा N, 16 किग्रा P2O5, 10–12 किग्रा K2O + 8–10 किग्रा सल्फर/एकड़।"},"organicOptions":{"en":"3 tonnes FYM/acre + Sulphur + Azotobacter","mr":"३ टन शेणखत/एकर + गंधक + अझोटोबॅक्टर","hi":"3 टन गोबर खाद/एकड़ + सल्फर + एजोटोबैक्टर"},"importantNutrients":{"en":"Sulphur, Nitrogen, Phosphorus, Boron","mr":"गंधक, नत्र, स्फुरद, बोरॉन","hi":"सल्फर, नाइट्रोजन, फास्फोरस, बोरॉन"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Alternaria Blight & White Rust","mr":"करपा व पांढरा तांबेरा","hi":"अल्टरनेरिया झुलसा व सफेद रतुआ"},"symptoms":{"en":"Concentric brown leaf spots or creamy white pustules on lower leaves.","mr":"तपकिरी गोलाकार ठिपके किंवा पानांच्या खाली पांढरे पुरळ.","hi":"पत्तियों पर भूरे धब्बे या नीचे सफेद मलाई जैसे दाने।"},"prevention":{"en":"Timely sowing in mid-October and avoid dense planting.","mr":"ऑक्टोबरमध्ये वेळेवर पेरणी व विरळणी करा.","hi":"समय पर बुवाई व उचित पौध दूरी रखें।"},"management":{"en":"Consult KVK at first symptoms.","mr":"लक्षणे दिसताच केव्हीके सल्ला घ्या.","hi":"प्रारंभिक लक्षण पर KVK से सलाह लें।"}}],"pests":[{"name":{"en":"Mustard Aphid (Lipaphis erysimi)","mr":"मोहरीचा मावा","hi":"सरसों का माहू (चेपा)"},"symptoms":{"en":"Dense colonies cover twigs and pods, sucking sap and stunting pods.","mr":"फांद्या व शेंगांवर माव्याची दाटी होऊन शेंगा पोचट राहतात.","hi":"टहनियों और फलियों पर माहू चिपककर रस चूसते हैं।"},"prevention":{"en":"Early sowing (Oct) escapes peak Jan–Feb aphid attack; yellow sticky traps.","mr":"वेळेवर पेरणी करा व पिवळे सापळे लावा.","hi":"समय पर बुवाई व पीले चिपचिपे ट्रैप लगाएं।"},"management":{"en":"Use neem extract (5%) or consult KVK above ETL (20 aphids/twig) in evening to protect pollinators.","mr":"निंबोळी अर्क फवारणी संध्याकाळी करा जेणेकरून मधमाश्या वाचतील; केव्हीके सल्ला घ्या.","hi":"नीम अर्क या KVK अनुशंसित नियंत्रण शाम के समय करें।"}},{"name":{"en":"Painted Bug & Sawfly","mr":"रंगीबेरंगी ढेकूण व करवत माशी","hi":"चितकबरा बग व आरा मक्खी"},"symptoms":{"en":"Chewing holes on seedling leaves or sucking sap from pods.","mr":"रोपांच्या पानांना छिद्रे किंवा शेंगातील रस शोषणे.","hi":"पौधों की पत्तियों में छेद व फलियों से रस चूसना।"},"prevention":{"en":"Clean bunds and early irrigation at 3–4 weeks suppresses sawfly larvae.","mr":"स्वच्छ बांध व ३–४ आठवड्यांनी हलके पाणी.","hi":"साफ मेड़ें व 3–4 सप्ताह पर सिंचाई।"},"management":{"en":"Consult KVK if seedling defoliation exceeds 10%.","mr":"जास्त प्रादुर्भावात केव्हीके सल्ला घ्या.","hi":"अधिक प्रकोप पर KVK सलाह लें।"}}]},"harvest":{"durationDays":{"min":110,"max":140,"label":"110–140 days"},"indicators":{"en":"75–80% of siliquae (pods) turn yellowish; seeds turn dark brown/yellow inside.","mr":"७५–८०% शेंगा पिवळसर झाल्यावर सकाळी कापणी करा (गळ टाळण्यासाठी).","hi":"75–80% फलियां पीली होने पर सुबह कटाई करें ताकि दाने न झड़ें।"},"expectedYieldPerAcre":{"en":"6–9 quintals/acre","mr":"६–९ क्विंटल/एकर","hi":"6–9 क्विंटल/एकड़","minQuintal":6,"maxQuintal":9},"storageInstructions":{"en":"Dry clean seed to <8% moisture before storage.","mr":"८% पेक्षा कमी ओलाव्यावर स्वच्छ साठवा.","hi":"8% से कम नमी तक सुखाकर भंडारित करें।"}},"suitabilityProfile":{"suitableStates":["Rajasthan","Haryana","Madhya Pradesh","Uttar Pradesh","Gujarat","West Bengal","Maharashtra"],"preferredIrrigation":["rainfed","sprinkler","canal","borewell"],"minFarmSizeRecommendedAcres":0.5}}'::jsonb, 'ICAR-DRMR Bharatpur Package of Practices'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Pusa Mustard 28 / 30', 'Improved Low-Erucic', '115–125',
  'Rajasthan, Haryana, Madhya Pradesh, Uttar Pradesh',
  '1.5–2 kg/acre',
  280, '2 kg pack',
  '₹/2 kg pack', 'Indicative certified estimate',
  '{"traits":"Good oil quality, widely adapted"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'mustard'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'RH 749', 'Irrigated High Yield', '135–145',
  'Rajasthan, Haryana, Madhya Pradesh, Uttar Pradesh',
  '1.5–2 kg/acre',
  280, '2 kg pack',
  '₹/2 kg pack', 'Indicative certified estimate',
  '{"traits":"Bold seed, popular in Haryana/Rajasthan"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'mustard'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Varuna (T-59) / Seeta', 'Standard Improved', '115–125',
  'Rajasthan, Haryana, Madhya Pradesh, Uttar Pradesh',
  '1.5–2 kg/acre',
  280, '2 kg pack',
  '₹/2 kg pack', 'Indicative certified estimate',
  '{"traits":"Reliable across central/western India"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'mustard'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Avoid waterlogged and saline-alkali depressions.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचणारी जमीन टाळा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव वाली भूमि से बचें।'
FROM public.crop_knowledge WHERE slug = 'mustard'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Fine, smooth seedbed required because mustard seed is very small. Incorporate well-decomposed farmyard manure or compost (3 tonnes FYM/acre + Sulphur + Azotobacter). Ideal soil pH: 6–7.8.', 'बियाणे बारीक असल्याने जमीन अत्यंत भुसभुशीत व समतल तयार करा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (३ टन शेणखत/एकर + गंधक + अझोटोबॅक्टर). आदर्श मातीचा सामू (pH): 6–7.8.', 'बीज बहुत छोटा होने से बारीक व समतल क्यारियां तैयार करें। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (3 टन गोबर खाद/एकड़ + सल्फर + एजोटोबैक्टर)। उपयुक्त मिट्टी का pH: 6–7.8।'
FROM public.crop_knowledge WHERE slug = 'mustard'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (1.5–2 kg/acre). Recommended varieties: Pusa Mustard 28 / 30, RH 749, Varuna (T-59) / Seeta. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (१.५–२ किलो/एकर). शिफारस केलेले वाण: Pusa Mustard 28 / 30, RH 749, Varuna (T-59) / Seeta. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (1.5–2 किग्रा/एकड़)। अनुशंसित किस्में: Pusa Mustard 28 / 30, RH 749, Varuna (T-59) / Seeta। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'mustard'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Treat with Trichoderma or KVK-recommended seed dressing against white rust and Alternaria.', 'पांढरा तांबेरा व करपा टाळण्यासाठी केव्हीके सल्ल्याने बीजप्रक्रिया करा.', 'सफेद रतुआ व झुलसा से बचाव हेतु KVK सलाह से बीजोपचार करें।'
FROM public.crop_knowledge WHERE slug = 'mustard'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (October (2nd–4th week))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during October (2nd–4th week) at spacing 30 × 10 cm or 45 × 15 cm (thin at 15–20 DAS) and depth 2–3 cm. Expected emergence in 4–6 days.', 'ऑक्टोबर (दुसरा ते चौथा आठवडा) मध्ये ३० × १० सें.मी. किंवा ४५ × १५ सें.मी. (विरळणी करा) अंतरावर आणि २–३ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 4–6 days.', 'अक्तूबर (मध्य से अंतिम सप्ताह) में 30 × 10 सेमी या 45 × 15 सेमी (15–20 दिन पर विरलीकरण) की दूरी और 2–3 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 4–6 days।'
FROM public.crop_knowledge WHERE slug = 'mustard'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Low (250–350 mm; 2 irrigations at pre-flowering 30–35 DAS and pod filling 60–65 DAS). Preferred methods: Check basin / Sprinkler. Avoid both moisture stress during flowering and prolonged waterlogging.', 'कमी (२५०–३५० मि.मी.; फुलोरा व शेंगा भरताना २ पाळ्या). योग्य पद्धती: वाफा / तुषार सिंचन. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'कम (250–350 मिमी; फूल व फली भरते समय 2 सिंचाई)। उपयुक्त विधियां: क्यारी / फव्वारा सिंचाई। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'mustard'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–61)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR irrigated guideline: ~32–40 kg N, 16 kg P2O5, 10–12 kg K2O + 8–10 kg Sulphur/acre. Sulphur is vital for oil content. Key nutrients: Sulphur, Nitrogen, Phosphorus, Boron.', 'ICAR शिफारस: ~३२–४० किलो नत्र, १६ किलो स्फुरद, १०–१२ किलो पालाश + ८–१० किलो गंधक प्रति एकर. महत्त्वाची पोषकद्रव्ये: गंधक, नत्र, स्फुरद, बोरॉन.', 'ICAR दिशानिर्देश: ~32–40 किग्रा N, 16 किग्रा P2O5, 10–12 किग्रा K2O + 8–10 किग्रा सल्फर/एकड़। प्रमुख पोषक तत्व: सल्फर, नाइट्रोजन, फास्फोरस, बोरॉन।'
FROM public.crop_knowledge WHERE slug = 'mustard'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'mustard'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–112 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Alternaria Blight & White Rust and Mustard Aphid (Lipaphis erysimi), Painted Bug & Sawfly. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. करपा व पांढरा तांबेरा आणि मोहरीचा मावा, रंगीबेरंगी ढेकूण व करवत माशी साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। अल्टरनेरिया झुलसा व सफेद रतुआ तथा सरसों का माहू (चेपा), चितकबरा बग व आरा मक्खी की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'mustard'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 46–98',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'mustard'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 110–140',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  '75–80% of siliquae (pods) turn yellowish; seeds turn dark brown/yellow inside. Expected yield estimate: 6–9 quintals/acre.', '७५–८०% शेंगा पिवळसर झाल्यावर सकाळी कापणी करा (गळ टाळण्यासाठी). अपेक्षित उत्पादन अंदाज: ६–९ क्विंटल/एकर.', '75–80% फलियां पीली होने पर सुबह कटाई करें ताकि दाने न झड़ें। अनुमानित उपज: 6–9 क्विंटल/एकड़।'
FROM public.crop_knowledge WHERE slug = 'mustard'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Dry clean seed to <8% moisture before storage.', '८% पेक्षा कमी ओलाव्यावर स्वच्छ साठवा.', '8% से कम नमी तक सुखाकर भंडारित करें।'
FROM public.crop_knowledge WHERE slug = 'mustard'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'sesame', 'Sesame (Til)', 'तीळ', 'तिल',
  'Sesamum indicum', 'oilseeds', 'Pedaliaceae',
  '/assets/crops/sesame.svg', ARRAY['Kharif', 'Zaid']::TEXT[], ARRAY['Sandy Loam', 'Red Soil', 'Alluvial Soil', 'Medium Black']::TEXT[],
  5.5, 7.5, 'low',
  80, 95,
  ARRAY['til', 'sesamum', 'gingelly', 'tili']::TEXT[], '{"shortDescription":{"en":"Drought-tolerant short-duration oilseed grown in Kharif, Semi-Rabi, and Summer with ~48–50% oil.","mr":"कमी पाण्यात व कमी दिवसांत येणारे तेलबिया पीक (~४८–५०% तेल).","hi":"कम पानी व कम अवधि में तैयार होने वाली प्रमुख तिलहन फसल (~48–50% तेल)।"},"season":{"seasons":["Kharif","Zaid"],"bestSowingMonths":{"en":"June–July (Kharif); Feb–March (Summer)","mr":"जून–जुलै (खरीप); फेब्रु–मार्च (उन्हाळी)","hi":"जून–जुलाई (खरीफ); फरवरी–मार्च (गर्मी)"},"temperatureC":{"min":25,"max":35,"label":"25–35°C"},"climate":{"en":"Warm frost-free climate; sensitive to heavy continuous rains.","mr":"उबदार हवामान; सततच्या अतिपावसाला संवेदनशील.","hi":"गर्म जलवायु; लगातार भारी बारिश से नुकसान होता है।"},"regionalVariations":{"en":"Gujarat, Rajasthan, UP, MP, and Maharashtra (Kharif & Summer Til).","mr":"महाराष्ट्रात खरीप व उन्हाळी तीळ हलक्या ते मध्यम जमिनीत घेतला जातो.","hi":"गुजरात, राजस्थान, यूपी, मप्र और महाराष्ट्र में प्रमुखता से बोया जाता है।"}},"soil":{"suitableTypes":["Sandy Loam","Red Soil","Alluvial Soil","Medium Black"],"suitableTypesLabel":{"en":"Well-drained Sandy Loam to Medium Soils","mr":"निचऱ्याची हलकी ते मध्यम पोयट्याची जमीन","hi":"अच्छी जल निकास वाली बलुई दोमट से मध्यम मिट्टी"},"phMin":5.5,"phMax":7.5,"soilPreparation":{"en":"Fine, level seedbed; mix seed with dry sand/ash for uniform sowing.","mr":"बियाणे बारीक असल्याने जमिनीत वाळू/राख मिसळून समप्रमाणात पेरा.","hi":"बारीक बीज होने से सूखी रेत मिलाकर समान बुवाई करें।"},"drainage":{"en":"Very sensitive to waterlogging; drain excess rain immediately.","mr":"पाणी साचणे सहन होत नाही; निचरा चारी आवश्यक.","hi":"जलभराव के प्रति अत्यंत संवेदनशील; तुरंत निकास करें।"}},"seedInfo":{"quantityPerAcre":{"en":"1.5–2 kg/acre","mr":"१.५–२ किलो/एकर","hi":"1.5–2 किग्रा/एकड़"},"treatment":{"en":"Treat with Trichoderma viride (4 g/kg) before sowing to prevent stem/root rot.","mr":"खोड व मूळकूज टाळण्यासाठी ट्रायकोडर्मा (४ ग्रॅम/किलो) बीजप्रक्रिया करा.","hi":"तना व जड़ सड़न से बचाव हेतु ट्राइकोडर्मा (4 ग्राम/किग्रा) से बीजोपचार करें।"},"spacing":{"en":"30 × 15 cm or 45 × 15 cm","mr":"३० × १५ सें.मी. किंवा ४५ × १५ सें.मी.","hi":"30 × 15 सेमी या 45 × 15 सेमी"},"depth":{"en":"2–3 cm","mr":"२–३ सें.मी.","hi":"2–3 सेमी"},"germinationDays":{"min":4,"max":6,"label":"4–6 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":300,"maxInrPerAcre":550,"packNote":{"en":"Indicative certified seed ~₹180–240/kg","mr":"अंदाजे प्रमाणित बियाणे ~₹१८०–२४०/किलो","hi":"अनुमानित प्रमाणित बीज ~₹180–240/किग्रा"},"retailPrices":[{"variety":"Phule Til-1 / AKT-101 (Certified)","packSize":"2 kg pack","approxPriceInr":420,"unit":"₹/2 kg pack","note":"Indicative certified estimate"}]}},"waterAndFertilizer":{"waterLevel":"low","waterRequirementMm":"300–400 mm","waterLabel":{"en":"Low (300–400 mm; critical at branching & capsule formation)","mr":"कमी (३००–४०० मि.मी.; फांद्या व बोंडे भरताना पाणी गरजेचे)","hi":"कम (300–400 मिमी; शाखा व फली बनते समय जरूरी)"},"irrigationMethods":{"en":"Rainfed / Light Furrow / Sprinkler","mr":"जिरायती / हलके सरी किंवा तुषार","hi":"वर्षा आधारित / हल्की नाली या फव्वारा"},"fertilizerRecommendation":{"en":"ICAR basal guideline: ~16–20 kg N, 10 kg P2O5, 8 kg Sulphur per acre. Adjust per Soil Health Card.","mr":"ICAR शिफारस: ~१६–२० किलो नत्र, १० किलो स्फुरद व ८ किलो गंधक प्रति एकर.","hi":"ICAR दिशानिर्देश: ~16–20 किग्रा N, 10 किग्रा P2O5 व 8 किग्रा सल्फर/एकड़।"},"organicOptions":{"en":"2 tonnes FYM/acre + Azotobacter + PSB","mr":"२ टन शेणखत/एकर + अझोटोबॅक्टर + पीएसबी","hi":"2 टन गोबर खाद/एकड़ + एजोटोबैक्टर + PSB"},"importantNutrients":{"en":"Nitrogen, Phosphorus, Sulphur","mr":"नत्र, स्फुरद व गंधक","hi":"नाइट्रोजन, फास्फोरस व सल्फर"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Phyllody (Mycoplasma)","mr":"फायलोडी (हिरवा गुच्छ)","hi":"फिलोडी (हरा गुच्छा रोग)"},"symptoms":{"en":"Floral parts transform into green leaf-like structures; no capsules formed.","mr":"फुलांचे रूपांतर हिरव्या पानांच्या गुच्छात होते.","hi":"फूल हरी पत्तियों जैसे गुच्छे में बदल जाते हैं।"},"prevention":{"en":"Control leafhopper vectors and sow on time.","mr":"तुडतुडे नियंत्रण व वेळेवर पेरणी.","hi":"फुदके का नियंत्रण व समय पर बुवाई।"},"management":{"en":"Rogue affected plants immediately.","mr":"रोगग्रस्त रोपे उपटून नष्ट करा.","hi":"संक्रमित पौधे तुरंत उखाड़ें।"}},{"name":{"en":"Phytophthora Blight / Stem Rot","mr":"करपा व खोडकूज","hi":"झुलसा व तना सड़न"},"symptoms":{"en":"Water-soaked dark lesions on stems and leaves after rain.","mr":"पावसानंतर खोडावर काळे पाणीदार डाग.","hi":"बारिश के बाद तने पर काले धब्बे।"},"prevention":{"en":"Well-drained soil and Trichoderma seed treatment.","mr":"निचऱ्याची जमीन व ट्रायकोडर्मा बीजप्रक्रिया.","hi":"जल निकास व ट्राइकोडर्मा उपचार।"},"management":{"en":"Consult KVK if spreading rapidly.","mr":"वेगाने पसरल्यास केव्हीके सल्ला घ्या.","hi":"तेजी से फैलने पर KVK सलाह लें।"}}],"pests":[{"name":{"en":"Leaf Roller & Capsule Borer (Antigastra)","mr":"पाने गुंडाळणारी व बोंडे पोखरणारी अळी","hi":"पत्ती लपेटक व फली छेदक"},"symptoms":{"en":"Webbed top leaves and bored capsules.","mr":"शेंड्याची पाने गुंडाळणे व बोंडांना छिद्र.","hi":"ऊपरी पत्तियां लिपटना व फलियों में छेद।"},"prevention":{"en":"Intercrop with green gram/pigeon pea.","mr":"मूग/तुरीचे आंतरपीक घ्या.","hi":"मूंग/अरहर के साथ अंतर-फसल।"},"management":{"en":"Spray 5% neem extract at early webbing; consult KVK if severe.","mr":"निंबोळी अर्क ५% फवारा किंवा केव्हीके सल्ला घ्या.","hi":"5% नीम अर्क छिड़कें या KVK से सलाह लें।"}}]},"harvest":{"durationDays":{"min":80,"max":95,"label":"80–95 days"},"indicators":{"en":"Leaves turn yellow and drop; lower capsules turn yellow before bursting.","mr":"पाने पिवळी पडून गळतात व खालची बोंडे पिवळी होतात (फुटण्यापूर्वी कापणी करा).","hi":"पत्तियां झड़ती हैं और निचली फलियां पीली पड़ते ही (फटने से पहले) कटाई करें।"},"expectedYieldPerAcre":{"en":"2.5–4.5 quintals/acre","mr":"२.५–४.५ क्विंटल/एकर","hi":"2.5–4.5 क्विंटल/एकड़","minQuintal":2.5,"maxQuintal":4.5},"storageInstructions":{"en":"Dry seed to <8% moisture and store in moisture-proof bags.","mr":"८% पेक्षा कमी ओलाव्यावर हवाबंद साठवा.","hi":"8% से कम नमी तक सुखाकर भंडारित करें।"}},"suitabilityProfile":{"suitableStates":["Gujarat","Rajasthan","Uttar Pradesh","Madhya Pradesh","Maharashtra","Tamil Nadu","West Bengal"],"preferredIrrigation":["rainfed","sprinkler"],"minFarmSizeRecommendedAcres":0.5}}'::jsonb, 'ICAR-AICRP on Sesame / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Phule Til-1', 'White Seeded', '85–90',
  'Gujarat, Rajasthan, Uttar Pradesh, Madhya Pradesh',
  '1.5–2 kg/acre',
  420, '2 kg pack',
  '₹/2 kg pack', 'Indicative certified estimate',
  '{"traits":"MPKV Rahuri variety, ~49% oil"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'sesame'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'AKT-64 / AKT-101', 'Kharif/Summer', '80–90',
  'Gujarat, Rajasthan, Uttar Pradesh, Madhya Pradesh',
  '1.5–2 kg/acre',
  420, '2 kg pack',
  '₹/2 kg pack', 'Indicative certified estimate',
  '{"traits":"PDKV Akola variety for Vidarbha/Central India"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'sesame'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Gujarat Til-2 / RT 346', 'White Seeded', '85–90',
  'Gujarat, Rajasthan, Uttar Pradesh, Madhya Pradesh',
  '1.5–2 kg/acre',
  420, '2 kg pack',
  '₹/2 kg pack', 'Indicative certified estimate',
  '{"traits":"High yield, bold white seed"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'sesame'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Very sensitive to waterlogging; drain excess rain immediately.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचणे सहन होत नाही; निचरा चारी आवश्यक.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव के प्रति अत्यंत संवेदनशील; तुरंत निकास करें।'
FROM public.crop_knowledge WHERE slug = 'sesame'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Fine, level seedbed; mix seed with dry sand/ash for uniform sowing. Incorporate well-decomposed farmyard manure or compost (2 tonnes FYM/acre + Azotobacter + PSB). Ideal soil pH: 5.5–7.5.', 'बियाणे बारीक असल्याने जमिनीत वाळू/राख मिसळून समप्रमाणात पेरा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (२ टन शेणखत/एकर + अझोटोबॅक्टर + पीएसबी). आदर्श मातीचा सामू (pH): 5.5–7.5.', 'बारीक बीज होने से सूखी रेत मिलाकर समान बुवाई करें। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (2 टन गोबर खाद/एकड़ + एजोटोबैक्टर + PSB)। उपयुक्त मिट्टी का pH: 5.5–7.5।'
FROM public.crop_knowledge WHERE slug = 'sesame'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (1.5–2 kg/acre). Recommended varieties: Phule Til-1, AKT-64 / AKT-101, Gujarat Til-2 / RT 346. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (१.५–२ किलो/एकर). शिफारस केलेले वाण: Phule Til-1, AKT-64 / AKT-101, Gujarat Til-2 / RT 346. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (1.5–2 किग्रा/एकड़)। अनुशंसित किस्में: Phule Til-1, AKT-64 / AKT-101, Gujarat Til-2 / RT 346। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'sesame'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Treat with Trichoderma viride (4 g/kg) before sowing to prevent stem/root rot.', 'खोड व मूळकूज टाळण्यासाठी ट्रायकोडर्मा (४ ग्रॅम/किलो) बीजप्रक्रिया करा.', 'तना व जड़ सड़न से बचाव हेतु ट्राइकोडर्मा (4 ग्राम/किग्रा) से बीजोपचार करें।'
FROM public.crop_knowledge WHERE slug = 'sesame'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (June–July (Kharif); Feb–March (Summer))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during June–July (Kharif); Feb–March (Summer) at spacing 30 × 15 cm or 45 × 15 cm and depth 2–3 cm. Expected emergence in 4–6 days.', 'जून–जुलै (खरीप); फेब्रु–मार्च (उन्हाळी) मध्ये ३० × १५ सें.मी. किंवा ४५ × १५ सें.मी. अंतरावर आणि २–३ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 4–6 days.', 'जून–जुलाई (खरीफ); फरवरी–मार्च (गर्मी) में 30 × 15 सेमी या 45 × 15 सेमी की दूरी और 2–3 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 4–6 days।'
FROM public.crop_knowledge WHERE slug = 'sesame'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Low (300–400 mm; critical at branching & capsule formation). Preferred methods: Rainfed / Light Furrow / Sprinkler. Avoid both moisture stress during flowering and prolonged waterlogging.', 'कमी (३००–४०० मि.मी.; फांद्या व बोंडे भरताना पाणी गरजेचे). योग्य पद्धती: जिरायती / हलके सरी किंवा तुषार. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'कम (300–400 मिमी; शाखा व फली बनते समय जरूरी)। उपयुक्त विधियां: वर्षा आधारित / हल्की नाली या फव्वारा। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'sesame'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–44)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR basal guideline: ~16–20 kg N, 10 kg P2O5, 8 kg Sulphur per acre. Adjust per Soil Health Card. Key nutrients: Nitrogen, Phosphorus, Sulphur.', 'ICAR शिफारस: ~१६–२० किलो नत्र, १० किलो स्फुरद व ८ किलो गंधक प्रति एकर. महत्त्वाची पोषकद्रव्ये: नत्र, स्फुरद व गंधक.', 'ICAR दिशानिर्देश: ~16–20 किग्रा N, 10 किग्रा P2O5 व 8 किग्रा सल्फर/एकड़। प्रमुख पोषक तत्व: नाइट्रोजन, फास्फोरस व सल्फर।'
FROM public.crop_knowledge WHERE slug = 'sesame'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'sesame'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–76 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Phyllody (Mycoplasma), Phytophthora Blight / Stem Rot and Leaf Roller & Capsule Borer (Antigastra). Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. फायलोडी (हिरवा गुच्छ), करपा व खोडकूज आणि पाने गुंडाळणारी व बोंडे पोखरणारी अळी साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। फिलोडी (हरा गुच्छा रोग), झुलसा व तना सड़न तथा पत्ती लपेटक व फली छेदक की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'sesame'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 34–67',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'sesame'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 80–95',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Leaves turn yellow and drop; lower capsules turn yellow before bursting. Expected yield estimate: 2.5–4.5 quintals/acre.', 'पाने पिवळी पडून गळतात व खालची बोंडे पिवळी होतात (फुटण्यापूर्वी कापणी करा). अपेक्षित उत्पादन अंदाज: २.५–४.५ क्विंटल/एकर.', 'पत्तियां झड़ती हैं और निचली फलियां पीली पड़ते ही (फटने से पहले) कटाई करें। अनुमानित उपज: 2.5–4.5 क्विंटल/एकड़।'
FROM public.crop_knowledge WHERE slug = 'sesame'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Dry seed to <8% moisture and store in moisture-proof bags.', '८% पेक्षा कमी ओलाव्यावर हवाबंद साठवा.', '8% से कम नमी तक सुखाकर भंडारित करें।'
FROM public.crop_knowledge WHERE slug = 'sesame'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'cotton', 'Cotton', 'कापूस', 'कपास',
  'Gossypium hirsutum', 'cash_crops', 'Malvaceae',
  '/assets/crops/cotton.svg', ARRAY['Kharif']::TEXT[], ARRAY['Black Soil', 'Medium Black', 'Alluvial Soil']::TEXT[],
  5.8, 8.2, 'high',
  150, 185,
  ARRAY['kapus', 'kapas', 'bt cotton', 'gossypium', 'narma']::TEXT[], '{"shortDescription":{"en":"Major Kharif fibre & cash crop suited to deep black cotton soils (Regur) with warm sunny boll-opening weather.","mr":"काळ्या कसदार जमिनीतील प्रमुख खरीप नगदी पीक; बोंडे फुटताना कोरडे व उबदार हवामान उत्तम.","hi":"काली मिट्टी की प्रमुख खरीफ नकदी एवं रेशा फसल।"},"season":{"seasons":["Kharif"],"bestSowingMonths":{"en":"April–May (North irrigated); June–July (Central/South monsoon onset)","mr":"जून–पहिला आठवडा जुलै (पावसावर); मे (बागायती पूर्वहंगामी)","hi":"अप्रैल–मई (उत्तर भारत); जून–जुलाई (मध्य/दक्षिण भारत)"},"temperatureC":{"min":21,"max":35,"label":"21–35°C (frost-free)"},"climate":{"en":"Warm climate with 180+ frost-free days; dry weather during boll opening prevents lint staining.","mr":"उबदार व सूर्यप्रकाशित हवामान; बोंडे फुटताना कोरडे वातावरण आवश्यक.","hi":"गर्म जलवायु; टिंडे खुलते समय शुष्क मौसम जरूरी।"},"regionalVariations":{"en":"Vidarbha/Marathwada/Gujarat grow rainfed & irrigated Bt hybrids; Punjab/Haryana sow irrigated cotton in May.","mr":"विदर्भ, मराठवाडा व खानदेशात कापूस मुख्य नगदी पीक.","hi":"महाराष्ट्र, गुजरात, तेलंगाना, पंजाब व हरियाणा प्रमुख उत्पादक क्षेत्र हैं।"}},"soil":{"suitableTypes":["Black Soil","Medium Black","Alluvial Soil"],"suitableTypesLabel":{"en":"Deep to Medium Black Cotton Soil & Alluvial Soil","mr":"खोल ते मध्यम काळी कसदार जमीन","hi":"गहरी से मध्यम काली व जलोढ़ मिट्टी"},"phMin":5.8,"phMax":8.2,"soilPreparation":{"en":"Deep summer ploughing once in 3 years + 2 harrowings; ridge-furrow sowing helps drain monsoon excess and conserve dry-spell moisture.","mr":"३ वर्षांतून एकदा खोल नांगरट + सरी-वरंबा पद्धतीने लागवड.","hi":"गहरी जुताई के बाद मेड़-नाली बनाएं ताकि वर्षा जल संरक्षण व निकास दोनों हों।"},"drainage":{"en":"Good drainage essential; prolonged saturation causes reddening & square drop.","mr":"पाणी साचल्यास पाने लाल पडून पातेगळ होते; निचरा ठेवा.","hi":"जलभराव से पत्तियां लाल पड़ती हैं और कलियां गिरती हैं।"}},"seedInfo":{"quantityPerAcre":{"en":"900 g–1.35 kg/acre (2–3 packets of 450–475 g Bt hybrid)","mr":"२–३ पॅकेट प्रति एकर (९०० ग्रॅम–१.३५ किलो)","hi":"2–3 पैकेट प्रति एकड़ (900 ग्राम–1.35 किग्रा)"},"treatment":{"en":"Check factory seed dressing; supplement with Azotobacter/PSB/Trichoderma where untreated.","mr":"बियाणे प्रक्रिया केलेले नसल्यास केव्हीके सल्ल्याने ट्रायकोडर्मा व अझोटोबॅक्टर प्रक्रिया करा.","hi":"यदि बीज उपचारित न हो तो KVK सलाह से ट्राइकोडर्मा व एजोटोबैक्टर उपचार करें।"},"spacing":{"en":"90 × 60 cm or 120 × 45 cm (irrigated); 90 × 45 cm (rainfed)","mr":"९० × ६० सें.मी. किंवा १२० × ४५ सें.मी. (बागायती); ९० × ४५ सें.मी. (जिरायती)","hi":"90 × 60 सेमी (सिंचित); 90 × 45 सेमी (बारानी)"},"depth":{"en":"4–5 cm","mr":"४–५ सें.मी.","hi":"4–5 सेमी"},"germinationDays":{"min":5,"max":7,"label":"5–7 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":1700,"maxInrPerAcre":2700,"packNote":{"en":"Government MSP/ceiling price notified per 450 g/475 g BG-II packet (~₹864/packet; 2–3 packets/acre)","mr":"शासकीय दराने बीजी-२ पॅकेट (~₹८६४/पॅकेट; एकरी २–३ पॅकेट)","hi":"सरकारी निर्धारित दर अनुसार BG-II पैकेट (~₹864/पैकेट; 2–3 पैकेट/एकड़)"},"retailPrices":[{"variety":"BG-II Hybrid (Govt. Notified Ceiling)","packSize":"475 g packet (incl. refuge)","approxPriceInr":864,"unit":"₹/475 g packet","note":"Reference notified maximum retail cap"}]}},"waterAndFertilizer":{"waterLevel":"high","waterRequirementMm":"700–1000 mm","waterLabel":{"en":"Moderate-High (700–1,000 mm; critical at square formation, flowering & boll development)","mr":"मध्यम-जास्त (७००–१,००० मि.मी.; पाते, फुलोरा व बोंडे भरताना पाणी महत्त्वाचे)","hi":"मध्यम-अधिक (700–1,000 मिमी; कली, फूल व टिंडे बनते समय)"},"irrigationMethods":{"en":"Drip (best water & nutrient efficiency) / Alternate Furrow","mr":"ठिबक सिंचन (सर्वोत्तम) / आलटून-पालटून सरी","hi":"ड्रिप सिंचाई (सर्वोत्तम) / एकांतर नाली"},"fertilizerRecommendation":{"en":"ICAR-CICR irrigated hybrid guideline: ~48–60 kg N, 24 kg P2O5, 24 kg K2O/acre in split N doses (30, 60, 90 DAS). Rainfed: ~32 kg N, 16 kg P2O5, 16 kg K2O/acre. Adjust per Soil Health Card.","mr":"ICAR-CICR शिफारस: बागायती संकरित ~४८–६० किलो नत्र, २४ किलो स्फुरद, २४ किलो पालाश प्रति एकर (नत्र ३ हप्त्यांत). जिरायतीसाठी ३२:१६:१६ किलो.","hi":"ICAR-CICR दिशानिर्देश: सिंचित संकर ~48–60 किग्रा N, 24 किग्रा P2O5, 24 किग्रा K2O/एकड़ (N 3 किस्तों में)। बारानी: 32:16:16 किग्रा।"},"organicOptions":{"en":"4–5 tonnes FYM/acre + Green gram/Black gram intercrop + Azotobacter","mr":"४–५ टन शेणखत/एकर + मूग/उडीद आंतरपीक","hi":"4–5 टन गोबर खाद/एकड़ + मूंग/उड़द अंतर-फसल"},"importantNutrients":{"en":"Nitrogen, Phosphorus, Potassium, Magnesium (prevents leaf reddening), Boron","mr":"नत्र, स्फुरद, पालाश, मॅग्नेशियम (लाल्या टाळण्यासाठी) व बोरॉन","hi":"नाइट्रोजन, फास्फोरस, पोटाश, मैग्नीशियम व बोरॉन"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Leaf Reddening (Lalya) & Alternaria","mr":"लाल्या व पानांवरील करपा","hi":"पत्ती लाल होना व अल्टरनेरिया झुलसा"},"symptoms":{"en":"Leaves turn purplish-red due to Mg/N stress or waterlogging; necrotic spots.","mr":"पाने लालसर-जांभळी होतात व अकाली गळतात.","hi":"पत्तियां लाल-बैंगनी होकर समय से पहले झड़ती हैं।"},"prevention":{"en":"Maintain drainage and supplement Magnesium Sulphate + balanced NPK.","mr":"निचरा ठेवा व मॅग्नेशियम सल्फेटचा वापर करा.","hi":"जल निकास और मैग्नीशियम सल्फेट की पूर्ति करें।"},"management":{"en":"Foliar nutrition only after checking drainage & soil test; consult KVK for fungal blight.","mr":"केव्हीके सल्ल्याने अन्नद्रव्य व्यवस्थापन किंवा रोग नियंत्रण करा.","hi":"जल निकास जांचकर KVK सलाह लें।"}},{"name":{"en":"Bacterial Blight (Black Arm)","mr":"दह्या / करपा (जिवाणूजन्य)","hi":"जीवाणु झुलसा"},"symptoms":{"en":"Angular water-soaked leaf spots and black lesions on stems/bolls.","mr":"पानांवर कोनीय पाणीदार ठिपके व बोंडांवर काळे डाग.","hi":"पत्तियों पर कोणीय धब्बे व टिंडों पर काले निशान।"},"prevention":{"en":"Acid-delinted certified seed and crop rotation.","mr":"प्रमाणित बियाणे व पीक फेरपालट.","hi":"प्रमाणित बीज व फसल चक्र।"},"management":{"en":"Consult KVK for approved bactericide/copper management.","mr":"प्रादुर्भाव दिसताच केव्हीके सल्ला घ्या.","hi":"लक्षण दिखने पर KVK से सलाह लें।"}}],"pests":[{"name":{"en":"Pink Bollworm (Gulabi Bond Ali)","mr":"गुलाबी बोंड अळी","hi":"गुलाबी सुंडी (पिंक बॉलवर्म)"},"symptoms":{"en":"Rosette flowers and larvae boring inside green bolls, staining lint.","mr":"डोमकळी तयार होणे व बोंडांमधील सरकी-कापूस खराब होणे.","hi":"फूल बंद होना (रोसेट) और टिंडों के अंदर रुई खराब होना।"},"prevention":{"en":"Install 4–5 pheromone traps/acre from 45 DAS; DO NOT extend crop past Dec/Jan (no ratoon/farsa).","mr":"४५ दिवसांपासून कामगंध सापळे लावा; फरदड घेणे टाळा.","hi":"45 दिन से फेरोमोन ट्रैप लगाएं; फसल समय पर समाप्त करें।"},"management":{"en":"Destroy rosette flowers early and follow CICR/KVK ETL-based spray schedule.","mr":"डोमकळ्या तोडून नष्ट करा व केव्हीकेच्या मार्गदर्शनानुसार फवारणी करा.","hi":"रोसेट फूल नष्ट करें व CICR/KVK की समय-सारणी अपनाएं।"}},{"name":{"en":"Sucking Pests (Whitefly, Jassids, Thrips)","mr":"पांढरी माशी, तुडतुडे व फुलकिडे","hi":"सफेद मक्खी, हरा तेला व थ्रिप्स"},"symptoms":{"en":"Upward/downward leaf curling, yellowing, and sticky honeydew.","mr":"पाने वाकडी होणे, कडा पिवळ्या होणे व चिकटा.","hi":"पत्तियों का मुड़ना, पीलापन और चिपचिपा पदार्थ।"},"prevention":{"en":"Yellow/blue sticky traps (8/acre) and avoid early synthetic pyrethroids.","mr":"पिवळे/निळे चिकट सापळे लावा; सुरुवातीला कडक कीटकनाशके टाळा.","hi":"पीले/नीले चिपचिपे ट्रैप लगाएं।"},"management":{"en":"5% neem extract early; consult KVK when nymphs/leaf cross ETL.","mr":"५% निंबोळी अर्क वापरा; आर्थिक नुकसानाची पातळी ओलांडल्यास केव्हीके सल्ला घ्या.","hi":"5% नीम अर्क या ETL से ऊपर KVK सलाह लें।"}}]},"harvest":{"durationDays":{"min":150,"max":185,"label":"150–185 days"},"indicators":{"en":"Bolls burst cleanly showing dry, fluffy white lint; pick during dry morning hours after dew dries.","mr":"बोंडे पूर्ण उमलून पांढरा कापूस बाहेर येतो; दव सुकल्यावर वेचणी करा.","hi":"टिंडे पूरी तरह खुलकर सफेद रुई दिखने लगती है; ओस सूखने के बाद चुनाई करें।"},"expectedYieldPerAcre":{"en":"6–9 quintals/acre (rainfed); 10–15 quintals/acre (irrigated)","mr":"६–९ क्विंटल/एकर (जिरायती); १०–१५ क्विंटल (बागायती)","hi":"6–9 क्विंटल/एकड़ (बारानी); 10–15 क्विंटल (सिंचित)","minQuintal":6,"maxQuintal":15},"storageInstructions":{"en":"Dry kapas in shade/mild sun to <8% moisture and store in dry, ventilated rooms away from soil.","mr":"कापूस स्वच्छ कोरड्या खोलीत (<८% ओलावा) साठवा; कचरा वेगळा ठेवा.","hi":"कपास को <8% नमी तक सुखाकर साफ व हवादार स्थान पर रखें।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Gujarat","Telangana","Andhra Pradesh","Madhya Pradesh","Punjab","Haryana","Rajasthan","Karnataka"],"preferredIrrigation":["drip","rainfed","canal","borewell"],"minFarmSizeRecommendedAcres":1}}'::jsonb, 'ICAR-CICR Nagpur / PDKV Akola / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'BG-II Hybrids (State/ICAR Approved)', 'Bt Hybrid', '150–180',
  'Maharashtra, Gujarat, Telangana, Andhra Pradesh',
  '900 g–1.35 kg/acre (2–3 packets of 450–475 g Bt hybrid)',
  864, '475 g packet (incl. refuge)',
  '₹/475 g packet', 'Reference notified maximum retail cap',
  '{"traits":"Bollworm tolerance (always plant 20% refuge border)"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'cotton'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'PKV Rajat / AKH 081', 'Straight Desi/Hirsutum OPV', '145–160',
  'Maharashtra, Gujarat, Telangana, Andhra Pradesh',
  '900 g–1.35 kg/acre (2–3 packets of 450–475 g Bt hybrid)',
  864, '475 g packet (incl. refuge)',
  '₹/475 g packet', 'Reference notified maximum retail cap',
  '{"traits":"High-density planting (HDPS) rainfed option"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'cotton'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Phule Dhanwantari', 'Desi / Arboreum', '150–160',
  'Maharashtra, Gujarat, Telangana, Andhra Pradesh',
  '900 g–1.35 kg/acre (2–3 packets of 450–475 g Bt hybrid)',
  864, '475 g packet (incl. refuge)',
  '₹/475 g packet', 'Reference notified maximum retail cap',
  '{"traits":"Sucking-pest & drought tolerant"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'cotton'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Good drainage essential; prolonged saturation causes reddening & square drop.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचल्यास पाने लाल पडून पातेगळ होते; निचरा ठेवा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव से पत्तियां लाल पड़ती हैं और कलियां गिरती हैं।'
FROM public.crop_knowledge WHERE slug = 'cotton'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Deep summer ploughing once in 3 years + 2 harrowings; ridge-furrow sowing helps drain monsoon excess and conserve dry-spell moisture. Incorporate well-decomposed farmyard manure or compost (4–5 tonnes FYM/acre + Green gram/Black gram intercrop + Azotobacter). Ideal soil pH: 5.8–8.2.', '३ वर्षांतून एकदा खोल नांगरट + सरी-वरंबा पद्धतीने लागवड. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (४–५ टन शेणखत/एकर + मूग/उडीद आंतरपीक). आदर्श मातीचा सामू (pH): 5.8–8.2.', 'गहरी जुताई के बाद मेड़-नाली बनाएं ताकि वर्षा जल संरक्षण व निकास दोनों हों। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (4–5 टन गोबर खाद/एकड़ + मूंग/उड़द अंतर-फसल)। उपयुक्त मिट्टी का pH: 5.8–8.2।'
FROM public.crop_knowledge WHERE slug = 'cotton'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (900 g–1.35 kg/acre (2–3 packets of 450–475 g Bt hybrid)). Recommended varieties: BG-II Hybrids (State/ICAR Approved), PKV Rajat / AKH 081, Phule Dhanwantari. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (२–३ पॅकेट प्रति एकर (९०० ग्रॅम–१.३५ किलो)). शिफारस केलेले वाण: BG-II Hybrids (State/ICAR Approved), PKV Rajat / AKH 081, Phule Dhanwantari. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (2–3 पैकेट प्रति एकड़ (900 ग्राम–1.35 किग्रा))। अनुशंसित किस्में: BG-II Hybrids (State/ICAR Approved), PKV Rajat / AKH 081, Phule Dhanwantari। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'cotton'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Check factory seed dressing; supplement with Azotobacter/PSB/Trichoderma where untreated.', 'बियाणे प्रक्रिया केलेले नसल्यास केव्हीके सल्ल्याने ट्रायकोडर्मा व अझोटोबॅक्टर प्रक्रिया करा.', 'यदि बीज उपचारित न हो तो KVK सलाह से ट्राइकोडर्मा व एजोटोबैक्टर उपचार करें।'
FROM public.crop_knowledge WHERE slug = 'cotton'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (April–May (North irrigated); June–July (Central/South monsoon onset))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during April–May (North irrigated); June–July (Central/South monsoon onset) at spacing 90 × 60 cm or 120 × 45 cm (irrigated); 90 × 45 cm (rainfed) and depth 4–5 cm. Expected emergence in 5–7 days.', 'जून–पहिला आठवडा जुलै (पावसावर); मे (बागायती पूर्वहंगामी) मध्ये ९० × ६० सें.मी. किंवा १२० × ४५ सें.मी. (बागायती); ९० × ४५ सें.मी. (जिरायती) अंतरावर आणि ४–५ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 5–7 days.', 'अप्रैल–मई (उत्तर भारत); जून–जुलाई (मध्य/दक्षिण भारत) में 90 × 60 सेमी (सिंचित); 90 × 45 सेमी (बारानी) की दूरी और 4–5 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 5–7 days।'
FROM public.crop_knowledge WHERE slug = 'cotton'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Moderate-High (700–1,000 mm; critical at square formation, flowering & boll development). Preferred methods: Drip (best water & nutrient efficiency) / Alternate Furrow. Avoid both moisture stress during flowering and prolonged waterlogging.', 'मध्यम-जास्त (७००–१,००० मि.मी.; पाते, फुलोरा व बोंडे भरताना पाणी महत्त्वाचे). योग्य पद्धती: ठिबक सिंचन (सर्वोत्तम) / आलटून-पालटून सरी. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'मध्यम-अधिक (700–1,000 मिमी; कली, फूल व टिंडे बनते समय)। उपयुक्त विधियां: ड्रिप सिंचाई (सर्वोत्तम) / एकांतर नाली। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'cotton'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–83)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR-CICR irrigated hybrid guideline: ~48–60 kg N, 24 kg P2O5, 24 kg K2O/acre in split N doses (30, 60, 90 DAS). Rainfed: ~32 kg N, 16 kg P2O5, 16 kg K2O/acre. Adjust per Soil Health Card. Key nutrients: Nitrogen, Phosphorus, Potassium, Magnesium (prevents leaf reddening), Boron.', 'ICAR-CICR शिफारस: बागायती संकरित ~४८–६० किलो नत्र, २४ किलो स्फुरद, २४ किलो पालाश प्रति एकर (नत्र ३ हप्त्यांत). जिरायतीसाठी ३२:१६:१६ किलो. महत्त्वाची पोषकद्रव्ये: नत्र, स्फुरद, पालाश, मॅग्नेशियम (लाल्या टाळण्यासाठी) व बोरॉन.', 'ICAR-CICR दिशानिर्देश: सिंचित संकर ~48–60 किग्रा N, 24 किग्रा P2O5, 24 किग्रा K2O/एकड़ (N 3 किस्तों में)। बारानी: 32:16:16 किग्रा। प्रमुख पोषक तत्व: नाइट्रोजन, फास्फोरस, पोटाश, मैग्नीशियम व बोरॉन।'
FROM public.crop_knowledge WHERE slug = 'cotton'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'cotton'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–148 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Leaf Reddening (Lalya) & Alternaria, Bacterial Blight (Black Arm) and Pink Bollworm (Gulabi Bond Ali), Sucking Pests (Whitefly, Jassids, Thrips). Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. लाल्या व पानांवरील करपा, दह्या / करपा (जिवाणूजन्य) आणि गुलाबी बोंड अळी, पांढरी माशी, तुडतुडे व फुलकिडे साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। पत्ती लाल होना व अल्टरनेरिया झुलसा, जीवाणु झुलसा तथा गुलाबी सुंडी (पिंक बॉलवर्म), सफेद मक्खी, हरा तेला व थ्रिप्स की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'cotton'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 63–130',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'cotton'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 150–185',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Bolls burst cleanly showing dry, fluffy white lint; pick during dry morning hours after dew dries. Expected yield estimate: 6–9 quintals/acre (rainfed); 10–15 quintals/acre (irrigated).', 'बोंडे पूर्ण उमलून पांढरा कापूस बाहेर येतो; दव सुकल्यावर वेचणी करा. अपेक्षित उत्पादन अंदाज: ६–९ क्विंटल/एकर (जिरायती); १०–१५ क्विंटल (बागायती).', 'टिंडे पूरी तरह खुलकर सफेद रुई दिखने लगती है; ओस सूखने के बाद चुनाई करें। अनुमानित उपज: 6–9 क्विंटल/एकड़ (बारानी); 10–15 क्विंटल (सिंचित)।'
FROM public.crop_knowledge WHERE slug = 'cotton'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Dry kapas in shade/mild sun to <8% moisture and store in dry, ventilated rooms away from soil.', 'कापूस स्वच्छ कोरड्या खोलीत (<८% ओलावा) साठवा; कचरा वेगळा ठेवा.', 'कपास को <8% नमी तक सुखाकर साफ व हवादार स्थान पर रखें।'
FROM public.crop_knowledge WHERE slug = 'cotton'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'sugarcane', 'Sugarcane', 'ऊस', 'गन्ना',
  'Saccharum officinarum', 'cash_crops', 'Poaceae',
  '/assets/crops/sugarcane.svg', ARRAY['Year-round']::TEXT[], ARRAY['Black Soil', 'Medium Black', 'Alluvial Soil', 'Clay Loam']::TEXT[],
  6.5, 7.8, 'very_high',
  300, 450,
  ARRAY['oos', 'ganna', 'co 86032', 'saccharum', 'adsali', 'suru']::TEXT[], '{"shortDescription":{"en":"Long-duration (12–18 months) high-biomass irrigated cash crop cultivated from healthy two/three-budded setts.","mr":"१२ ते १८ महिन्यांचे बागायती प्रमुख नगदी पीक; निरोगी बेणे (कांड्या) किंवा रोपांद्वारे लागवड.","hi":"12–18 महीने की सिंचित नकदी फसल, जो स्वस्थ गन्ना टुकड़ों या पौध से लगाई जाती है।"},"season":{"seasons":["Year-round"],"bestSowingMonths":{"en":"July–Aug (Adsali); Oct–Nov (Pre-seasonal); Jan–Feb (Suru)","mr":"जुलै–ऑगस्ट (आडसाली); ऑक्टो–नोव्हें (पूर्वहंगामी); जाने–फेब्रु (सुरू)","hi":"जुलाई–अगस्त (अड़साली); अक्तूबर–नवंबर (शरद); जनवरी–फरवरी (बसंत)"},"temperatureC":{"min":20,"max":35,"label":"20–35°C"},"climate":{"en":"Warm tropical climate with high sunshine during growth and cool dry weather at ripening for higher sugar recovery.","mr":"वाढीसाठी उबदार-दमट हवामान तर पक्वतेत थंड-कोरडे हवामान साखर उताऱ्यासाठी उत्तम.","hi":"बढ़वार के लिए गर्म-आर्द्र व पकते समय ठंडा-शुष्क मौसम चीनी परता के लिए उत्तम।"},"regionalVariations":{"en":"Maharashtra/Karnataka plant Suru, Pre-seasonal, and Adsali; UP/Bihar plant Autumn & Spring cane.","mr":"पश्चिम महाराष्ट्र व कोल्हापूर-पुणे पट्ट्यात सुरू, पूर्वहंगामी व आडसाली लागवड.","hi":"महाराष्ट्र व कर्नाटक में शुरू/अड़साली; यूपी व बिहार में शरद व बसंत गन्ना।"}},"soil":{"suitableTypes":["Black Soil","Medium Black","Alluvial Soil","Clay Loam"],"suitableTypesLabel":{"en":"Deep, fertile, well-drained Medium Black & Alluvial Soils","mr":"खोल, सुपीक व उत्तम निचऱ्याची मध्यम काळी किंवा गाळाची जमीन","hi":"गहरी, उपजाऊ व अच्छी जल निकास वाली दोमट व काली मिट्टी"},"phMin":6.5,"phMax":7.8,"soilPreparation":{"en":"Subsoiling/deep ploughing (25–30 cm) + 2 harrowings; open deep ridges & furrows at 100–120 cm (or 150 cm paired-row for drip).","mr":"खोल नांगरट (सबसॉयलरसह) करून ४ ते ५ फूट (१२०–१५० सें.मी.) अंतरावर सऱ्या पाडा.","hi":"गहरी जुताई कर 120–150 सेमी दूरी पर गहरी नालियां (पट्टा विधि) तैयार करें।"},"drainage":{"en":"Proper subsurface/surface drainage is critical to prevent salinity build-up and root rot.","mr":"क्षारपड जमीन टाळण्यासाठी निचरा प्रणाली अत्यंत गरजेची.","hi":"लवणीयता और जड़ सड़न से बचने हेतु उचित जल निकास अनिवार्य है।"}},"seedInfo":{"quantityPerAcre":{"en":"10,000–12,000 two-budded setts/acre (~3–3.5 tonnes seed cane) or 5,500–6,000 single-eye seedlings","mr":"१०,०००–१२,००० दोन डोळ्यांची टिपरी (~३–३.५ टन बेणे) किंवा ५,५००–६,००० रोपे/एकर","hi":"10,000–12,000 दो-आंख के टुकड़े (~3–3.5 टन/एकड़) या 5,500–6,000 पौध"},"treatment":{"en":"Use 9–10 month old disease-free nursery seed cane. Treat setts per VSI/KVK protocol (bio-slurry with Acetobacter + PSB after fungicide dip).","mr":"९–१० महिन्यांचे निरोगी बेणे निवडा; केव्हीके/VSI शिफारसीप्रमाणे बीजप्रक्रिया व ॲसिटोबॅक्टर/पीएसबी प्रक्रिया करा.","hi":"9–10 माह पुरानी रोगमुक्त नर्सरी से बीज लें; KVK/VSI सलाह अनुसार बीजोपचार व एसीटोबैक्टर करें।"},"spacing":{"en":"120 cm × 30 cm or 150 cm paired-row × 45 cm (seedlings)","mr":"१२० सें.मी. (४ फूट) किंवा १५० सें.मी. (५ फूट) पट्टा पद्धत","hi":"120–150 सेमी पट्टा/कतार अंतर"},"depth":{"en":"5–8 cm in furrow","mr":"५–८ सें.मी. सरीत","hi":"5–8 सेमी नाली में"},"germinationDays":{"min":14,"max":25,"label":"14–25 days (setts)"},"seedCostEstimate":{"available":true,"minInrPerAcre":10000,"maxInrPerAcre":18000,"packNote":{"en":"Indicative nursery seed cane ~₹3,200–4,500/tonne (3.5 t/acre) or single-bud seedlings ~₹2.0–3.0/plant","mr":"अंदाजे बेणे खर्च ~₹३,२००–४,५००/टन किंवा रोप ~₹२–३/रोप","hi":"अनुमानित बीज गन्ना ~₹3,200–4,500/टन या पौध ~₹2–3/पौधा"},"retailPrices":[{"variety":"Co 86032 / CoM 0265 Seedlings","packSize":"Per seedling (nursery)","approxPriceInr":2.5,"unit":"₹/seedling","note":"Indicative shade-net nursery rate"}]}},"waterAndFertilizer":{"waterLevel":"very_high","waterRequirementMm":"1800–2400 mm","waterLabel":{"en":"Very High (1,800–2,400 mm across 12–14 months; drip irrigation saves 40–50% water)","mr":"खूप जास्त (१,८००–२,४०० मि.मी.; ठिबक सिंचनाने ४०–५०% पाणी वाचते)","hi":"बहुत अधिक (1,800–2,400 मिमी; ड्रिप सिंचाई से 40–50% जल बचत)"},"irrigationMethods":{"en":"Subsurface/Surface Drip (strongly recommended) / Furrow","mr":"ठिबक सिंचन (अत्यंत उपयुक्त) / सरी सिंचन","hi":"ड्रिप सिंचाई (सर्वोत्तम) / नाली सिंचाई"},"fertilizerRecommendation":{"en":"VSI/MPKV Suru guideline: ~100 kg N, 45 kg P2O5, 45 kg K2O per acre in 4 splits up to earthing-up (120–150 DAP). Adjust per Soil Health Card.","mr":"VSI/MPKV सुरू ऊस शिफारस: ~१०० किलो नत्र, ४५ किलो स्फुरद, ४५ किलो पालाश प्रति एकर (४ हप्त्यांत मोठ्या बांधणीपर्यंत). माती परीक्षणानुसार वापरा.","hi":"VSI/ICAR दिशानिर्देश: ~100 किग्रा N, 45 किग्रा P2O5, 45 किग्रा K2O/एकड़ (मिट्टी चढ़ाने तक 4 किस्तों में)।"},"organicOptions":{"en":"8–10 tonnes FYM/compost/pressmud + Green manure (Sunhemp) + Acetobacter + PSB","mr":"८–१० टन शेणखत/प्रेसमड + ताग हिरवळीचे खत + ॲसिटोबॅक्टर","hi":"8–10 टन गोबर खाद/प्रेसमड + हरी खाद + एसीटोबैक्टर"},"importantNutrients":{"en":"Nitrogen, Phosphorus, Potassium, Sulphur, Iron, Zinc, Silicon","mr":"नत्र, स्फुरद, पालाश, गंधक, लोह, झिंक","hi":"नाइट्रोजन, फास्फोरस, पोटाश, सल्फर, आयरन व जिंक"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Red Rot & Whip Smut","mr":"लाल कूज व चाबूक काणी","hi":"लाल सड़न (रेड रॉट) व कंडुआ"},"symptoms":{"en":"Reddened internal pith with white cross-bands (alcohol odor) or black whip-like shoot.","mr":"ऊस चिरल्यास आत लालसर गाभा व पांढरे पट्टे किंवा काळा चाबूक.","hi":"गन्ना चीरने पर सफेद धारी के साथ लाल गूदा या काला चाबुक।"},"prevention":{"en":"Hot-water/moist-air treated nursery seed and resistant varieties (Co 86032).","mr":"रोगमुक्त रोपवाटिकेतील बेणे व पीक फेरपालट.","hi":"रोगमुक्त नर्सरी बीज व फसल चक्र।"},"management":{"en":"Uproot and burn affected clumps immediately; avoid ratooning infected fields.","mr":"रोगग्रस्त बेटे तात्काळ उपटून नष्ट करा; खोडवा ठेवू नका.","hi":"प्रभावित थान तुरंत उखाड़कर नष्ट करें; पेड़ी न रखें।"}},{"name":{"en":"Pokkah Boeng","mr":"पोक्का बोईंग","hi":"पोक्का बोइंग"},"symptoms":{"en":"Chlorotic twisted top leaves and knife-cut lesions on upper stalk.","mr":"शेंड्याची पाने पिवळी पडून गुंडाळली जातात.","hi":"ऊपरी पत्तियां पीली होकर मुड़ जाती हैं।"},"prevention":{"en":"Avoid excess nitrogen during monsoon.","mr":"पावसाळ्यात अतिरिक्त नत्र देऊ नका.","hi":"मानसून में अधिक नाइट्रोजन न दें।"},"management":{"en":"Consult VSI/KVK for recommended fungicide if spindle rots.","mr":"शेंडा कुजत असल्यास VSI/केव्हीके सल्ला घ्या.","hi":"शीर्ष सड़न होने पर VSI/KVK परामर्श लें।"}}],"pests":[{"name":{"en":"Early Shoot Borer & Internode Borer","mr":"खोडकीड व कांडी कीड","hi":"अगेती तना छेदक व पोरी छेदक"},"symptoms":{"en":"Dead hearts in young shoots (1–3 months) or bored holes in internodes.","mr":"लहान पिकात गाभा वाळणे किंवा कांड्यांवर छिद्रे.","hi":"नए पौधों का गोभ सूखना या गन्ने की पोरियों में छेद।"},"prevention":{"en":"Trash mulching in furrows, light earthing-up at 45 DAP, pheromone traps.","mr":"पाचटाचे आच्छादन, ४५ दिवसांनी भर लावणे व कामगंध सापळे.","hi":"पत्ती मल्चिंग, 45 दिन पर मिट्टी चढ़ाना व फेरोमोन ट्रैप।"},"management":{"en":"Release Trichogramma chilonis cards at 15-day intervals or consult KVK.","mr":"ट्रायकोकार्ड सोडा किंवा केव्हीके सल्ला घ्या.","hi":"ट्राइकोग्रामा कार्ड लगाएं या KVK सलाह लें।"}},{"name":{"en":"Woolly Aphid & Whitefly","mr":"लोकरी मावा व पांढरी माशी","hi":"ऊनी माहू व सफेद मक्खी"},"symptoms":{"en":"White waxy aphid colonies on leaf undersides with black sooty mold.","mr":"पानांच्या खाली पांढरा लोकरीसारखा मावा व काळी बुरशी.","hi":"पत्तियों के नीचे सफेद रूई जैसा माहू और काली फफूंद।"},"prevention":{"en":"Paired-row planting for airflow; avoid excessive water/N.","mr":"पट्टा पद्धतीने लागवड व संतुलित पाणी-खते.","hi":"पट्टा बुवाई व संतुलित सिंचाई/उर्वरक।"},"management":{"en":"Conserve/release Dipha aphidivora or Micromus predators; consult KVK.","mr":"डिफा अळी व मायक्रोमस मित्र कीटक सोडा; केव्हीके मार्गदर्शन घ्या.","hi":"मित्र कीट (डिफा/माइक्रोमस) छोड़ें व KVK सलाह लें।"}}]},"harvest":{"durationDays":{"min":300,"max":450,"label":"300–450 days (10–15 months; Adsali up to 18 months)"},"indicators":{"en":"Brix reading >18–20%, metallic sound on tapping, drying lower leaves.","mr":"ब्रिक्स रिडिंग १८–२०% पेक्षा जास्त व ऊस वाजवल्यास खणखणीत आवाज.","hi":"ब्रिक्स रीडिंग 18–20% से ऊपर, निचली पत्तियां सूखना व ठोकने पर धातु जैसी आवाज।"},"expectedYieldPerAcre":{"en":"40–60 tonnes/acre (Suru); 55–75 tonnes/acre (Pre-seasonal/Adsali)","mr":"४०–६० टन/एकर (सुरू); ५५–७५ टन (पूर्वहंगामी/आडसाली)","hi":"40–60 टन/एकड़ (शुरू); 55–75 टन (अड़साली/शरद)","minQuintal":400,"maxQuintal":750},"storageInstructions":{"en":"Supply to sugar mill within 24–48 hours of cutting to prevent sucrose inversion loss.","mr":"तोडणीनंतर २४–४८ तासांत साखर कारखान्यास पाठवा.","hi":"कटाई के 24–48 घंटे के भीतर मिल भेजें ताकि चीनी परता न घटे।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Uttar Pradesh","Karnataka","Tamil Nadu","Gujarat","Bihar","Andhra Pradesh","Punjab","Haryana"],"preferredIrrigation":["drip","canal","borewell"],"minFarmSizeRecommendedAcres":1}}'::jsonb, 'VSI Pune / ICAR-SBI Coimbatore / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Co 86032 (Nira)', 'Mid-Late High Recovery', '360–420',
  'Maharashtra, Uttar Pradesh, Karnataka, Tamil Nadu',
  '10,000–12,000 two-budded setts/acre (~3–3.5 tonnes seed cane) or 5,500–6,000 single-eye seedlings',
  2.5, 'Per seedling (nursery)',
  '₹/seedling', 'Indicative shade-net nursery rate',
  '{"traits":"Benchmark high sugar & tonnage variety"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'sugarcane'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'CoM 0265 (Phule 265)', 'Salinity/Drought Tolerant', '360–420',
  'Maharashtra, Uttar Pradesh, Karnataka, Tamil Nadu',
  '10,000–12,000 two-budded setts/acre (~3–3.5 tonnes seed cane) or 5,500–6,000 single-eye seedlings',
  2.5, 'Per seedling (nursery)',
  '₹/seedling', 'Indicative shade-net nursery rate',
  '{"traits":"High cane tonnage for Maharashtra"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'sugarcane'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Co 0238 / Co 11015', 'Early High Sugar', '300–340',
  'Maharashtra, Uttar Pradesh, Karnataka, Tamil Nadu',
  '10,000–12,000 two-budded setts/acre (~3–3.5 tonnes seed cane) or 5,500–6,000 single-eye seedlings',
  2.5, 'Per seedling (nursery)',
  '₹/seedling', 'Indicative shade-net nursery rate',
  '{"traits":"Popular high-recovery varieties"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'sugarcane'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Proper subsurface/surface drainage is critical to prevent salinity build-up and root rot.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. क्षारपड जमीन टाळण्यासाठी निचरा प्रणाली अत्यंत गरजेची.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। लवणीयता और जड़ सड़न से बचने हेतु उचित जल निकास अनिवार्य है।'
FROM public.crop_knowledge WHERE slug = 'sugarcane'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Subsoiling/deep ploughing (25–30 cm) + 2 harrowings; open deep ridges & furrows at 100–120 cm (or 150 cm paired-row for drip). Incorporate well-decomposed farmyard manure or compost (8–10 tonnes FYM/compost/pressmud + Green manure (Sunhemp) + Acetobacter + PSB). Ideal soil pH: 6.5–7.8.', 'खोल नांगरट (सबसॉयलरसह) करून ४ ते ५ फूट (१२०–१५० सें.मी.) अंतरावर सऱ्या पाडा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (८–१० टन शेणखत/प्रेसमड + ताग हिरवळीचे खत + ॲसिटोबॅक्टर). आदर्श मातीचा सामू (pH): 6.5–7.8.', 'गहरी जुताई कर 120–150 सेमी दूरी पर गहरी नालियां (पट्टा विधि) तैयार करें। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (8–10 टन गोबर खाद/प्रेसमड + हरी खाद + एसीटोबैक्टर)। उपयुक्त मिट्टी का pH: 6.5–7.8।'
FROM public.crop_knowledge WHERE slug = 'sugarcane'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (10,000–12,000 two-budded setts/acre (~3–3.5 tonnes seed cane) or 5,500–6,000 single-eye seedlings). Recommended varieties: Co 86032 (Nira), CoM 0265 (Phule 265), Co 0238 / Co 11015. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (१०,०००–१२,००० दोन डोळ्यांची टिपरी (~३–३.५ टन बेणे) किंवा ५,५००–६,००० रोपे/एकर). शिफारस केलेले वाण: Co 86032 (Nira), CoM 0265 (Phule 265), Co 0238 / Co 11015. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (10,000–12,000 दो-आंख के टुकड़े (~3–3.5 टन/एकड़) या 5,500–6,000 पौध)। अनुशंसित किस्में: Co 86032 (Nira), CoM 0265 (Phule 265), Co 0238 / Co 11015। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'sugarcane'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Use 9–10 month old disease-free nursery seed cane. Treat setts per VSI/KVK protocol (bio-slurry with Acetobacter + PSB after fungicide dip).', '९–१० महिन्यांचे निरोगी बेणे निवडा; केव्हीके/VSI शिफारसीप्रमाणे बीजप्रक्रिया व ॲसिटोबॅक्टर/पीएसबी प्रक्रिया करा.', '9–10 माह पुरानी रोगमुक्त नर्सरी से बीज लें; KVK/VSI सलाह अनुसार बीजोपचार व एसीटोबैक्टर करें।'
FROM public.crop_knowledge WHERE slug = 'sugarcane'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (July–Aug (Adsali); Oct–Nov (Pre-seasonal); Jan–Feb (Suru))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during July–Aug (Adsali); Oct–Nov (Pre-seasonal); Jan–Feb (Suru) at spacing 120 cm × 30 cm or 150 cm paired-row × 45 cm (seedlings) and depth 5–8 cm in furrow. Expected emergence in 14–25 days (setts).', 'जुलै–ऑगस्ट (आडसाली); ऑक्टो–नोव्हें (पूर्वहंगामी); जाने–फेब्रु (सुरू) मध्ये १२० सें.मी. (४ फूट) किंवा १५० सें.मी. (५ फूट) पट्टा पद्धत अंतरावर आणि ५–८ सें.मी. सरीत खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 14–25 days (setts).', 'जुलाई–अगस्त (अड़साली); अक्तूबर–नवंबर (शरद); जनवरी–फरवरी (बसंत) में 120–150 सेमी पट्टा/कतार अंतर की दूरी और 5–8 सेमी नाली में गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 14–25 days (setts)।'
FROM public.crop_knowledge WHERE slug = 'sugarcane'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Very High (1,800–2,400 mm across 12–14 months; drip irrigation saves 40–50% water). Preferred methods: Subsurface/Surface Drip (strongly recommended) / Furrow. Avoid both moisture stress during flowering and prolonged waterlogging.', 'खूप जास्त (१,८००–२,४०० मि.मी.; ठिबक सिंचनाने ४०–५०% पाणी वाचते). योग्य पद्धती: ठिबक सिंचन (अत्यंत उपयुक्त) / सरी सिंचन. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'बहुत अधिक (1,800–2,400 मिमी; ड्रिप सिंचाई से 40–50% जल बचत)। उपयुक्त विधियां: ड्रिप सिंचाई (सर्वोत्तम) / नाली सिंचाई। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'sugarcane'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–165)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'VSI/MPKV Suru guideline: ~100 kg N, 45 kg P2O5, 45 kg K2O per acre in 4 splits up to earthing-up (120–150 DAP). Adjust per Soil Health Card. Key nutrients: Nitrogen, Phosphorus, Potassium, Sulphur, Iron, Zinc, Silicon.', 'VSI/MPKV सुरू ऊस शिफारस: ~१०० किलो नत्र, ४५ किलो स्फुरद, ४५ किलो पालाश प्रति एकर (४ हप्त्यांत मोठ्या बांधणीपर्यंत). माती परीक्षणानुसार वापरा. महत्त्वाची पोषकद्रव्ये: नत्र, स्फुरद, पालाश, गंधक, लोह, झिंक.', 'VSI/ICAR दिशानिर्देश: ~100 किग्रा N, 45 किग्रा P2O5, 45 किग्रा K2O/एकड़ (मिट्टी चढ़ाने तक 4 किस्तों में)। प्रमुख पोषक तत्व: नाइट्रोजन, फास्फोरस, पोटाश, सल्फर, आयरन व जिंक।'
FROM public.crop_knowledge WHERE slug = 'sugarcane'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'sugarcane'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–360 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Red Rot & Whip Smut, Pokkah Boeng and Early Shoot Borer & Internode Borer, Woolly Aphid & Whitefly. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. लाल कूज व चाबूक काणी, पोक्का बोईंग आणि खोडकीड व कांडी कीड, लोकरी मावा व पांढरी माशी साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। लाल सड़न (रेड रॉट) व कंडुआ, पोक्का बोइंग तथा अगेती तना छेदक व पोरी छेदक, ऊनी माहू व सफेद मक्खी की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'sugarcane'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 126–315',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'sugarcane'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 300–450',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Brix reading >18–20%, metallic sound on tapping, drying lower leaves. Expected yield estimate: 40–60 tonnes/acre (Suru); 55–75 tonnes/acre (Pre-seasonal/Adsali).', 'ब्रिक्स रिडिंग १८–२०% पेक्षा जास्त व ऊस वाजवल्यास खणखणीत आवाज. अपेक्षित उत्पादन अंदाज: ४०–६० टन/एकर (सुरू); ५५–७५ टन (पूर्वहंगामी/आडसाली).', 'ब्रिक्स रीडिंग 18–20% से ऊपर, निचली पत्तियां सूखना व ठोकने पर धातु जैसी आवाज। अनुमानित उपज: 40–60 टन/एकड़ (शुरू); 55–75 टन (अड़साली/शरद)।'
FROM public.crop_knowledge WHERE slug = 'sugarcane'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Supply to sugar mill within 24–48 hours of cutting to prevent sucrose inversion loss.', 'तोडणीनंतर २४–४८ तासांत साखर कारखान्यास पाठवा.', 'कटाई के 24–48 घंटे के भीतर मिल भेजें ताकि चीनी परता न घटे।'
FROM public.crop_knowledge WHERE slug = 'sugarcane'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'tomato', 'Tomato', 'टोमॅटो', 'टमाटर',
  'Solanum lycopersicum', 'vegetables', 'Solanaceae',
  '/assets/crops/tomato.svg', ARRAY['Kharif', 'Rabi', 'Zaid']::TEXT[], ARRAY['Black Soil', 'Medium Black', 'Red Soil', 'Sandy Loam', 'Alluvial Soil']::TEXT[],
  6, 7, 'high',
  110, 145,
  ARRAY['tamatar', 'solanum lycopersicum', 'arka rakshak', 'pusa ruby']::TEXT[], '{"shortDescription":{"en":"High-value year-round vegetable crop grown from transplanted seedlings with staking and drip fertigation.","mr":"तिन्ही हंगामात रोपवाटिकेद्वारे लागवड करता येणारे प्रमुख भाजीपाला पीक.","hi":"तीनों मौसमों में नर्सरी पौध से उगाई जाने वाली प्रमुख सब्जी फसल।"},"season":{"seasons":["Kharif","Rabi","Zaid"],"bestSowingMonths":{"en":"June–July (Kharif); Oct–Nov (Rabi); Jan–Feb (Summer)","mr":"जून–जुलै (खरीप); ऑक्टो–नोव्हें (रब्बी); जाने–फेब्रु (उन्हाळी)","hi":"जून–जुलाई (खरीफ); अक्तूबर–नवंबर (रबी); जनवरी–फरवरी (गर्मी)"},"temperatureC":{"min":18,"max":30,"label":"18–30°C (night >13°C for fruit set)"},"climate":{"en":"Moderate warm climate; extreme >38°C or <10°C causes blossom drop and poor fruit coloring.","mr":"समशीतोष्ण उबदार हवामान; ३८°C पेक्षा जास्त उष्णतेत फुलगळ होते.","hi":"सौम्य गर्म मौसम; >38°C तापमान में फूल झड़ते हैं।"},"regionalVariations":{"en":"Nashik/Pune/Satara (MH) & Kolar (KA) grow staggered Kharif-Rabi crops; North plains focus on Oct–Feb.","mr":"नाशिक, पुणे, सातारा व नगर पट्ट्यात तिन्ही हंगामात लागवड.","hi":"महाराष्ट्र व कर्नाटक में लगभग साल भर; उत्तर भारत में अक्तूबर–फरवरी प्रमुख।"}},"soil":{"suitableTypes":["Black Soil","Medium Black","Red Soil","Sandy Loam","Alluvial Soil"],"suitableTypesLabel":{"en":"Well-drained Sandy Loam to Medium Black Soils rich in organic matter","mr":"सेंद्रिय कर्बयुक्त व उत्तम निचऱ्याची मध्यम काळी ते पोयट्याची जमीन","hi":"जैविक खाद युक्त, अच्छी जल निकास वाली दोमट व मध्यम काली मिट्टी"},"phMin":6,"phMax":7,"soilPreparation":{"en":"Prepare raised beds (90–120 cm wide, 20–25 cm high) with plastic silver-black mulch and drip laterals.","mr":"९०–१२० सें.मी. रुंद गादीवाफे (बेड) तयार करून ठिबक व मल्चिंग पेपर अंथरा.","hi":"90–120 सेमी चौड़ी उठी हुई क्यारियां बनाकर ड्रिप व मल्चिंग बिछाएं।"},"drainage":{"en":"Highly sensitive to waterlogging and bacterial wilt in wet compacted soils.","mr":"पाणी साचल्यास मर रोग व बुरशीजन्य रोग वाढतात; निचरा ठेवा.","hi":"जलभराव से उकठा रोग तेजी से फैलता है; जल निकास अनिवार्य है।"}},"seedInfo":{"quantityPerAcre":{"en":"50–75 g/acre (F1 hybrids via protray nursery); 120–150 g/acre (OPV)","mr":"५०–७५ ग्रॅम/एकर (संकरित प्रो-ट्रे रोपे); १२०–१५० ग्रॅम (सुधारित)","hi":"50–75 ग्राम/एकड़ (संकर प्रो-ट्रे नर्सरी); 120–150 ग्राम (उन्नत)"},"treatment":{"en":"Use coco-peat protray nursery with Trichoderma-enriched media; cover nursery with 40-mesh insect net against whiteflies.","mr":"प्रो-ट्रे रोपवाटिकेत ट्रायकोडर्मा वापरा व पांढऱ्या माशीपासून बचावासाठी ४०-मेश नायलॉन जाळी लावा.","hi":"प्रो-ट्रे नर्सरी में ट्राइकोडर्मा मिलाएं और सफेद मक्खी से बचाव हेतु 40-मेश कीट जाली लगाएं।"},"spacing":{"en":"90–120 cm × 45–60 cm (transplant 25–28 day seedlings)","mr":"९०–१२० × ४५–६० सें.मी. (२५–२८ दिवसांची रोपे)","hi":"90–120 × 45–60 सेमी (25–28 दिन के पौधे)"},"depth":{"en":"1 cm in nursery; transplant up to collar","mr":"रोपवाटिकेत १ सें.मी.; बेडवर मुळांपर्यंत रोप लावा","hi":"नर्सरी में 1 सेमी; क्यारी में जड़ क्षेत्र तक रोपाई"},"germinationDays":{"min":5,"max":7,"label":"5–7 days (nursery); transplant at 25–28 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":2500,"maxInrPerAcre":6500,"packNote":{"en":"Indicative F1 hybrid seed ~₹450–900 per 10 g pouch (5–7 pouches/acre) or ~₹1.5–2.5/protray seedling","mr":"अंदाजे संकरित बियाणे ~₹४५०–९०० प्रति १० ग्रॅम पाकीट किंवा रोप ~₹१.५–२.५/रोप","hi":"अनुमानित संकर बीज ~₹450–900 प्रति 10 ग्राम पैकेट या पौध ~₹1.5–2.5/पौधा"},"retailPrices":[{"variety":"Arka Rakshak / F1 Hybrid","packSize":"10 g packet (~2,500–3,000 seeds)","approxPriceInr":650,"unit":"₹/10 g pack","note":"Indicative retail seed range"},{"variety":"Ready Protray Seedlings","packSize":"Per seedling (~5,000/acre)","approxPriceInr":1.75,"unit":"₹/seedling","note":"Indicative shade-net nursery rate"}]}},"waterAndFertilizer":{"waterLevel":"high","waterRequirementMm":"600–800 mm","waterLabel":{"en":"Moderate-High (600–800 mm; uniform drip moisture prevents fruit cracking & blossom-end rot)","mr":"मध्यम-जास्त (६००–८०० मि.मी.; ठिबकने समतोल ओलावा दिल्यास फळे तडकणे टळते)","hi":"मध्यम-अधिक (600–800 मिमी; समान नमी से फल फटना रुकता है)"},"irrigationMethods":{"en":"Drip irrigation + Plastic Mulch (recommended) / Furrow","mr":"ठिबक सिंचन + मल्चिंग पेपर (सर्वोत्तम)","hi":"ड्रिप सिंचाई + मल्चिंग (सर्वोत्तम)"},"fertilizerRecommendation":{"en":"ICAR-IIHR hybrid guideline: ~80–100 kg N, 45–60 kg P2O5, 60–80 kg K2O per acre via basal + drip fertigation splits. Adjust per Soil Health Card.","mr":"ICAR-IIHR शिफारस: ~८०–१०० किलो नत्र, ४५–६० किलो स्फुरद, ६०–८० किलो पालाश प्रति एकर (बेसल + ठिबकद्वारे विद्राव्य खते).","hi":"ICAR-IIHR दिशानिर्देश: ~80–100 किग्रा N, 45–60 किग्रा P2O5, 60–80 किग्रा K2O/एकड़ (फर्टिगेशन द्वारा)।"},"organicOptions":{"en":"8–10 tonnes FYM/vermicompost + Neem cake (200 kg/acre) + Trichoderma & PSB","mr":"८–१० टन शेणखत/गांडूळखत + निंबोळी पेंड (२०० किलो/एकर)","hi":"8–10 टन गोबर/केंचुआ खाद + नीम खली (200 किग्रा/एकड़)"},"importantNutrients":{"en":"Calcium (prevents blossom-end rot), Boron, Potassium, Magnesium, Nitrogen","mr":"कॅल्शियम, बोरॉन, पालाश, मॅग्नेशियम, नत्र","hi":"कैल्शियम, बोरॉन, पोटाश, मैग्नीशियम, नाइट्रोजन"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Early Blight & Late Blight","mr":"लवकर करपा व उशिरा करपा","hi":"अगेती व पछेती झुलसा"},"symptoms":{"en":"Concentric dark rings on lower leaves (Early) or rapid water-soaked lesions in cool humid weather (Late).","mr":"खालच्या पानांवर गोलाकार ठिपके किंवा दमट हवामानात पाणीदार काळपट डाग व पांढरी बुरशी.","hi":"पत्तियों पर गोल चकत्ते या नम मौसम में तेजी से फैलते काले धब्बे।"},"prevention":{"en":"Staking/trellising, drip irrigation (no overhead splash), wider spacing, removing lower infected leaves.","mr":"बांबू/तारेचा आधार, ठिबक सिंचन व खालची रोगग्रस्त पाने काढणे.","hi":"सहारा (स्टेकिंग), ड्रिप सिंचाई व निचली संक्रमित पत्तियां हटाना।"},"management":{"en":"Use AI Disease Scan and consult KVK for approved protective/systemic fungicides per CIBRC label.","mr":"पाने तपासणी स्कॅन वापरा व केव्हीके सल्ल्याने शिफारस केलेले बुरशीनाशक वापरा.","hi":"रोग स्कैन से जांच कर KVK सलाह अनुसार फफूंदनाशी का उपयोग करें।"}},{"name":{"en":"Tomato Leaf Curl Virus (ToLCV)","mr":"पाने गुंडाळणारा विषाणू (कोकडा)","hi":"पत्ती मोड़क विषाणु (ToLCV)"},"symptoms":{"en":"Upward curling, puckering, yellowing of young leaves and stunted plants.","mr":"नवीन पाने वरच्या बाजूला वाकून चुरगळतात व झाड खुंटते.","hi":"नई पत्तियां ऊपर मुड़कर सिकुड़ती हैं और पौधा बौना रह जाता है।"},"prevention":{"en":"Resistant hybrids (Arka Rakshak), 40-mesh nursery net, yellow sticky traps, border maize.","mr":"प्रतिकारक वाण, रोपवाटिकेत जाळी व पिवळे चिकट सापळे.","hi":"रोधी संकर किस्में, नर्सरी नेट और पीले चिपचिपे ट्रैप।"},"management":{"en":"Uproot early infected plants immediately; manage whitefly vectors.","mr":"सुरुवातीची रोगग्रस्त रोपे उपटून टाका व पांढरी माशी नियंत्रित करा.","hi":"संक्रमित पौधे तुरंत उखाड़ें व सफेद मक्खी रोकें।"}}],"pests":[{"name":{"en":"Fruit Borer (Helicoverpa) & Tuta absoluta","mr":"फळ पोखरणारी अळी व नागअळी (टुटा)","hi":"फल छेदक व पिनवर्म (टुटा)"},"symptoms":{"en":"Round holes in green/ripe fruits or blotch mines on leaves and entry near calyx.","mr":"फळांवर गोल छिद्रे किंवा पानांवर मोठे पांढरे चट्टे.","hi":"फलों में गोल छेद या पत्तियों में धब्बेदार सुरंगें।"},"prevention":{"en":"Marigold trap crop (16:1 rows), pheromone traps (5–6/acre for Helicoverpa & Tuta).","mr":"झेंडू सापळा पीक (१६:१) व स्वतंत्र कामगंध सापळे लावा.","hi":"गेंदा ट्रैप फसल (16:1) व अलग-अलग फेरोमोन ट्रैप लगाएं।"},"management":{"en":"Destroy bored fruits; use HaNPV / neem spray / KVK-guided IPM.","mr":"किडलेली फळे गोळा करून नष्ट करा; केव्हीके सल्ल्याने उपाय करा.","hi":"क्षतिग्रस्त फल नष्ट करें व KVK निर्देशित IPM अपनाएं।"}},{"name":{"en":"Whitefly & Thrips","mr":"पांढरी माशी व फुलकिडे","hi":"सफेद मक्खी व थ्रिप्स"},"symptoms":{"en":"Transmit Leaf Curl and Bud Necrosis viruses.","mr":"पाने गुंडाळणारा व बुंधा करपा विषाणू पसरवतात.","hi":"लीफ कर्ल व नेक्रोसिस वायरस फैलाते हैं।"},"prevention":{"en":"Silver mulch + yellow/blue sticky traps (10/acre).","mr":"चंदेरी मल्चिंग व पिवळे/निळे चिकट सापळे.","hi":"सिल्वर मल्च व पीले/नीले चिपचिपे ट्रैप।"},"management":{"en":"Neem oil/azadirachtin or KVK-advised vector management.","mr":"निंबोळी तेल किंवा केव्हीके मार्गदर्शन घ्या.","hi":"नीम तेल या KVK परामर्श लें।"}}]},"harvest":{"durationDays":{"min":110,"max":145,"label":"110–145 days (first picking 60–70 DAT)"},"indicators":{"en":"Pick at breaker/pink stage for distant markets or firm red-ripe stage for local sale.","mr":"लांबच्या बाजारासाठी फळ पिवळसर-गुलाबी रंगावर तर स्थानिक बाजारासाठी पूर्ण लाल झाल्यावर तोडा.","hi":"दूर की मंडी हेतु हल्के लाल (ब्रेकर) और पास की मंडी हेतु पके लाल फल तोड़ें।"},"expectedYieldPerAcre":{"en":"18–30 tonnes/acre (F1 hybrids under drip)","mr":"१८–३० टन/एकर (ठिबक व संकरित वाण)","hi":"18–30 टन/एकड़ (ड्रिप व संकर किस्म)","minQuintal":180,"maxQuintal":300},"storageInstructions":{"en":"Sort, grade, pack in ventilated plastic crates (avoid stacking bruises), and market promptly at 12–15°C.","mr":"प्रतवारी करून हवादार क्रेटमध्ये भरा; चिरडणे टाळा व थंड सावलीत ठेवा.","hi":"ग्रेडिंग कर हवादार क्रेट में भरें और ठंडी छायादार जगह रखें।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Karnataka","Andhra Pradesh","Telangana","Madhya Pradesh","Gujarat","Himachal Pradesh","Uttar Pradesh","Bihar"],"preferredIrrigation":["drip","sprinkler","borewell"],"minFarmSizeRecommendedAcres":0.25}}'::jsonb, 'ICAR-IIHR Bengaluru / MPKV Rahuri Vegetable Guide'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Arka Rakshak', 'F1 Hybrid (IIHR)', '130–140',
  'Maharashtra, Karnataka, Andhra Pradesh, Telangana',
  '50–75 g/acre (F1 hybrids via protray nursery); 120–150 g/acre (OPV)',
  650, '10 g packet (~2,500–3,000 seeds)',
  '₹/10 g pack', 'Indicative retail seed range',
  '{"traits":"Triple disease resistant (ToLCV, Bacterial Wilt, Early Blight)"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'tomato'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Arka Samrat', 'F1 Hybrid (IIHR)', '130–140',
  'Maharashtra, Karnataka, Andhra Pradesh, Telangana',
  '50–75 g/acre (F1 hybrids via protray nursery); 120–150 g/acre (OPV)',
  650, '10 g packet (~2,500–3,000 seeds)',
  '₹/10 g pack', 'Indicative retail seed range',
  '{"traits":"High yield, triple resistant"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'tomato'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Pusa Ruby / Phule Raja', 'OPV / Hybrid', '110–130',
  'Maharashtra, Karnataka, Andhra Pradesh, Telangana',
  '50–75 g/acre (F1 hybrids via protray nursery); 120–150 g/acre (OPV)',
  650, '10 g packet (~2,500–3,000 seeds)',
  '₹/10 g pack', 'Indicative retail seed range',
  '{"traits":"Good processing & fresh market choice"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'tomato'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Highly sensitive to waterlogging and bacterial wilt in wet compacted soils.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचल्यास मर रोग व बुरशीजन्य रोग वाढतात; निचरा ठेवा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव से उकठा रोग तेजी से फैलता है; जल निकास अनिवार्य है।'
FROM public.crop_knowledge WHERE slug = 'tomato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Prepare raised beds (90–120 cm wide, 20–25 cm high) with plastic silver-black mulch and drip laterals. Incorporate well-decomposed farmyard manure or compost (8–10 tonnes FYM/vermicompost + Neem cake (200 kg/acre) + Trichoderma & PSB). Ideal soil pH: 6–7.', '९०–१२० सें.मी. रुंद गादीवाफे (बेड) तयार करून ठिबक व मल्चिंग पेपर अंथरा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (८–१० टन शेणखत/गांडूळखत + निंबोळी पेंड (२०० किलो/एकर)). आदर्श मातीचा सामू (pH): 6–7.', '90–120 सेमी चौड़ी उठी हुई क्यारियां बनाकर ड्रिप व मल्चिंग बिछाएं। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (8–10 टन गोबर/केंचुआ खाद + नीम खली (200 किग्रा/एकड़))। उपयुक्त मिट्टी का pH: 6–7।'
FROM public.crop_knowledge WHERE slug = 'tomato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (50–75 g/acre (F1 hybrids via protray nursery); 120–150 g/acre (OPV)). Recommended varieties: Arka Rakshak, Arka Samrat, Pusa Ruby / Phule Raja. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (५०–७५ ग्रॅम/एकर (संकरित प्रो-ट्रे रोपे); १२०–१५० ग्रॅम (सुधारित)). शिफारस केलेले वाण: Arka Rakshak, Arka Samrat, Pusa Ruby / Phule Raja. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (50–75 ग्राम/एकड़ (संकर प्रो-ट्रे नर्सरी); 120–150 ग्राम (उन्नत))। अनुशंसित किस्में: Arka Rakshak, Arka Samrat, Pusa Ruby / Phule Raja। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'tomato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Use coco-peat protray nursery with Trichoderma-enriched media; cover nursery with 40-mesh insect net against whiteflies.', 'प्रो-ट्रे रोपवाटिकेत ट्रायकोडर्मा वापरा व पांढऱ्या माशीपासून बचावासाठी ४०-मेश नायलॉन जाळी लावा.', 'प्रो-ट्रे नर्सरी में ट्राइकोडर्मा मिलाएं और सफेद मक्खी से बचाव हेतु 40-मेश कीट जाली लगाएं।'
FROM public.crop_knowledge WHERE slug = 'tomato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (June–July (Kharif); Oct–Nov (Rabi); Jan–Feb (Summer))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during June–July (Kharif); Oct–Nov (Rabi); Jan–Feb (Summer) at spacing 90–120 cm × 45–60 cm (transplant 25–28 day seedlings) and depth 1 cm in nursery; transplant up to collar. Expected emergence in 5–7 days (nursery); transplant at 25–28 days.', 'जून–जुलै (खरीप); ऑक्टो–नोव्हें (रब्बी); जाने–फेब्रु (उन्हाळी) मध्ये ९०–१२० × ४५–६० सें.मी. (२५–२८ दिवसांची रोपे) अंतरावर आणि रोपवाटिकेत १ सें.मी.; बेडवर मुळांपर्यंत रोप लावा खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 5–7 days (nursery); transplant at 25–28 days.', 'जून–जुलाई (खरीफ); अक्तूबर–नवंबर (रबी); जनवरी–फरवरी (गर्मी) में 90–120 × 45–60 सेमी (25–28 दिन के पौधे) की दूरी और नर्सरी में 1 सेमी; क्यारी में जड़ क्षेत्र तक रोपाई गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 5–7 days (nursery); transplant at 25–28 days।'
FROM public.crop_knowledge WHERE slug = 'tomato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Moderate-High (600–800 mm; uniform drip moisture prevents fruit cracking & blossom-end rot). Preferred methods: Drip irrigation + Plastic Mulch (recommended) / Furrow. Avoid both moisture stress during flowering and prolonged waterlogging.', 'मध्यम-जास्त (६००–८०० मि.मी.; ठिबकने समतोल ओलावा दिल्यास फळे तडकणे टळते). योग्य पद्धती: ठिबक सिंचन + मल्चिंग पेपर (सर्वोत्तम). फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'मध्यम-अधिक (600–800 मिमी; समान नमी से फल फटना रुकता है)। उपयुक्त विधियां: ड्रिप सिंचाई + मल्चिंग (सर्वोत्तम)। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'tomato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–61)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR-IIHR hybrid guideline: ~80–100 kg N, 45–60 kg P2O5, 60–80 kg K2O per acre via basal + drip fertigation splits. Adjust per Soil Health Card. Key nutrients: Calcium (prevents blossom-end rot), Boron, Potassium, Magnesium, Nitrogen.', 'ICAR-IIHR शिफारस: ~८०–१०० किलो नत्र, ४५–६० किलो स्फुरद, ६०–८० किलो पालाश प्रति एकर (बेसल + ठिबकद्वारे विद्राव्य खते). महत्त्वाची पोषकद्रव्ये: कॅल्शियम, बोरॉन, पालाश, मॅग्नेशियम, नत्र.', 'ICAR-IIHR दिशानिर्देश: ~80–100 किग्रा N, 45–60 किग्रा P2O5, 60–80 किग्रा K2O/एकड़ (फर्टिगेशन द्वारा)। प्रमुख पोषक तत्व: कैल्शियम, बोरॉन, पोटाश, मैग्नीशियम, नाइट्रोजन।'
FROM public.crop_knowledge WHERE slug = 'tomato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'tomato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–116 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Early Blight & Late Blight, Tomato Leaf Curl Virus (ToLCV) and Fruit Borer (Helicoverpa) & Tuta absoluta, Whitefly & Thrips. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. लवकर करपा व उशिरा करपा, पाने गुंडाळणारा विषाणू (कोकडा) आणि फळ पोखरणारी अळी व नागअळी (टुटा), पांढरी माशी व फुलकिडे साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। अगेती व पछेती झुलसा, पत्ती मोड़क विषाणु (ToLCV) तथा फल छेदक व पिनवर्म (टुटा), सफेद मक्खी व थ्रिप्स की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'tomato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 46–102',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'tomato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 110–145',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Pick at breaker/pink stage for distant markets or firm red-ripe stage for local sale. Expected yield estimate: 18–30 tonnes/acre (F1 hybrids under drip).', 'लांबच्या बाजारासाठी फळ पिवळसर-गुलाबी रंगावर तर स्थानिक बाजारासाठी पूर्ण लाल झाल्यावर तोडा. अपेक्षित उत्पादन अंदाज: १८–३० टन/एकर (ठिबक व संकरित वाण).', 'दूर की मंडी हेतु हल्के लाल (ब्रेकर) और पास की मंडी हेतु पके लाल फल तोड़ें। अनुमानित उपज: 18–30 टन/एकड़ (ड्रिप व संकर किस्म)।'
FROM public.crop_knowledge WHERE slug = 'tomato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Sort, grade, pack in ventilated plastic crates (avoid stacking bruises), and market promptly at 12–15°C.', 'प्रतवारी करून हवादार क्रेटमध्ये भरा; चिरडणे टाळा व थंड सावलीत ठेवा.', 'ग्रेडिंग कर हवादार क्रेट में भरें और ठंडी छायादार जगह रखें।'
FROM public.crop_knowledge WHERE slug = 'tomato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'onion', 'Onion', 'कांदा', 'प्याज',
  'Allium cepa', 'vegetables', 'Amaryllidaceae',
  '/assets/crops/onion.svg', ARRAY['Kharif', 'Rabi']::TEXT[], ARRAY['Medium Black', 'Black Soil', 'Alluvial Soil', 'Sandy Loam', 'Red Soil']::TEXT[],
  6, 7.5, 'moderate',
  100, 140,
  ARRAY['kanda', 'pyaj', 'pyaz', 'allium cepa', 'lasalgaon', 'bhima super']::TEXT[], '{"shortDescription":{"en":"High-demand bulb crop cultivated in Kharif, Late Kharif (Rangda), and Rabi seasons with strong storage potential in Rabi.","mr":"खरीप, रांगडा व उन्हाळी (रब्बी) कांदा; रब्बी कांदा साठवणुकीस उत्तम.","hi":"खरीफ, लेट खरीफ और रबी में उगाई जाने वाली प्रमुख कंद फसल (रबी प्याज भंडारण हेतु उत्तम)।"},"season":{"seasons":["Kharif","Rabi"],"bestSowingMonths":{"en":"June–July (Kharif nursery); Sept (Rangda); Nov–Dec (Rabi transplant)","mr":"मे–जून (खरीप रोप); सप्टें (रांगडा); नोव्हें–डिसें (उन्हाळी/रब्बी)","hi":"मई–जून (खरीफ); सितंबर (रांगड़ा); नवंबर–दिसंबर (रबी)"},"temperatureC":{"min":13,"max":30,"label":"13–24°C vegetative; 25–30°C bulb maturity"},"climate":{"en":"Mild cool weather during leaf growth and dry warm weather during bulb curing.","mr":"वाढीसाठी थंड तर कांदा पोसताना व काढणीवेळी कोरडे हवामान उत्तम.","hi":"बढ़वार में हल्की ठंड व कंद पकते समय शुष्क मौसम उपयुक्त।"},"regionalVariations":{"en":"Nashik/Ahmednagar/Pune (MH) lead all three seasons; MP/Gujarat/Bihar grow mainly Rabi.","mr":"नाशिक, नगर व पुणे जिल्ह्यांत खरीप, रांगडा व रब्बी कांदा घेतला जातो.","hi":"महाराष्ट्र (नासिक-पुणे) में तीनों मौसम; मप्र, गुजरात व बिहार में मुख्यतः रबी।"}},"soil":{"suitableTypes":["Medium Black","Black Soil","Alluvial Soil","Sandy Loam","Red Soil"],"suitableTypesLabel":{"en":"Friable, well-drained Sandy Loam to Medium Black Soils","mr":"भुसभुशीत, सेंद्रिय युक्त व पाण्याचा उत्तम निचरा होणारी मध्यम जमीन","hi":"भुरभुरी, अच्छी जल निकास वाली दोमट से मध्यम काली मिट्टी"},"phMin":6,"phMax":7.5,"soilPreparation":{"en":"Plough deeply, break clods finely, and form flat beds or raised BBF beds (1.2 m wide) for drip/sprinkler.","mr":"माती अत्यंत भुसभुशीत करून १.२ मीटर रुंद गादीवाफे (ठिबक/तुषारसाठी) तयार करा.","hi":"मिट्टी को बारीक भुरभुरी कर 1.2 मीटर चौड़ी क्यारियां या उठे बेड बनाएं।"},"drainage":{"en":"Waterlogging rots bulbs rapidly, especially in Kharif.","mr":"खरीप हंगामात पाणी साचल्यास कांदा सडतो; उत्तम निचरा आवश्यक.","hi":"जलभराव से कंद सड़ते हैं; खरीफ में उचित जल निकास अनिवार्य है।"}},"seedInfo":{"quantityPerAcre":{"en":"3–4 kg/acre (nursery transplanting)","mr":"३–४ किलो/एकर (रोप लागवड)","hi":"3–4 किग्रा/एकड़ (नर्सरी रोपाई)"},"treatment":{"en":"Treat seed with Trichoderma (4 g/kg) and raise nursery on raised beds (15 cm high) drenched with Trichoderma to prevent damping-off.","mr":"बियाण्यास ट्रायकोडर्मा लावा; गादीवाफ्यावर रोपवाटिका करून मर रोगापासून बचाव करा.","hi":"बीज को ट्राइकोडर्मा से उपचारित कर उठी हुई क्यारी में नर्सरी तैयार करें।"},"spacing":{"en":"15 × 10 cm (transplant 45–50 day old seedlings; clip top 1/3rd)","mr":"१५ × १० सें.मी. (४५–५० दिवसांची रोपे; शेंडे १/३ कापून लावा)","hi":"15 × 10 सेमी (45–50 दिन के पौधे रोपें)"},"depth":{"en":"2–3 cm shallow transplanting (deep planting causes elongated bulbs)","mr":"२–३ सें.मी. उथळ लागवड (खोल लावल्यास कांदा लांबट होतो)","hi":"2–3 सेमी उथली रोपाई"},"germinationDays":{"min":6,"max":10,"label":"6–10 days (nursery); transplant at 45–50 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":3600,"maxInrPerAcre":9000,"packNote":{"en":"Indicative certified DOGR/MPKV seed ~₹1,200–2,200/kg (varies strongly by season; always use fresh <1 yr seed)","mr":"अंदाजे प्रमाणित बियाणे ~₹१,२००–२,२००/किलो (ताजे बियाणे वापरा)","hi":"अनुमानित प्रमाणित बीज ~₹1,200–2,200/किग्रा (हमेशा ताजा बीज लें)"},"retailPrices":[{"variety":"Bhima Kiran / N-2-4-1 (DOGR/Certified)","packSize":"500 g pack","approxPriceInr":850,"unit":"₹/500 g pack","note":"Indicative public-sector/certified range"}]}},"waterAndFertilizer":{"waterLevel":"moderate","waterRequirementMm":"400–600 mm","waterLabel":{"en":"Moderate (400–600 mm; stop irrigation 15 days before harvest for better shelf life)","mr":"मध्यम (४००–६०० मि.मी.; काढणीपूर्वी १५ दिवस पाणी बंद करा)","hi":"मध्यम (400–600 मिमी; खुदाई से 15 दिन पहले सिंचाई बंद करें)"},"irrigationMethods":{"en":"Drip / Micro-sprinkler (best bulb uniformity & thrips reduction)","mr":"ठिबक / सूक्ष्म तुषार (तुडतुडे/फुलकिडे कमी राहतात व आकार एकसारखा येतो)","hi":"ड्रिप / माइक्रो-स्प्रिंकलर (थ्रिप्स कम व समान कंद)"},"fertilizerRecommendation":{"en":"ICAR-DOGR guideline: ~44 kg N, 20 kg P2O5, 20 kg K2O + 15–20 kg Sulphur per acre. Excess late N causes thick necks & poor storage! Adjust per Soil Health Card.","mr":"ICAR-DOGR शिफारस: ~४४ किलो नत्र, २० किलो स्फुरद, २० किलो पालाश + १५–२० किलो गंधक प्रति एकर (उशिरा जास्त नत्र देऊ नका, मान जाड होते).","hi":"ICAR-DOGR दिशानिर्देश: ~44 किग्रा N, 20 किग्रा P2O5, 20 किग्रा K2O + 15–20 किग्रा सल्फर/एकड़ (देरी से N न दें)।"},"organicOptions":{"en":"6–8 tonnes well-rotted FYM/acre + Trichoderma + PSB + Sulphur","mr":"६–८ टन कुजलेले शेणखत/एकर + ट्रायकोडर्मा + गंधक","hi":"6–8 टन सड़ी गोबर खाद/एकड़ + ट्राइकोडर्मा + सल्फर"},"importantNutrients":{"en":"Sulphur (pungency & storage), Potassium, Phosphorus, Boron, Zinc","mr":"गंधक (तिखटपणा व साठवणुकीसाठी), पालाश, स्फुरद, बोरॉन","hi":"सल्फर, पोटाश, फास्फोरस, बोरॉन"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Purple Blotch & Stemphylium Blight","mr":"जांभळा करपा व स्टेमफिलियम करपा","hi":"बैंगनी धब्बा व झुलसा"},"symptoms":{"en":"Small white sunken spots turning purplish-brown with yellow halos on leaves.","mr":"पानांवर पांढरे खोलगट ठिपके पडून जांभळे होतात व पाने करपतात.","hi":"पत्तियों पर सफेद धंसे धब्बे जो बैंगनी-भूरे होकर झुलस जाते हैं।"},"prevention":{"en":"Raised beds, wider spacing, avoid excess nitrogen, crop rotation.","mr":"गादीवाफे, संतुलित नत्र व पिकांची फेरपालट.","hi":"उठी क्यारियां, संतुलित नाइट्रोजन व फसल चक्र।"},"management":{"en":"Consult KVK for protective fungicide rotation with sticking agent (spreader).","mr":"चिकट द्रावणासह केव्हीके सुचवलेल्या बुरशीनाशकाची आलटून-पालटून फवारणी करा.","hi":"स्टीकर के साथ KVK अनुशंसित फफूंदनाशी का उपयोग करें।"}},{"name":{"en":"Anthracnose / Twister (Kharif)","mr":"पीळ / करपा रोग (ट्विस्टर)","hi":"एंथ्रेक्नोज / मरोड़िया"},"symptoms":{"en":"Twisting, curling of leaves and abnormal elongated neck.","mr":"पाने वेडीवाकडी पीळ पडून मान लांब होते.","hi":"पत्तियां मुड़ जाती हैं और गर्दन लंबी हो जाती है।"},"prevention":{"en":"Strict Kharif drainage and seedling root dip in Trichoderma.","mr":"खरीपात उत्तम निचरा व रोप प्रक्रिया.","hi":"खरीफ में उत्तम जल निकास व पौध जड़ उपचार।"},"management":{"en":"Consult KVK immediately when curling starts after continuous rain.","mr":"सतत पावसानंतर लक्षणे दिसताच केव्हीके सल्ला घ्या.","hi":"लगातार बारिश के बाद लक्षण दिखने पर KVK सलाह लें।"}}],"pests":[{"name":{"en":"Onion Thrips","mr":"फुलकिडे (थ्रिप्स)","hi":"प्याज का थ्रिप्स"},"symptoms":{"en":"Silvery white blotches on leaves, curling tips, and small bulbs.","mr":"पानांवर पांढरे चट्टे (तपकिरी कीड) व कांदा लहान राहतो.","hi":"पत्तियों पर चांदी जैसे सफेद धब्बे और कंद छोटे रह जाते हैं।"},"prevention":{"en":"Barrier crop (2 rows maize around border), blue sticky traps (10/acre), sprinkler irrigation.","mr":"कडेला मका सापळा पीक, निळे चिकट सापळे व तुषार सिंचन.","hi":"मेड़ पर मक्का, नीले चिपचिपे ट्रैप व फव्वारा सिंचाई।"},"management":{"en":"Use neem/fipronil-free biologicals early; consult KVK for safe chemical rotation.","mr":"निंबोळी अर्क / केव्हीके सुचवलेल्या औषधांची आलटून-पालटून फवारणी करा.","hi":"नीम अर्क व KVK सलाह अनुसार कीटनाशी बदल-बदल कर छिड़कें।"}}]},"harvest":{"durationDays":{"min":100,"max":140,"label":"100–115 days (Kharif); 125–140 days (Rabi)"},"indicators":{"en":"50–75% of tops fall over naturally (\"neck fall\") and outer scales dry.","mr":"५०–७५% कांद्याची पात मानेजवळ वाकते (मान पडणे).","hi":"50–75% पत्तियों की गर्दन झुकने (नेक फॉल) पर खुदाई करें।"},"expectedYieldPerAcre":{"en":"80–120 quintals/acre (Kharif); 110–150 quintals/acre (Rabi)","mr":"८०–१२० क्विंटल/एकर (खरीप); ११०–१५० क्विंटल (रब्बी)","hi":"80–120 क्विंटल/एकड़ (खरीफ); 110–150 क्विंटल (रबी)","minQuintal":80,"maxQuintal":150},"storageInstructions":{"en":"Field-cure bulbs 3–4 days covered by leaves, shade-cure 10–15 days, cut neck 2–2.5 cm above bulb, store in ventilated onion chawl.","mr":"पात झाकून ३–४ दिवस शेतात व १०–१५ दिवस सावलीत सुकवा; २–२.५ सें.मी. मान ठेवून कापा व हवादार चाळीत साठवा.","hi":"3–4 दिन खेत में व 10–15 दिन छाया में सुखाएं; 2–2.5 सेमी गर्दन छोड़कर हवादार भंडार (चॉल) में रखें।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Madhya Pradesh","Karnataka","Gujarat","Bihar","Rajasthan","Andhra Pradesh","Uttar Pradesh"],"preferredIrrigation":["drip","sprinkler","borewell"],"minFarmSizeRecommendedAcres":0.25}}'::jsonb, 'ICAR-DOGR Rajgurunagar (Pune) / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Bhima Super / Bhima Dark Red', 'Kharif/Rangda Red', '100–115',
  'Maharashtra, Madhya Pradesh, Karnataka, Gujarat',
  '3–4 kg/acre (nursery transplanting)',
  850, '500 g pack',
  '₹/500 g pack', 'Indicative public-sector/certified range',
  '{"traits":"ICAR-DOGR Rajgurunagar varieties for Kharif"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'onion'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'N-2-4-1 / Bhima Kiran / Bhima Shakti', 'Rabi Light Red', '125–135',
  'Maharashtra, Madhya Pradesh, Karnataka, Gujarat',
  '3–4 kg/acre (nursery transplanting)',
  850, '500 g pack',
  '₹/500 g pack', 'Indicative public-sector/certified range',
  '{"traits":"High storage life (5–6 months) in chawl"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'onion'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Phule Samarth', 'Rangda/Kharif', '105–115',
  'Maharashtra, Madhya Pradesh, Karnataka, Gujarat',
  '3–4 kg/acre (nursery transplanting)',
  850, '500 g pack',
  '₹/500 g pack', 'Indicative public-sector/certified range',
  '{"traits":"MPKV Rahuri variety"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'onion'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Waterlogging rots bulbs rapidly, especially in Kharif.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. खरीप हंगामात पाणी साचल्यास कांदा सडतो; उत्तम निचरा आवश्यक.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव से कंद सड़ते हैं; खरीफ में उचित जल निकास अनिवार्य है।'
FROM public.crop_knowledge WHERE slug = 'onion'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Plough deeply, break clods finely, and form flat beds or raised BBF beds (1.2 m wide) for drip/sprinkler. Incorporate well-decomposed farmyard manure or compost (6–8 tonnes well-rotted FYM/acre + Trichoderma + PSB + Sulphur). Ideal soil pH: 6–7.5.', 'माती अत्यंत भुसभुशीत करून १.२ मीटर रुंद गादीवाफे (ठिबक/तुषारसाठी) तयार करा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (६–८ टन कुजलेले शेणखत/एकर + ट्रायकोडर्मा + गंधक). आदर्श मातीचा सामू (pH): 6–7.5.', 'मिट्टी को बारीक भुरभुरी कर 1.2 मीटर चौड़ी क्यारियां या उठे बेड बनाएं। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (6–8 टन सड़ी गोबर खाद/एकड़ + ट्राइकोडर्मा + सल्फर)। उपयुक्त मिट्टी का pH: 6–7.5।'
FROM public.crop_knowledge WHERE slug = 'onion'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (3–4 kg/acre (nursery transplanting)). Recommended varieties: Bhima Super / Bhima Dark Red, N-2-4-1 / Bhima Kiran / Bhima Shakti, Phule Samarth. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (३–४ किलो/एकर (रोप लागवड)). शिफारस केलेले वाण: Bhima Super / Bhima Dark Red, N-2-4-1 / Bhima Kiran / Bhima Shakti, Phule Samarth. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (3–4 किग्रा/एकड़ (नर्सरी रोपाई))। अनुशंसित किस्में: Bhima Super / Bhima Dark Red, N-2-4-1 / Bhima Kiran / Bhima Shakti, Phule Samarth। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'onion'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Treat seed with Trichoderma (4 g/kg) and raise nursery on raised beds (15 cm high) drenched with Trichoderma to prevent damping-off.', 'बियाण्यास ट्रायकोडर्मा लावा; गादीवाफ्यावर रोपवाटिका करून मर रोगापासून बचाव करा.', 'बीज को ट्राइकोडर्मा से उपचारित कर उठी हुई क्यारी में नर्सरी तैयार करें।'
FROM public.crop_knowledge WHERE slug = 'onion'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (June–July (Kharif nursery); Sept (Rangda); Nov–Dec (Rabi transplant))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during June–July (Kharif nursery); Sept (Rangda); Nov–Dec (Rabi transplant) at spacing 15 × 10 cm (transplant 45–50 day old seedlings; clip top 1/3rd) and depth 2–3 cm shallow transplanting (deep planting causes elongated bulbs). Expected emergence in 6–10 days (nursery); transplant at 45–50 days.', 'मे–जून (खरीप रोप); सप्टें (रांगडा); नोव्हें–डिसें (उन्हाळी/रब्बी) मध्ये १५ × १० सें.मी. (४५–५० दिवसांची रोपे; शेंडे १/३ कापून लावा) अंतरावर आणि २–३ सें.मी. उथळ लागवड (खोल लावल्यास कांदा लांबट होतो) खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 6–10 days (nursery); transplant at 45–50 days.', 'मई–जून (खरीफ); सितंबर (रांगड़ा); नवंबर–दिसंबर (रबी) में 15 × 10 सेमी (45–50 दिन के पौधे रोपें) की दूरी और 2–3 सेमी उथली रोपाई गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 6–10 days (nursery); transplant at 45–50 days।'
FROM public.crop_knowledge WHERE slug = 'onion'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Moderate (400–600 mm; stop irrigation 15 days before harvest for better shelf life). Preferred methods: Drip / Micro-sprinkler (best bulb uniformity & thrips reduction). Avoid both moisture stress during flowering and prolonged waterlogging.', 'मध्यम (४००–६०० मि.मी.; काढणीपूर्वी १५ दिवस पाणी बंद करा). योग्य पद्धती: ठिबक / सूक्ष्म तुषार (तुडतुडे/फुलकिडे कमी राहतात व आकार एकसारखा येतो). फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'मध्यम (400–600 मिमी; खुदाई से 15 दिन पहले सिंचाई बंद करें)। उपयुक्त विधियां: ड्रिप / माइक्रो-स्प्रिंकलर (थ्रिप्स कम व समान कंद)। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'onion'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–55)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR-DOGR guideline: ~44 kg N, 20 kg P2O5, 20 kg K2O + 15–20 kg Sulphur per acre. Excess late N causes thick necks & poor storage! Adjust per Soil Health Card. Key nutrients: Sulphur (pungency & storage), Potassium, Phosphorus, Boron, Zinc.', 'ICAR-DOGR शिफारस: ~४४ किलो नत्र, २० किलो स्फुरद, २० किलो पालाश + १५–२० किलो गंधक प्रति एकर (उशिरा जास्त नत्र देऊ नका, मान जाड होते). महत्त्वाची पोषकद्रव्ये: गंधक (तिखटपणा व साठवणुकीसाठी), पालाश, स्फुरद, बोरॉन.', 'ICAR-DOGR दिशानिर्देश: ~44 किग्रा N, 20 किग्रा P2O5, 20 किग्रा K2O + 15–20 किग्रा सल्फर/एकड़ (देरी से N न दें)। प्रमुख पोषक तत्व: सल्फर, पोटाश, फास्फोरस, बोरॉन।'
FROM public.crop_knowledge WHERE slug = 'onion'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'onion'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–112 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Purple Blotch & Stemphylium Blight, Anthracnose / Twister (Kharif) and Onion Thrips. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. जांभळा करपा व स्टेमफिलियम करपा, पीळ / करपा रोग (ट्विस्टर) आणि फुलकिडे (थ्रिप्स) साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। बैंगनी धब्बा व झुलसा, एंथ्रेक्नोज / मरोड़िया तथा प्याज का थ्रिप्स की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'onion'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 42–98',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'onion'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 100–140',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  '50–75% of tops fall over naturally ("neck fall") and outer scales dry. Expected yield estimate: 80–120 quintals/acre (Kharif); 110–150 quintals/acre (Rabi).', '५०–७५% कांद्याची पात मानेजवळ वाकते (मान पडणे). अपेक्षित उत्पादन अंदाज: ८०–१२० क्विंटल/एकर (खरीप); ११०–१५० क्विंटल (रब्बी).', '50–75% पत्तियों की गर्दन झुकने (नेक फॉल) पर खुदाई करें। अनुमानित उपज: 80–120 क्विंटल/एकड़ (खरीफ); 110–150 क्विंटल (रबी)।'
FROM public.crop_knowledge WHERE slug = 'onion'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Field-cure bulbs 3–4 days covered by leaves, shade-cure 10–15 days, cut neck 2–2.5 cm above bulb, store in ventilated onion chawl.', 'पात झाकून ३–४ दिवस शेतात व १०–१५ दिवस सावलीत सुकवा; २–२.५ सें.मी. मान ठेवून कापा व हवादार चाळीत साठवा.', '3–4 दिन खेत में व 10–15 दिन छाया में सुखाएं; 2–2.5 सेमी गर्दन छोड़कर हवादार भंडार (चॉल) में रखें।'
FROM public.crop_knowledge WHERE slug = 'onion'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'potato', 'Potato', 'बटाटा', 'आलू',
  'Solanum tuberosum', 'vegetables', 'Solanaceae',
  '/assets/crops/potato.svg', ARRAY['Rabi', 'Kharif']::TEXT[], ARRAY['Sandy Loam', 'Alluvial Soil', 'Medium Black', 'Red Soil']::TEXT[],
  5.5, 7, 'moderate',
  75, 110,
  ARRAY['batata', 'aloo', 'alu', 'solanum tuberosum', 'kufri']::TEXT[], '{"shortDescription":{"en":"Cool-season tuber crop cultivated from certified seed tubers on raised ridges with timely earthing-up.","mr":"थंड हवामानातील प्रमुख कंद पीक; प्रमाणित बियाणे बटाट्यांपासून सरी-वरंब्यावर लागवड.","hi":"ठंडे मौसम की प्रमुख कंद फसल, जिसे प्रमाणित बीज आलू से मेड़ों पर उगाया जाता है।"},"season":{"seasons":["Rabi","Kharif"],"bestSowingMonths":{"en":"Oct–Nov (Rabi plains); June–July (Pune/Satara Kharif rainfed)","mr":"ऑक्टो–नोव्हें (रब्बी); जून–जुलै (पुणे/सातारा खरीप)","hi":"अक्तूबर–नवंबर (रबी मैदानी); जून–जुलाई (खरीफ)"},"temperatureC":{"min":15,"max":25,"label":"15–22°C optimal for tuberization"},"climate":{"en":"Cool winter nights (<20°C) promote tuber bulking; frost and >30°C heat hurt tuber set.","mr":"कंद पोसण्यासाठी थंड रात्री (<२०°C) आवश्यक; जास्त उष्णतेत गाठी कमी धरतात.","hi":"कंद बनने के लिए ठंडी रातें (<20°C) जरूरी; पाला व >30°C गर्मी हानिकारक।"},"regionalVariations":{"en":"UP, West Bengal, Bihar, Punjab, Gujarat grow Rabi potato; Khed/Ambegaon (Pune) & Hassan grow Kharif.","mr":"पुणे (खेड-आंबेगाव), सातारा व कोल्हापूर येथे खरीप व रब्बी दोन्ही हंगामात बटाटा घेतला जातो.","hi":"यूपी, बंगाल, बिहार, पंजाब व गुजरात प्रमुख रबी उत्पादक राज्य हैं।"}},"soil":{"suitableTypes":["Sandy Loam","Alluvial Soil","Medium Black","Red Soil"],"suitableTypesLabel":{"en":"Loose, friable, well-drained Sandy Loam to Medium Loam Soils","mr":"भुसभुशीत, उत्तम निचऱ्याची पोयट्याची व मध्यम जमीन","hi":"भुरभुरी, अच्छी जल निकास वाली बलुई दोमट से मध्यम मिट्टी"},"phMin":5.5,"phMax":7,"soilPreparation":{"en":"Deep ploughing (20–25 cm) + 2–3 harrowings; form ridges at 60 cm spacing.","mr":"२०–२५ सें.मी. खोल नांगरट व भुसभुशीत मशागत करून ६० सें.मी. सरी-वरंबे करा.","hi":"20–25 सेमी गहरी जुताई कर 60 सेमी की दूरी पर मेड़ें बनाएं।"},"drainage":{"en":"Excellent drainage required; waterlogging causes soft rot and greening/choking.","mr":"पाणी साचल्यास बटाटा सडतो; उत्तम निचरा आवश्यक.","hi":"जलभराव से कंद सड़ जाते हैं; उचित जल निकास जरूरी।"}},"seedInfo":{"quantityPerAcre":{"en":"600–800 kg certified seed tubers/acre (30–40 g whole tubers preferred)","mr":"६००–८०० किलो प्रमाणित बेणे बटाटे/एकर (३०–४० ग्रॅम अखंड बटाटे)","hi":"600–800 किग्रा प्रमाणित बीज आलू/एकड़ (30–40 ग्राम साबुत कंद)"},"treatment":{"en":"Use virus-free cold-stored seed tubers, pre-sprout in shade for 10 days, and treat per CPRI/KVK protocol before planting.","mr":"शीतगृहातील रोगमुक्त बेणे १० दिवस सावलीत कोंब फोडून केव्हीके सल्ल्याने प्रक्रिया करून लावा.","hi":"कोल्ड-स्टोर से लाए स्वस्थ बीज आलू को 10 दिन छाया में अंकुरित कर CPRI/KVK सलाह से उपचारित करें।"},"spacing":{"en":"60 × 20 cm","mr":"६० × २० सें.मी.","hi":"60 × 20 सेमी"},"depth":{"en":"5–7 cm on ridge","mr":"वरंब्यात ५–७ सें.मी. खोल","hi":"मेड़ में 5–7 सेमी गहराई"},"germinationDays":{"min":10,"max":15,"label":"10–15 days (sprouted tubers)"},"seedCostEstimate":{"available":true,"minInrPerAcre":14000,"maxInrPerAcre":24000,"packNote":{"en":"Indicative certified seed tubers ~₹22–32/kg (600–800 kg/acre; major input cost)","mr":"अंदाजे प्रमाणित बेणे ~₹२२–३२/किलो (६००–८०० किलो/एकर)","hi":"अनुमानित प्रमाणित बीज आलू ~₹22–32/किग्रा (600–800 किग्रा/एकड़)"},"retailPrices":[{"variety":"Kufri Jyoti / Pukhraj Seed Tubers","packSize":"50 kg bag","approxPriceInr":1350,"unit":"₹/50 kg bag","note":"Indicative certified cold-store rate"}]}},"waterAndFertilizer":{"waterLevel":"moderate","waterRequirementMm":"450–600 mm","waterLabel":{"en":"Moderate (450–600 mm; uniform moisture at stolon & tuber bulking; stop 10 days before harvest)","mr":"मध्यम (४५०–६०० मि.मी.; कंद पोसताना समतोल ओलावा; काढणीपूर्वी १० दिवस पाणी बंद)","hi":"मध्यम (450–600 मिमी; कंद बनते समय समान नमी; खुदाई से 10 दिन पहले बंद)"},"irrigationMethods":{"en":"Drip / Sprinkler / Furrow (up to 2/3rd ridge height)","mr":"ठिबक / तुषार / सरी (वरंब्याच्या २/३ उंचीपर्यंत पाणी)","hi":"ड्रिप / स्प्रिंकलर / नाली (मेड़ की 2/3 ऊंचाई तक)"},"fertilizerRecommendation":{"en":"ICAR-CPRI guideline: ~60–72 kg N, 32–40 kg P2O5, 48 kg K2O per acre (potash improves tuber weight & keeping quality). Adjust per Soil Health Card.","mr":"ICAR-CPRI शिफारस: ~६०–७२ किलो नत्र, ३२–४० किलो स्फुरद, ४८ किलो पालाश प्रति एकर (नत्र दोन हप्त्यांत).","hi":"ICAR-CPRI दिशानिर्देश: ~60–72 किग्रा N, 32–40 किग्रा P2O5, 48 किग्रा K2O/एकड़।"},"organicOptions":{"en":"8–10 tonnes well-rotted FYM/acre + Trichoderma + Azotobacter & PSB","mr":"८–१० टन कुजलेले शेणखत/एकर + ट्रायकोडर्मा","hi":"8–10 टन सड़ी गोबर खाद/एकड़ + ट्राइकोडर्मा"},"importantNutrients":{"en":"Potassium, Nitrogen, Phosphorus, Boron, Calcium","mr":"पालाश, नत्र, स्फुरद, बोरॉन, कॅल्शियम","hi":"पोटाश, नाइट्रोजन, फास्फोरस, बोरॉन, कैल्शियम"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Late Blight (Phytophthora infestans)","mr":"उशिरा करपा","hi":"पछेती झुलसा"},"symptoms":{"en":"Water-soaked dark lesions with white cottony mold underneath in cool fog/rain.","mr":"थंड-दमट धुक्यात पानांवर काळे पाणीदार डाग व खाली पांढरी बुरशी.","hi":"ठंडे व नम कोहरे में पत्तियों पर काले धब्बे व नीचे सफेद फफूंद।"},"prevention":{"en":"High earthing-up (covers tubers), blight-tolerant varieties, avoid overhead night irrigation.","mr":"वेळेवर भर लावणे व रोगमुक्त बेणे.","hi":"समय पर मिट्टी चढ़ाना व रोगरोधी किस्म।"},"management":{"en":"Watch IMD weather alerts; consult KVK immediately for preventive/systemic fungicide protection.","mr":"धुक्याच्या इशाऱ्यानुसार केव्हीके सल्ल्याने त्वरित फवारणी करा.","hi":"कोहरे की चेतावनी पर तुरंत KVK सलाह से उपचार करें।"}},{"name":{"en":"Early Blight & Common Scab","mr":"लवकर करपा व खवडा","hi":"अगेती झुलसा व खुरंट (स्कैब)"},"symptoms":{"en":"Target-board leaf spots or corky scab lesions on tuber skin.","mr":"पानांवर गोलाकार ठिपके किंवा बटाट्याच्या सालीवर खडबडीत डाग.","hi":"पत्तियों पर गोल धब्बे या आलू के छिलके पर खुरदरे धब्बे।"},"prevention":{"en":"Balanced NPK, green manuring, and 3-year non-solanaceous rotation.","mr":"संतुलित खते व ३ वर्षे पीक फेरपालट.","hi":"संतुलित खाद व 3 वर्षीय फसल चक्र।"},"management":{"en":"Consult KVK and use AI Disease Scan for early confirmation.","mr":"सुरुवातीस रोग स्कॅन व केव्हीके मार्गदर्शन घ्या.","hi":"रोग स्कैन से जांच व KVK परामर्श लें।"}}],"pests":[{"name":{"en":"Potato Tuber Moth & Aphids","mr":"बटाटा पोखरणारी अळी व मावा","hi":"आलू कंद शलभ व माहू"},"symptoms":{"en":"Tunnels in exposed tubers; aphids transmit viral leaf roll.","mr":"उघड्या बटाट्यांत भुंगे/अळी पोखरते; मावा विषाणू पसरवतो.","hi":"खुले कंदों में सुरंगें; माहू वायरस फैलाता है।"},"prevention":{"en":"Proper earthing-up at 25–30 DAP so no tubers remain exposed; yellow sticky traps.","mr":"२५–३० दिवसांनी चांगली भर लावून बटाटे झाका; पिवळे सापळे लावा.","hi":"25–30 दिन पर मिट्टी चढ़ाकर कंद ढकें; पीले ट्रैप लगाएं।"},"management":{"en":"Follow KVK IPM guidance and never leave harvested tubers uncovered in field.","mr":"काढलेले बटाटे शेतात उघडे ठेवू नका; केव्हीके सल्ला घ्या.","hi":"खोदे गए आलू खेत में खुले न छोड़ें; KVK सलाह लें।"}}]},"harvest":{"durationDays":{"min":75,"max":110,"label":"75–110 days"},"indicators":{"en":"Haulms turn yellow and dry; skin does not peel when rubbed gently with thumb (skin set).","mr":"पाला पिवळा पडून वाळतो व बटाट्याची साल बोटाने घासल्यास निघत नाही.","hi":"पौधे पीले पड़कर सूख जाते हैं और रगड़ने पर छिलका नहीं उतरता।"},"expectedYieldPerAcre":{"en":"80–130 quintals/acre (8–13 tonnes/acre)","mr":"८०–१३० क्विंटल/एकर (८–१३ टन/एकर)","hi":"80–130 क्विंटल/एकड़ (8–13 टन/एकड़)","minQuintal":80,"maxQuintal":130},"storageInstructions":{"en":"Cure tubers in cool shade for 7–10 days; sort damaged/green tubers; store in cold storage (2–4°C) or dark ventilated shade.","mr":"सावलीत ७–१० दिवस सुकवून कापलेले बटाटे वेगळे करा व शीतगृहात किंवा थंड अंधाऱ्या खोलीत साठवा.","hi":"7–10 दिन छाया में सुखाकर छंटाई करें व कोल्ड स्टोरेज (2–4°C) में रखें।"}},"suitabilityProfile":{"suitableStates":["Uttar Pradesh","West Bengal","Bihar","Punjab","Gujarat","Madhya Pradesh","Maharashtra","Karnataka","Haryana"],"preferredIrrigation":["drip","sprinkler","borewell","canal"],"minFarmSizeRecommendedAcres":0.25}}'::jsonb, 'ICAR-CPRI Shimla / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Kufri Jyoti', 'Medium Duration', '90–100',
  'Uttar Pradesh, West Bengal, Bihar, Punjab',
  '600–800 kg certified seed tubers/acre (30–40 g whole tubers preferred)',
  1350, '50 kg bag',
  '₹/50 kg bag', 'Indicative certified cold-store rate',
  '{"traits":"Widely grown, tolerant to early/late blight"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'potato'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Kufri Pukhraj', 'Early Bulking', '75–90',
  'Uttar Pradesh, West Bengal, Bihar, Punjab',
  '600–800 kg certified seed tubers/acre (30–40 g whole tubers preferred)',
  1350, '50 kg bag',
  '₹/50 kg bag', 'Indicative certified cold-store rate',
  '{"traits":"High yield, table potato"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'potato'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Kufri Bahar / Kufri Chipsona-1', 'Table / Processing', '95–110',
  'Uttar Pradesh, West Bengal, Bihar, Punjab',
  '600–800 kg certified seed tubers/acre (30–40 g whole tubers preferred)',
  1350, '50 kg bag',
  '₹/50 kg bag', 'Indicative certified cold-store rate',
  '{"traits":"High dry matter for chips/fries"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'potato'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Excellent drainage required; waterlogging causes soft rot and greening/choking.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचल्यास बटाटा सडतो; उत्तम निचरा आवश्यक.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव से कंद सड़ जाते हैं; उचित जल निकास जरूरी।'
FROM public.crop_knowledge WHERE slug = 'potato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Deep ploughing (20–25 cm) + 2–3 harrowings; form ridges at 60 cm spacing. Incorporate well-decomposed farmyard manure or compost (8–10 tonnes well-rotted FYM/acre + Trichoderma + Azotobacter & PSB). Ideal soil pH: 5.5–7.', '२०–२५ सें.मी. खोल नांगरट व भुसभुशीत मशागत करून ६० सें.मी. सरी-वरंबे करा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (८–१० टन कुजलेले शेणखत/एकर + ट्रायकोडर्मा). आदर्श मातीचा सामू (pH): 5.5–7.', '20–25 सेमी गहरी जुताई कर 60 सेमी की दूरी पर मेड़ें बनाएं। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (8–10 टन सड़ी गोबर खाद/एकड़ + ट्राइकोडर्मा)। उपयुक्त मिट्टी का pH: 5.5–7।'
FROM public.crop_knowledge WHERE slug = 'potato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (600–800 kg certified seed tubers/acre (30–40 g whole tubers preferred)). Recommended varieties: Kufri Jyoti, Kufri Pukhraj, Kufri Bahar / Kufri Chipsona-1. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (६००–८०० किलो प्रमाणित बेणे बटाटे/एकर (३०–४० ग्रॅम अखंड बटाटे)). शिफारस केलेले वाण: Kufri Jyoti, Kufri Pukhraj, Kufri Bahar / Kufri Chipsona-1. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (600–800 किग्रा प्रमाणित बीज आलू/एकड़ (30–40 ग्राम साबुत कंद))। अनुशंसित किस्में: Kufri Jyoti, Kufri Pukhraj, Kufri Bahar / Kufri Chipsona-1। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'potato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Use virus-free cold-stored seed tubers, pre-sprout in shade for 10 days, and treat per CPRI/KVK protocol before planting.', 'शीतगृहातील रोगमुक्त बेणे १० दिवस सावलीत कोंब फोडून केव्हीके सल्ल्याने प्रक्रिया करून लावा.', 'कोल्ड-स्टोर से लाए स्वस्थ बीज आलू को 10 दिन छाया में अंकुरित कर CPRI/KVK सलाह से उपचारित करें।'
FROM public.crop_knowledge WHERE slug = 'potato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (Oct–Nov (Rabi plains); June–July (Pune/Satara Kharif rainfed))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during Oct–Nov (Rabi plains); June–July (Pune/Satara Kharif rainfed) at spacing 60 × 20 cm and depth 5–7 cm on ridge. Expected emergence in 10–15 days (sprouted tubers).', 'ऑक्टो–नोव्हें (रब्बी); जून–जुलै (पुणे/सातारा खरीप) मध्ये ६० × २० सें.मी. अंतरावर आणि वरंब्यात ५–७ सें.मी. खोल खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 10–15 days (sprouted tubers).', 'अक्तूबर–नवंबर (रबी मैदानी); जून–जुलाई (खरीफ) में 60 × 20 सेमी की दूरी और मेड़ में 5–7 सेमी गहराई गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 10–15 days (sprouted tubers)।'
FROM public.crop_knowledge WHERE slug = 'potato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Moderate (450–600 mm; uniform moisture at stolon & tuber bulking; stop 10 days before harvest). Preferred methods: Drip / Sprinkler / Furrow (up to 2/3rd ridge height). Avoid both moisture stress during flowering and prolonged waterlogging.', 'मध्यम (४५०–६०० मि.मी.; कंद पोसताना समतोल ओलावा; काढणीपूर्वी १० दिवस पाणी बंद). योग्य पद्धती: ठिबक / तुषार / सरी (वरंब्याच्या २/३ उंचीपर्यंत पाणी). फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'मध्यम (450–600 मिमी; कंद बनते समय समान नमी; खुदाई से 10 दिन पहले बंद)। उपयुक्त विधियां: ड्रिप / स्प्रिंकलर / नाली (मेड़ की 2/3 ऊंचाई तक)। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'potato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–41)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR-CPRI guideline: ~60–72 kg N, 32–40 kg P2O5, 48 kg K2O per acre (potash improves tuber weight & keeping quality). Adjust per Soil Health Card. Key nutrients: Potassium, Nitrogen, Phosphorus, Boron, Calcium.', 'ICAR-CPRI शिफारस: ~६०–७२ किलो नत्र, ३२–४० किलो स्फुरद, ४८ किलो पालाश प्रति एकर (नत्र दोन हप्त्यांत). महत्त्वाची पोषकद्रव्ये: पालाश, नत्र, स्फुरद, बोरॉन, कॅल्शियम.', 'ICAR-CPRI दिशानिर्देश: ~60–72 किग्रा N, 32–40 किग्रा P2O5, 48 किग्रा K2O/एकड़। प्रमुख पोषक तत्व: पोटाश, नाइट्रोजन, फास्फोरस, बोरॉन, कैल्शियम।'
FROM public.crop_knowledge WHERE slug = 'potato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'potato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–88 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Late Blight (Phytophthora infestans), Early Blight & Common Scab and Potato Tuber Moth & Aphids. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. उशिरा करपा, लवकर करपा व खवडा आणि बटाटा पोखरणारी अळी व मावा साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। पछेती झुलसा, अगेती झुलसा व खुरंट (स्कैब) तथा आलू कंद शलभ व माहू की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'potato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 32–77',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'potato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 75–110',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Haulms turn yellow and dry; skin does not peel when rubbed gently with thumb (skin set). Expected yield estimate: 80–130 quintals/acre (8–13 tonnes/acre).', 'पाला पिवळा पडून वाळतो व बटाट्याची साल बोटाने घासल्यास निघत नाही. अपेक्षित उत्पादन अंदाज: ८०–१३० क्विंटल/एकर (८–१३ टन/एकर).', 'पौधे पीले पड़कर सूख जाते हैं और रगड़ने पर छिलका नहीं उतरता। अनुमानित उपज: 80–130 क्विंटल/एकड़ (8–13 टन/एकड़)।'
FROM public.crop_knowledge WHERE slug = 'potato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Cure tubers in cool shade for 7–10 days; sort damaged/green tubers; store in cold storage (2–4°C) or dark ventilated shade.', 'सावलीत ७–१० दिवस सुकवून कापलेले बटाटे वेगळे करा व शीतगृहात किंवा थंड अंधाऱ्या खोलीत साठवा.', '7–10 दिन छाया में सुखाकर छंटाई करें व कोल्ड स्टोरेज (2–4°C) में रखें।'
FROM public.crop_knowledge WHERE slug = 'potato'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'chilli', 'Chilli (Hot Pepper)', 'मिरची', 'मिर्च',
  'Capsicum annuum', 'vegetables', 'Solanaceae',
  '/assets/crops/chilli.svg', ARRAY['Kharif', 'Rabi', 'Zaid']::TEXT[], ARRAY['Black Soil', 'Medium Black', 'Red Soil', 'Sandy Loam', 'Alluvial Soil']::TEXT[],
  6, 7.5, 'moderate',
  150, 190,
  ARRAY['mirchi', 'mirch', 'capsicum annuum', 'byadagi', 'teja', 'guntur']::TEXT[], '{"shortDescription":{"en":"High-value spice-cum-vegetable crop grown for green fresh pods and dry red chillies.","mr":"हिरवी व लाल वाळलेली मिरची यासाठी तिन्ही हंगामात घेतले जाणारे महत्त्वाचे मसाला-भाजीपाला पीक.","hi":"हरी और लाल सूखी मिर्च के लिए उगाई जाने वाली प्रमुख मसाला एवं सब्जी फसल।"},"season":{"seasons":["Kharif","Rabi","Zaid"],"bestSowingMonths":{"en":"June–July (Kharif); Sept–Oct (Rabi); Jan–Feb (Summer)","mr":"जून–जुलै (खरीप); सप्टें–ऑक्टो (रब्बी); जाने–फेब्रु (उन्हाळी)","hi":"जून–जुलाई (खरीफ); सितंबर–अक्तूबर (रबी); जनवरी–फरवरी (गर्मी)"},"temperatureC":{"min":20,"max":32,"label":"20–32°C"},"climate":{"en":"Warm humid growth phase with dry sunny weather during red fruit ripening.","mr":"वाढीसाठी उबदार-दमट हवामान; लाल मिरची वाळवताना कोरडे हवामान उत्तम.","hi":"बढ़वार में गर्म-आर्द्र व लाल मिर्च पकते समय शुष्क मौसम।"},"regionalVariations":{"en":"Andhra/Telangana (Guntur/Warangal), Karnataka (Byadagi), Maharashtra (Nandurbar/Kolhapur/Nagpur), MP.","mr":"नंदुरबार, कोल्हापूर (लवंगी), नागपूर (भिवापूर) आणि सोलापूर भागात प्रसिद्ध.","hi":"आंध्र, तेलंगाना, कर्नाटक, महाराष्ट्र और मध्य प्रदेश प्रमुख उत्पादक हैं।"}},"soil":{"suitableTypes":["Black Soil","Medium Black","Red Soil","Sandy Loam","Alluvial Soil"],"suitableTypesLabel":{"en":"Well-drained Black Loam & Sandy Loam Soils rich in humus","mr":"सेंद्रिय युक्त व उत्तम निचऱ्याची मध्यम काळी किंवा पोयट्याची जमीन","hi":"अच्छी जल निकास वाली काली दोमट व बलुई दोमट मिट्टी"},"phMin":6,"phMax":7.5,"soilPreparation":{"en":"Deep ploughing + 2–3 harrowings; raised beds (90–120 cm) with silver-black mulch and drip.","mr":"खोल नांगरट करून गादीवाफे (९०–१२० सें.मी.), ठिबक व चंदेरी मल्चिंग वापरा.","hi":"गहरी जुताई कर उठे बेड, ड्रिप व सिल्वर-ब्लैक मल्च लगाएं।"},"drainage":{"en":"Cannot tolerate waterlogging; causes Phytophthora root rot and leaf drop.","mr":"पाणी साचल्यास मर रोग व पानगळ होते; निचरा ठेवा.","hi":"जलभराव से जड़ सड़न होती है; उचित निकास बनाए रखें।"}},"seedInfo":{"quantityPerAcre":{"en":"80–120 g/acre (F1 hybrids); 250–400 g/acre (OPV nursery)","mr":"८०–१२० ग्रॅम/एकर (संकरित); २५०–४०० ग्रॅम (सुधारित)","hi":"80–120 ग्राम/एकड़ (संकर); 250–400 ग्राम (उन्नत)"},"treatment":{"en":"Treat seed with Trichoderma (4 g/kg) and raise seedlings under 40-mesh insect net to prevent leaf curl virus.","mr":"बियाण्यास ट्रायकोडर्मा प्रक्रिया करा व रोपवाटिकेवर ४०-मेश कीटक जाळी लावा.","hi":"बीज को ट्राइकोडर्मा से उपचारित कर 40-मेश जाली में नर्सरी उगाएं।"},"spacing":{"en":"60–90 cm × 45 cm (transplant 35–40 day seedlings)","mr":"६०–९० × ४५ सें.मी. (३५–४० दिवसांची रोपे)","hi":"60–90 × 45 सेमी (35–40 दिन की पौध)"},"depth":{"en":"1 cm in nursery","mr":"रोपवाटिकेत १ सें.मी.","hi":"नर्सरी में 1 सेमी"},"germinationDays":{"min":6,"max":10,"label":"6–10 days (nursery); transplant at 35–40 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":2800,"maxInrPerAcre":7500,"packNote":{"en":"Indicative F1 hybrid seed ~₹450–800 per 10 g pack (8–10 packs/acre)","mr":"अंदाजे संकरित बियाणे ~₹४५०–८०० प्रति १० ग्रॅम पॅक","hi":"अनुमानित संकर बीज ~₹450–800 प्रति 10 ग्राम पैक"},"retailPrices":[{"variety":"Hybrid Hot Chilli (F1)","packSize":"10 g packet","approxPriceInr":580,"unit":"₹/10 g pack","note":"Indicative retail hybrid range"}]}},"waterAndFertilizer":{"waterLevel":"moderate","waterRequirementMm":"500–700 mm","waterLabel":{"en":"Moderate (500–700 mm; uniform moisture via drip reduces flower drop)","mr":"मध्यम (५००–७०० मि.मी.; ठिबक सिंचनाने फुलगळ कमी होते)","hi":"मध्यम (500–700 मिमी; ड्रिप सिंचाई से फूल झड़ना कम होता है)"},"irrigationMethods":{"en":"Drip + Mulch / Furrow","mr":"ठिबक + मल्चिंग / सरी","hi":"ड्रिप + मल्च / नाली"},"fertilizerRecommendation":{"en":"ICAR guideline: ~50–60 kg N, 25–30 kg P2O5, 25–30 kg K2O per acre in split fertigation doses. Adjust per Soil Health Card.","mr":"ICAR शिफारस: ~५०–६० किलो नत्र, २५–३० किलो स्फुरद, २५–३० किलो पालाश प्रति एकर.","hi":"ICAR दिशानिर्देश: ~50–60 किग्रा N, 25–30 किग्रा P2O5, 25–30 किग्रा K2O/एकड़।"},"organicOptions":{"en":"8 tonnes FYM/acre + Neem cake + Vermicompost + Azospirillum & PSB","mr":"८ टन शेणखत/एकर + निंबोळी पेंड + गांडूळखत","hi":"8 टन गोबर खाद/एकड़ + नीम खली + केंचुआ खाद"},"importantNutrients":{"en":"Nitrogen, Phosphorus, Potassium, Calcium, Boron, Magnesium","mr":"नत्र, स्फुरद, पालाश, कॅल्शियम, बोरॉन","hi":"नाइट्रोजन, फास्फोरस, पोटाश, कैल्शियम, बोरॉन"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Chilli Leaf Curl Complex (Churda-Murda)","mr":"चुरडा-मुरडा (कोकडा)","hi":"चुर्रा-मुर्रा (पत्ती मोड़क)"},"symptoms":{"en":"Upward boat-like curling (thrips) or downward cupping (mites) plus viral puckering.","mr":"पाने वरच्या बाजूला द्रोणासारखी (फुलकिडे) किंवा खालच्या बाजूला वाकतात (कोळी) व विषाणू.","hi":"पत्तियां ऊपर (थ्रिप्स) या नीचे (माइट) मुड़ती हैं और सिकुड़ती हैं।"},"prevention":{"en":"Barrier maize crop, silver mulch, blue/yellow sticky traps, net-raised healthy seedlings.","mr":"कडेला मका, चंदेरी मल्चिंग, निळे/पिवळे सापळे व जाळीतील रोपे.","hi":"मेड़ पर मक्का, सिल्वर मल्च व नीले/पीले ट्रैप।"},"management":{"en":"Identify vector (thrips vs mite) with KVK before spraying; rogue virus-infected plants early.","mr":"थ्रिप्स व कोळी ओळखून केव्हीके सल्ल्याने उपाय करा; विषाणूग्रस्त झाडे उपटा.","hi":"थ्रिप्स व माइट पहचानकर KVK सलाह लें; वायरस पौधे निकालें।"}},{"name":{"en":"Anthracnose / Fruit Rot (Die-back)","mr":"फळकूज व शेंडे मर (अँथ्रॅकनोज)","hi":"फल सड़न / डाई-बैक"},"symptoms":{"en":"Sunken black circular lesions on red fruits and drying of twigs from tip downward.","mr":"लाल मिरचीवर काळे खोलगट डाग व शेंडे वरून खाली वाळणे.","hi":"पकी मिर्च पर काले धंसे धब्बे और टहनियों का ऊपर से सूखना।"},"prevention":{"en":"Disease-free seed, crop rotation, and good airflow.","mr":"रोगमुक्त बियाणे व पीक फेरपालट.","hi":"स्वस्थ बीज व फसल चक्र।"},"management":{"en":"Collect rotten pods and consult KVK for protective sprays in humid weather.","mr":"सडलेल्या मिरच्या नष्ट करा व केव्हीके सल्ला घ्या.","hi":"सड़ी मिर्च हटाएं व KVK परामर्श लें।"}}],"pests":[{"name":{"en":"Thrips & Yellow Mite","mr":"फुलकिडे व कोळी","hi":"थ्रिप्स व पीली मकड़ी (माइट)"},"symptoms":{"en":"Distorted small leaves, flower drop, and rusty undersides.","mr":"पाने आकसणे, फुलगळ व पानांच्या खाली तपकिरी चमक.","hi":"पत्तियां सिकुड़ना, फूल झड़ना व नीचे तांबे जैसा रंग।"},"prevention":{"en":"Sticky traps and neem oil/NSKE 5% sprays.","mr":"चिकट सापळे व निंबोळी अर्क.","hi":"चिपचिपे ट्रैप व नीम अर्क।"},"management":{"en":"Rotate modes of action strictly under KVK guidance to avoid resistance.","mr":"केव्हीके सल्ल्याने कीटकनाशके आलटून-पालटून वापरा.","hi":"KVK सलाह से कीटनाशी बदल-बदल कर उपयोग करें।"}},{"name":{"en":"Fruit Borer (Spodoptera/Helicoverpa)","mr":"फळ पोखरणारी अळी","hi":"फल छेदक इल्ली"},"symptoms":{"en":"Larvae bore holes in pods and cause white papery dry chillies.","mr":"मिरचीला छिद्र पाडून आत खातात.","hi":"सुंडी मिर्च में छेद कर नुकसान पहुंचाती है।"},"prevention":{"en":"Pheromone traps (4–5/acre) and bird perches.","mr":"कामगंध सापळे व पक्षी थांबे.","hi":"फेरोमोन ट्रैप व पक्षी मचान।"},"management":{"en":"Handpick damaged pods; use Bt/neem or KVK IPM.","mr":"किडलेली मिरची वेगळी करा व केव्हीके सल्ला घ्या.","hi":"क्षतिग्रस्त फल हटाएं व KVK IPM अपनाएं।"}}]},"harvest":{"durationDays":{"min":150,"max":190,"label":"150–190 days (green picking starts 65–75 DAT)"},"indicators":{"en":"Firm glossy dark green pods for fresh green chilli; bright deep red ripe pods for dry chilli.","mr":"हिरवी चमकदार मिरची (६५–७५ दिवसांपासून) किंवा पूर्ण गडद लाल झाल्यावर वाळवण्यासाठी तोडा.","hi":"ताजी के लिए चमकदार हरी व सूखी के लिए गहरी लाल मिर्च तोड़ें।"},"expectedYieldPerAcre":{"en":"40–60 quintals/acre (green chilli) or 8–12 quintals/acre (dry red)","mr":"४०–६० क्विंटल/एकर (हिरवी) किंवा ८–१२ क्विंटल (लाल वाळलेली)","hi":"40–60 क्विंटल/एकड़ (हरी) या 8–12 क्विंटल (सूखी लाल)","minQuintal":40,"maxQuintal":60},"storageInstructions":{"en":"Sun-dry red chillies on clean tarpaulin/raised racks to <10% moisture; store in dry airtight bags.","mr":"लाल मिरची स्वच्छ ताडपत्रीवर १०% पेक्षा कमी ओलाव्यापर्यंत वाळवून साठवा.","hi":"लाल मिर्च को साफ तिरपाल पर 10% से कम नमी तक सुखाकर रखें।"}},"suitabilityProfile":{"suitableStates":["Andhra Pradesh","Telangana","Karnataka","Maharashtra","Madhya Pradesh","Gujarat","Tamil Nadu","Odisha"],"preferredIrrigation":["drip","sprinkler","borewell"],"minFarmSizeRecommendedAcres":0.25}}'::jsonb, 'ICAR-IIHR Bengaluru / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Phule Jyoti / Phule Sai', 'OPV', '150–180',
  'Andhra Pradesh, Telangana, Karnataka, Maharashtra',
  '80–120 g/acre (F1 hybrids); 250–400 g/acre (OPV nursery)',
  580, '10 g packet',
  '₹/10 g pack', 'Indicative retail hybrid range',
  '{"traits":"MPKV Rahuri high-pungency varieties"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'chilli'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Arka Harita / Arka Suphal', 'IIHR Hybrid/OPV', '150–180',
  'Andhra Pradesh, Telangana, Karnataka, Maharashtra',
  '80–120 g/acre (F1 hybrids); 250–400 g/acre (OPV nursery)',
  580, '10 g packet',
  '₹/10 g pack', 'Indicative retail hybrid range',
  '{"traits":"Powdery mildew & virus tolerant"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'chilli'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Teja / G4 / Byadagi Dabbi', 'Regional Commercial', '150–180',
  'Andhra Pradesh, Telangana, Karnataka, Maharashtra',
  '80–120 g/acre (F1 hybrids); 250–400 g/acre (OPV nursery)',
  580, '10 g packet',
  '₹/10 g pack', 'Indicative retail hybrid range',
  '{"traits":"High pungency (Teja) or high color (Byadagi)"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'chilli'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Cannot tolerate waterlogging; causes Phytophthora root rot and leaf drop.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचल्यास मर रोग व पानगळ होते; निचरा ठेवा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव से जड़ सड़न होती है; उचित निकास बनाए रखें।'
FROM public.crop_knowledge WHERE slug = 'chilli'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Deep ploughing + 2–3 harrowings; raised beds (90–120 cm) with silver-black mulch and drip. Incorporate well-decomposed farmyard manure or compost (8 tonnes FYM/acre + Neem cake + Vermicompost + Azospirillum & PSB). Ideal soil pH: 6–7.5.', 'खोल नांगरट करून गादीवाफे (९०–१२० सें.मी.), ठिबक व चंदेरी मल्चिंग वापरा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (८ टन शेणखत/एकर + निंबोळी पेंड + गांडूळखत). आदर्श मातीचा सामू (pH): 6–7.5.', 'गहरी जुताई कर उठे बेड, ड्रिप व सिल्वर-ब्लैक मल्च लगाएं। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (8 टन गोबर खाद/एकड़ + नीम खली + केंचुआ खाद)। उपयुक्त मिट्टी का pH: 6–7.5।'
FROM public.crop_knowledge WHERE slug = 'chilli'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (80–120 g/acre (F1 hybrids); 250–400 g/acre (OPV nursery)). Recommended varieties: Phule Jyoti / Phule Sai, Arka Harita / Arka Suphal, Teja / G4 / Byadagi Dabbi. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (८०–१२० ग्रॅम/एकर (संकरित); २५०–४०० ग्रॅम (सुधारित)). शिफारस केलेले वाण: Phule Jyoti / Phule Sai, Arka Harita / Arka Suphal, Teja / G4 / Byadagi Dabbi. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (80–120 ग्राम/एकड़ (संकर); 250–400 ग्राम (उन्नत))। अनुशंसित किस्में: Phule Jyoti / Phule Sai, Arka Harita / Arka Suphal, Teja / G4 / Byadagi Dabbi। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'chilli'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Treat seed with Trichoderma (4 g/kg) and raise seedlings under 40-mesh insect net to prevent leaf curl virus.', 'बियाण्यास ट्रायकोडर्मा प्रक्रिया करा व रोपवाटिकेवर ४०-मेश कीटक जाळी लावा.', 'बीज को ट्राइकोडर्मा से उपचारित कर 40-मेश जाली में नर्सरी उगाएं।'
FROM public.crop_knowledge WHERE slug = 'chilli'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (June–July (Kharif); Sept–Oct (Rabi); Jan–Feb (Summer))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during June–July (Kharif); Sept–Oct (Rabi); Jan–Feb (Summer) at spacing 60–90 cm × 45 cm (transplant 35–40 day seedlings) and depth 1 cm in nursery. Expected emergence in 6–10 days (nursery); transplant at 35–40 days.', 'जून–जुलै (खरीप); सप्टें–ऑक्टो (रब्बी); जाने–फेब्रु (उन्हाळी) मध्ये ६०–९० × ४५ सें.मी. (३५–४० दिवसांची रोपे) अंतरावर आणि रोपवाटिकेत १ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 6–10 days (nursery); transplant at 35–40 days.', 'जून–जुलाई (खरीफ); सितंबर–अक्तूबर (रबी); जनवरी–फरवरी (गर्मी) में 60–90 × 45 सेमी (35–40 दिन की पौध) की दूरी और नर्सरी में 1 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 6–10 days (nursery); transplant at 35–40 days।'
FROM public.crop_knowledge WHERE slug = 'chilli'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Moderate (500–700 mm; uniform moisture via drip reduces flower drop). Preferred methods: Drip + Mulch / Furrow. Avoid both moisture stress during flowering and prolonged waterlogging.', 'मध्यम (५००–७०० मि.मी.; ठिबक सिंचनाने फुलगळ कमी होते). योग्य पद्धती: ठिबक + मल्चिंग / सरी. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'मध्यम (500–700 मिमी; ड्रिप सिंचाई से फूल झड़ना कम होता है)। उपयुक्त विधियां: ड्रिप + मल्च / नाली। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'chilli'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–83)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR guideline: ~50–60 kg N, 25–30 kg P2O5, 25–30 kg K2O per acre in split fertigation doses. Adjust per Soil Health Card. Key nutrients: Nitrogen, Phosphorus, Potassium, Calcium, Boron, Magnesium.', 'ICAR शिफारस: ~५०–६० किलो नत्र, २५–३० किलो स्फुरद, २५–३० किलो पालाश प्रति एकर. महत्त्वाची पोषकद्रव्ये: नत्र, स्फुरद, पालाश, कॅल्शियम, बोरॉन.', 'ICAR दिशानिर्देश: ~50–60 किग्रा N, 25–30 किग्रा P2O5, 25–30 किग्रा K2O/एकड़। प्रमुख पोषक तत्व: नाइट्रोजन, फास्फोरस, पोटाश, कैल्शियम, बोरॉन।'
FROM public.crop_knowledge WHERE slug = 'chilli'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'chilli'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–152 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Chilli Leaf Curl Complex (Churda-Murda), Anthracnose / Fruit Rot (Die-back) and Thrips & Yellow Mite, Fruit Borer (Spodoptera/Helicoverpa). Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. चुरडा-मुरडा (कोकडा), फळकूज व शेंडे मर (अँथ्रॅकनोज) आणि फुलकिडे व कोळी, फळ पोखरणारी अळी साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। चुर्रा-मुर्रा (पत्ती मोड़क), फल सड़न / डाई-बैक तथा थ्रिप्स व पीली मकड़ी (माइट), फल छेदक इल्ली की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'chilli'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 63–133',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'chilli'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 150–190',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Firm glossy dark green pods for fresh green chilli; bright deep red ripe pods for dry chilli. Expected yield estimate: 40–60 quintals/acre (green chilli) or 8–12 quintals/acre (dry red).', 'हिरवी चमकदार मिरची (६५–७५ दिवसांपासून) किंवा पूर्ण गडद लाल झाल्यावर वाळवण्यासाठी तोडा. अपेक्षित उत्पादन अंदाज: ४०–६० क्विंटल/एकर (हिरवी) किंवा ८–१२ क्विंटल (लाल वाळलेली).', 'ताजी के लिए चमकदार हरी व सूखी के लिए गहरी लाल मिर्च तोड़ें। अनुमानित उपज: 40–60 क्विंटल/एकड़ (हरी) या 8–12 क्विंटल (सूखी लाल)।'
FROM public.crop_knowledge WHERE slug = 'chilli'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Sun-dry red chillies on clean tarpaulin/raised racks to <10% moisture; store in dry airtight bags.', 'लाल मिरची स्वच्छ ताडपत्रीवर १०% पेक्षा कमी ओलाव्यापर्यंत वाळवून साठवा.', 'लाल मिर्च को साफ तिरपाल पर 10% से कम नमी तक सुखाकर रखें।'
FROM public.crop_knowledge WHERE slug = 'chilli'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'brinjal', 'Brinjal (Eggplant)', 'वांगी', 'बैंगन',
  'Solanum melongena', 'vegetables', 'Solanaceae',
  '/assets/crops/brinjal.svg', ARRAY['Kharif', 'Rabi', 'Zaid']::TEXT[], ARRAY['Black Soil', 'Medium Black', 'Alluvial Soil', 'Red Soil', 'Clay Loam']::TEXT[],
  5.5, 7.5, 'moderate',
  140, 185,
  ARRAY['eggplant', 'vangi', 'baingan', 'aubergine', 'solanum melongena', 'manjari gota']::TEXT[], '{"shortDescription":{"en":"Hardy, high-yielding perennial-like vegetable crop grown year-round across India.","mr":"वर्षभर घेता येणारे व चांगले उत्पादन देणारे लोकप्रिय भाजीपाला पीक.","hi":"पूरे भारत में वर्ष भर उगाई जाने वाली टिकाऊ और अधिक उपज देने वाली सब्जी फसल।"},"season":{"seasons":["Kharif","Rabi","Zaid"],"bestSowingMonths":{"en":"June–July (Kharif); Oct–Nov (Rabi); Jan–Feb (Summer)","mr":"जून–जुलै; ऑक्टो–नोव्हें; जाने–फेब्रु","hi":"जून–जुलाई; अक्तूबर–नवंबर; जनवरी–फरवरी"},"temperatureC":{"min":20,"max":32,"label":"20–32°C"},"climate":{"en":"Warm frost-free climate; adapts well across Kharif, Rabi, and Summer.","mr":"उबदार व दंवमुक्त हवामान.","hi":"गर्म व पाला-रहित मौसम।"},"regionalVariations":{"en":"Regional preferences vary widely (thorny/striped purple Manjari Gota in Pune/Satara, black/green oval elsewhere).","mr":"महाराष्ट्रात काटेरी/पट्टेदार वांगी (मांजरी गोटा, कृष्णा काठची वांगी) विशेष लोकप्रिय.","hi":"क्षेत्र के अनुसार गोल, लंबे, बैंगनी व हरे बैंगन की किस्में उगाई जाती हैं।"}},"soil":{"suitableTypes":["Black Soil","Medium Black","Alluvial Soil","Red Soil","Clay Loam"],"suitableTypesLabel":{"en":"Deep fertile Clay Loam to Medium Black Soils","mr":"खोल, सुपीक व निचऱ्याची मध्यम काळी ते गाळाची जमीन","hi":"गहरी उपजाऊ दोमट व मध्यम काली मिट्टी"},"phMin":5.5,"phMax":7.5,"soilPreparation":{"en":"Deep ploughing + 2 harrowings; raised beds or ridges & furrows at 75–90 cm.","mr":"खोल नांगरट करून ७५–९० सें.मी. अंतरावर सरी-वरंबे किंवा बेड तयार करा.","hi":"गहरी जुताई कर 75–90 सेमी दूरी पर मेड़ या बेड तैयार करें।"},"drainage":{"en":"Good drainage avoids bacterial wilt and collar rot.","mr":"पाणी साचल्यास मर रोग वाढतो; निचरा ठेवा.","hi":"जलभराव से उकठा रोग बढ़ता है; निकास रखें।"}},"seedInfo":{"quantityPerAcre":{"en":"80–120 g/acre (F1 hybrids); 150–200 g/acre (OPV)","mr":"८०–१२० ग्रॅम/एकर (संकरित); १५०–२०० ग्रॅम (सुधारित)","hi":"80–120 ग्राम/एकड़ (संकर); 150–200 ग्राम (उन्नत)"},"treatment":{"en":"Treat seeds with Trichoderma (4 g/kg) and raise nursery on solarized beds.","mr":"ट्रायकोडर्मा (४ ग्रॅम/किलो) बीजप्रक्रिया करून गादीवाफ्यावर रोपे तयार करा.","hi":"ट्राइकोडर्मा से बीजोपचार कर उठी हुई क्यारी में नर्सरी तैयार करें।"},"spacing":{"en":"75–90 × 60 cm (transplant 30–35 day seedlings)","mr":"७५–९० × ६० सें.मी. (३०–३५ दिवसांची रोपे)","hi":"75–90 × 60 सेमी (30–35 दिन की पौध)"},"depth":{"en":"1 cm in nursery","mr":"रोपवाटिकेत १ सें.मी.","hi":"नर्सरी में 1 सेमी"},"germinationDays":{"min":6,"max":9,"label":"6–9 days (nursery); transplant at 30–35 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":1200,"maxInrPerAcre":3600,"packNote":{"en":"Indicative F1 hybrid ~₹200–350 per 10 g (8–10 packs/acre); OPV lower","mr":"अंदाजे संकरित बियाणे ~₹२००–३५० प्रति १० ग्रॅम पॅक","hi":"अनुमानित संकर बीज ~₹200–350 प्रति 10 ग्राम पैक"},"retailPrices":[{"variety":"Hybrid Brinjal (F1)","packSize":"10 g packet","approxPriceInr":280,"unit":"₹/10 g pack","note":"Indicative retail range"}]}},"waterAndFertilizer":{"waterLevel":"moderate","waterRequirementMm":"550–700 mm","waterLabel":{"en":"Moderate (550–700 mm; regular moisture prevents bitter/tough fruits)","mr":"मध्यम (५५०–७०० मि.मी.; नियमित पाण्यामुळे फळे मऊ व चमकदार राहतात)","hi":"मध्यम (550–700 मिमी; नियमित नमी से फल कोमल रहते हैं)"},"irrigationMethods":{"en":"Drip + Mulch / Furrow","mr":"ठिबक + मल्चिंग / सरी","hi":"ड्रिप + मल्च / नाली"},"fertilizerRecommendation":{"en":"ICAR guideline: ~50–60 kg N, 25–30 kg P2O5, 25–30 kg K2O per acre in split doses. Adjust per Soil Health Card.","mr":"ICAR शिफारस: ~५०–६० किलो नत्र, २५–३० किलो स्फुरद, २५–३० किलो पालाश प्रति एकर.","hi":"ICAR दिशानिर्देश: ~50–60 किग्रा N, 25–30 किग्रा P2O5, 25–30 किग्रा K2O/एकड़।"},"organicOptions":{"en":"8 tonnes FYM/acre + Neem cake (200 kg/acre) + Azospirillum & PSB","mr":"८ टन शेणखत/एकर + निंबोळी पेंड (२०० किलो)","hi":"8 टन गोबर खाद/एकड़ + नीम खली"},"importantNutrients":{"en":"Nitrogen, Phosphorus, Potassium, Magnesium, Boron","mr":"नत्र, स्फुरद, पालाश, मॅग्नेशियम","hi":"नाइट्रोजन, फास्फोरस, पोटाश, मैग्नीशियम"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Bacterial Wilt & Phomopsis Blight","mr":"जिवाणूजन्य मर व फळकूज","hi":"जीवाणु उकठा व फल सड़न"},"symptoms":{"en":"Sudden green wilting of entire plant or brown sunken spots on fruits.","mr":"हिरवे झाड अचानक कोमेजते किंवा फळांवर तपकिरी डाग पडतात.","hi":"पूरा हरा पौधा अचानक मुरझा जाता है या फल पर भूरे धब्बे पड़ते हैं।"},"prevention":{"en":"3-year crop rotation with non-solanaceous crops (maize/marigold), resistant hybrids (Arka Anand).","mr":"झेंडू/मका सोबत फेरपालट व मर प्रतिकारक वाण.","hi":"गैर-सोलेनेसी फसल चक्र व रोगरोधी किस्म।"},"management":{"en":"Uproot wilted plants immediately; avoid excess irrigation.","mr":"मर आलेली झाडे उपटून नष्ट करा.","hi":"मुरझाए पौधे तुरंत उखाड़कर नष्ट करें।"}},{"name":{"en":"Little Leaf of Brinjal","mr":"पाने लहान होणे (लिटल लीफ)","hi":"बैंगन का छोटी पत्ती रोग"},"symptoms":{"en":"Tiny crowded pale leaves and bushy appearance; no fruiting.","mr":"झाडाला खूप बारीक पिवळसर पाने येऊन झुडूप तयार होते.","hi":"पत्तियां बहुत छोटी व झाड़ीदार होकर फल नहीं लगते।"},"prevention":{"en":"Control leafhopper vectors and remove weed hosts.","mr":"तुडतुडे नियंत्रण व तणमुक्त शेत.","hi":"फुदका नियंत्रण व खरपतवार हटाना।"},"management":{"en":"Uproot affected plants early.","mr":"रोगट झाडे तात्काळ उपटा.","hi":"प्रभावित पौधे तुरंत उखाड़ें।"}}],"pests":[{"name":{"en":"Shoot & Fruit Borer (Leucinodes orbonalis)","mr":"शेंडा व फळ पोखरणारी अळी","hi":"तना एवं फल छेदक"},"symptoms":{"en":"Drooping wilted tender shoots and bored holes plugged with frass on fruits.","mr":"कोवळे शेंडे वाकतात व फळांवर विष्ठेने भरलेली छिद्रे दिसतात.","hi":"कोमल सिरे मुरझाकर झुकते हैं और फलों में विष्ठा से भरे छेद।"},"prevention":{"en":"Install 10–12 Leucinodes pheromone traps/acre; clip & destroy drooping shoots twice weekly!","mr":"एकरी १०–१२ कामगंध सापळे लावा; आठवड्यातून दोनदा वाकलेले शेंडे खुडून नष्ट करा!","hi":"10–12 फेरोमोन ट्रैप/एकड़ लगाएं; मुरझाए सिरे नियमित काटकर नष्ट करें।"},"management":{"en":"Never dump bored fruits in field; apply neem extract (5%) and consult KVK for safe IPM rotation.","mr":"किडलेली फळे खोल खड्ड्यात गाडा; निंबोळी अर्क व केव्हीके सल्ल्याने उपाय करा.","hi":"क्षतिग्रस्त फल खेत में न फेंकें; नीम अर्क व KVK IPM अपनाएं।"}}]},"harvest":{"durationDays":{"min":140,"max":185,"label":"140–185 days (first picking 55–65 DAT)"},"indicators":{"en":"Fruits reach tender, bright, glossy marketable size before seeds harden inside.","mr":"फळे कोवळी, चमकदार व योग्य आकाराची झाल्यावर (बिया कठीण होण्यापूर्वी) तोडणी करा.","hi":"फल कोमल, चमकदार व बीज सख्त होने से पहले तुड़ाई करें।"},"expectedYieldPerAcre":{"en":"120–180 quintals/acre (12–18 tonnes/acre)","mr":"१२०–१८० क्विंटल/एकर (१२–१८ टन/एकर)","hi":"120–180 क्विंटल/एकड़ (12–18 टन/एकड़)","minQuintal":120,"maxQuintal":180},"storageInstructions":{"en":"Pack gently in ventilated crates/baskets in shade; market within 2–3 days.","mr":"सावलीत प्रतवारी करून हवादार क्रेटमध्ये भरून तात्काळ विक्रीस पाठवा.","hi":"छाया में छंटाई कर हवादार क्रेट में भरें और शीघ्र मंडी भेजें।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","West Bengal","Odisha","Bihar","Gujarat","Karnataka","Andhra Pradesh","Uttar Pradesh","Tamil Nadu"],"preferredIrrigation":["drip","borewell","canal"],"minFarmSizeRecommendedAcres":0.25}}'::jsonb, 'ICAR-IIHR / MPKV Rahuri Vegetable Package'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Manjari Gota / Phule Harit', 'OPV', '150–180',
  'Maharashtra, West Bengal, Odisha, Bihar',
  '80–120 g/acre (F1 hybrids); 150–200 g/acre (OPV)',
  280, '10 g packet',
  '₹/10 g pack', 'Indicative retail range',
  '{"traits":"MPKV Rahuri popular round striped/green varieties"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'brinjal'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Arka Anand / Arka Harshitha', 'F1 Hybrid (IIHR)', '160–180',
  'Maharashtra, West Bengal, Odisha, Bihar',
  '80–120 g/acre (F1 hybrids); 150–200 g/acre (OPV)',
  280, '10 g packet',
  '₹/10 g pack', 'Indicative retail range',
  '{"traits":"Bacterial wilt resistant"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'brinjal'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Pusa Purple Long / Kalpataru', 'OPV / Hybrid', '150–170',
  'Maharashtra, West Bengal, Odisha, Bihar',
  '80–120 g/acre (F1 hybrids); 150–200 g/acre (OPV)',
  280, '10 g packet',
  '₹/10 g pack', 'Indicative retail range',
  '{"traits":"High yield, tender fruits"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'brinjal'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Good drainage avoids bacterial wilt and collar rot.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचल्यास मर रोग वाढतो; निचरा ठेवा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव से उकठा रोग बढ़ता है; निकास रखें।'
FROM public.crop_knowledge WHERE slug = 'brinjal'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Deep ploughing + 2 harrowings; raised beds or ridges & furrows at 75–90 cm. Incorporate well-decomposed farmyard manure or compost (8 tonnes FYM/acre + Neem cake (200 kg/acre) + Azospirillum & PSB). Ideal soil pH: 5.5–7.5.', 'खोल नांगरट करून ७५–९० सें.मी. अंतरावर सरी-वरंबे किंवा बेड तयार करा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (८ टन शेणखत/एकर + निंबोळी पेंड (२०० किलो)). आदर्श मातीचा सामू (pH): 5.5–7.5.', 'गहरी जुताई कर 75–90 सेमी दूरी पर मेड़ या बेड तैयार करें। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (8 टन गोबर खाद/एकड़ + नीम खली)। उपयुक्त मिट्टी का pH: 5.5–7.5।'
FROM public.crop_knowledge WHERE slug = 'brinjal'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (80–120 g/acre (F1 hybrids); 150–200 g/acre (OPV)). Recommended varieties: Manjari Gota / Phule Harit, Arka Anand / Arka Harshitha, Pusa Purple Long / Kalpataru. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (८०–१२० ग्रॅम/एकर (संकरित); १५०–२०० ग्रॅम (सुधारित)). शिफारस केलेले वाण: Manjari Gota / Phule Harit, Arka Anand / Arka Harshitha, Pusa Purple Long / Kalpataru. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (80–120 ग्राम/एकड़ (संकर); 150–200 ग्राम (उन्नत))। अनुशंसित किस्में: Manjari Gota / Phule Harit, Arka Anand / Arka Harshitha, Pusa Purple Long / Kalpataru। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'brinjal'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Treat seeds with Trichoderma (4 g/kg) and raise nursery on solarized beds.', 'ट्रायकोडर्मा (४ ग्रॅम/किलो) बीजप्रक्रिया करून गादीवाफ्यावर रोपे तयार करा.', 'ट्राइकोडर्मा से बीजोपचार कर उठी हुई क्यारी में नर्सरी तैयार करें।'
FROM public.crop_knowledge WHERE slug = 'brinjal'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (June–July (Kharif); Oct–Nov (Rabi); Jan–Feb (Summer))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during June–July (Kharif); Oct–Nov (Rabi); Jan–Feb (Summer) at spacing 75–90 × 60 cm (transplant 30–35 day seedlings) and depth 1 cm in nursery. Expected emergence in 6–9 days (nursery); transplant at 30–35 days.', 'जून–जुलै; ऑक्टो–नोव्हें; जाने–फेब्रु मध्ये ७५–९० × ६० सें.मी. (३०–३५ दिवसांची रोपे) अंतरावर आणि रोपवाटिकेत १ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 6–9 days (nursery); transplant at 30–35 days.', 'जून–जुलाई; अक्तूबर–नवंबर; जनवरी–फरवरी में 75–90 × 60 सेमी (30–35 दिन की पौध) की दूरी और नर्सरी में 1 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 6–9 days (nursery); transplant at 30–35 days।'
FROM public.crop_knowledge WHERE slug = 'brinjal'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Moderate (550–700 mm; regular moisture prevents bitter/tough fruits). Preferred methods: Drip + Mulch / Furrow. Avoid both moisture stress during flowering and prolonged waterlogging.', 'मध्यम (५५०–७०० मि.मी.; नियमित पाण्यामुळे फळे मऊ व चमकदार राहतात). योग्य पद्धती: ठिबक + मल्चिंग / सरी. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'मध्यम (550–700 मिमी; नियमित नमी से फल कोमल रहते हैं)। उपयुक्त विधियां: ड्रिप + मल्च / नाली। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'brinjal'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–77)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR guideline: ~50–60 kg N, 25–30 kg P2O5, 25–30 kg K2O per acre in split doses. Adjust per Soil Health Card. Key nutrients: Nitrogen, Phosphorus, Potassium, Magnesium, Boron.', 'ICAR शिफारस: ~५०–६० किलो नत्र, २५–३० किलो स्फुरद, २५–३० किलो पालाश प्रति एकर. महत्त्वाची पोषकद्रव्ये: नत्र, स्फुरद, पालाश, मॅग्नेशियम.', 'ICAR दिशानिर्देश: ~50–60 किग्रा N, 25–30 किग्रा P2O5, 25–30 किग्रा K2O/एकड़। प्रमुख पोषक तत्व: नाइट्रोजन, फास्फोरस, पोटाश, मैग्नीशियम।'
FROM public.crop_knowledge WHERE slug = 'brinjal'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'brinjal'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–148 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Bacterial Wilt & Phomopsis Blight, Little Leaf of Brinjal and Shoot & Fruit Borer (Leucinodes orbonalis). Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. जिवाणूजन्य मर व फळकूज, पाने लहान होणे (लिटल लीफ) आणि शेंडा व फळ पोखरणारी अळी साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। जीवाणु उकठा व फल सड़न, बैंगन का छोटी पत्ती रोग तथा तना एवं फल छेदक की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'brinjal'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 59–130',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'brinjal'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 140–185',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Fruits reach tender, bright, glossy marketable size before seeds harden inside. Expected yield estimate: 120–180 quintals/acre (12–18 tonnes/acre).', 'फळे कोवळी, चमकदार व योग्य आकाराची झाल्यावर (बिया कठीण होण्यापूर्वी) तोडणी करा. अपेक्षित उत्पादन अंदाज: १२०–१८० क्विंटल/एकर (१२–१८ टन/एकर).', 'फल कोमल, चमकदार व बीज सख्त होने से पहले तुड़ाई करें। अनुमानित उपज: 120–180 क्विंटल/एकड़ (12–18 टन/एकड़)।'
FROM public.crop_knowledge WHERE slug = 'brinjal'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Pack gently in ventilated crates/baskets in shade; market within 2–3 days.', 'सावलीत प्रतवारी करून हवादार क्रेटमध्ये भरून तात्काळ विक्रीस पाठवा.', 'छाया में छंटाई कर हवादार क्रेट में भरें और शीघ्र मंडी भेजें।'
FROM public.crop_knowledge WHERE slug = 'brinjal'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'cabbage', 'Cabbage', 'कोबी', 'पत्ता गोभी (बंद गोभी)',
  'Brassica oleracea var. capitata', 'vegetables', 'Brassicaceae',
  '/assets/crops/cabbage.svg', ARRAY['Rabi', 'Kharif']::TEXT[], ARRAY['Alluvial Soil', 'Medium Black', 'Sandy Loam', 'Clay Loam']::TEXT[],
  6, 7, 'moderate',
  65, 95,
  ARRAY['kobi', 'patta gobhi', 'band gobhi', 'brassica oleracea']::TEXT[], '{"shortDescription":{"en":"Cool-season leafy head vegetable grown in Rabi and mild Kharif hills/plateaus with high market turnover.","mr":"थंड हवामानातील प्रमुख भाजीपाला पीक; घट्ट गड्डा तयार होण्यासाठी थंड वातावरण उत्तम.","hi":"ठंडे मौसम की प्रमुख पत्तेदार सब्जी फसल।"},"season":{"seasons":["Rabi","Kharif"],"bestSowingMonths":{"en":"Sept–Nov (Rabi); June–July (Western MH/Hills)","mr":"सप्टें–नोव्हें (रब्बी); जून–जुलै (पावसाळी पट्टा)","hi":"सितंबर–नवंबर (रबी); जून–जुलाई (पर्वतीय/पठारी क्षेत्र)"},"temperatureC":{"min":15,"max":24,"label":"15–22°C optimal for tight heads"},"climate":{"en":"Cool moist climate; >28°C causes loose heads and high diamondback moth pressure.","mr":"थंड हवामानात गड्डे घट्ट व वजनदार बनतात.","hi":"ठंडे मौसम में ठोस गांठें बनती हैं; >28°C पर कीट प्रकोप बढ़ता है।"},"regionalVariations":{"en":"Pune/Nashik/Satara grow round-year except peak April–May heat; North plains grow Oct–Feb.","mr":"पुणे, नाशिक व सातारा पट्ट्यात ऑक्टो–मार्च तसेच खरीपात लागवड.","hi":"उत्तर भारत में अक्तूबर–फरवरी; महाराष्ट्र पठार में खरीफ व रबी।"}},"soil":{"suitableTypes":["Alluvial Soil","Medium Black","Sandy Loam","Clay Loam"],"suitableTypesLabel":{"en":"Fertile, well-drained Sandy Loam to Medium Black Soils","mr":"सुपीक, सेंद्रिय युक्त व निचऱ्याची मध्यम जमीन","hi":"उपजाऊ, अच्छी जल निकास वाली दोमट व मध्यम मिट्टी"},"phMin":6,"phMax":7,"soilPreparation":{"en":"Fine tilth with raised beds or ridges & furrows at 45–60 cm.","mr":"जमीन भुसभुशीत करून ४५–६० सें.मी. वर सऱ्या किंवा गादीवाफे करा.","hi":"बारीक जुताई कर 45–60 सेमी पर मेड़ या क्यारियां बनाएं।"},"drainage":{"en":"Avoid waterlogging to prevent black rot and clubroot.","mr":"पाणी साचल्यास काळा कुजवा वाढतो; निचरा ठेवा.","hi":"जलभराव से ब्लैक रॉट बढ़ता है; उचित निकास रखें।"}},"seedInfo":{"quantityPerAcre":{"en":"120–150 g/acre (F1 hybrids); 200–250 g/acre (OPV)","mr":"१२०–१५० ग्रॅम/एकर (संकरित); २००–२५० ग्रॅम (सुधारित)","hi":"120–150 ग्राम/एकड़ (संकर); 200–250 ग्राम (उन्नत)"},"treatment":{"en":"Hot-water seed treatment (50°C for 25 min) or KVK-advised bio-treatment prevents black rot.","mr":"काळा कुजवा टाळण्यासाठी गरम पाण्याची (५०°C, २५ मिनिटे) किंवा केव्हीके बीजप्रक्रिया करा.","hi":"ब्लैक रॉट से बचाव हेतु गर्म पानी (50°C, 25 मिनट) या KVK बीजोपचार करें।"},"spacing":{"en":"45 × 45 cm or 60 × 45 cm","mr":"४५ × ४५ सें.मी. किंवा ६० × ४५ सें.मी.","hi":"45 × 45 सेमी या 60 × 45 सेमी"},"depth":{"en":"1 cm in nursery","mr":"रोपवाटिकेत १ सें.मी.","hi":"नर्सरी में 1 सेमी"},"germinationDays":{"min":4,"max":6,"label":"4–6 days (nursery); transplant at 25–30 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":2400,"maxInrPerAcre":5200,"packNote":{"en":"Indicative F1 hybrid seed ~₹220–400 per 10 g pack (12–15 packs/acre)","mr":"अंदाजे संकरित बियाणे ~₹२२०–४०० प्रति १० ग्रॅम पॅक","hi":"अनुमानित संकर बीज ~₹220–400 प्रति 10 ग्राम पैक"},"retailPrices":[{"variety":"F1 Hybrid Cabbage","packSize":"10 g packet","approxPriceInr":320,"unit":"₹/10 g pack","note":"Indicative retail range"}]}},"waterAndFertilizer":{"waterLevel":"moderate","waterRequirementMm":"380–500 mm","waterLabel":{"en":"Moderate (380–500 mm; uneven watering at head maturity splits heads)","mr":"मध्यम (३८०–५०० मि.मी.; गड्डा भरताना अनियमित पाण्याने गड्डे तडकतात)","hi":"मध्यम (380–500 मिमी; असमान सिंचाई से गांठें फटती हैं)"},"irrigationMethods":{"en":"Drip / Micro-sprinkler / Furrow","mr":"ठिबक / सूक्ष्म तुषार / सरी","hi":"ड्रिप / स्प्रिंकलर / नाली"},"fertilizerRecommendation":{"en":"ICAR guideline: ~48–60 kg N, 24 kg P2O5, 24 kg K2O per acre + Boron/Molybdenum where deficient. Adjust per Soil Health Card.","mr":"ICAR शिफारस: ~४८–६० किलो नत्र, २४ किलो स्फुरद, २४ किलो पालाश प्रति एकर.","hi":"ICAR दिशानिर्देश: ~48–60 किग्रा N, 24 किग्रा P2O5, 24 किग्रा K2O/एकड़।"},"organicOptions":{"en":"8 tonnes FYM/acre + Vermicompost + Azotobacter & PSB","mr":"८ टन शेणखत/एकर + गांडूळखत","hi":"8 टन गोबर खाद/एकड़ + केंचुआ खाद"},"importantNutrients":{"en":"Nitrogen, Phosphorus, Potassium, Boron, Calcium","mr":"नत्र, स्फुरद, पालाश, बोरॉन, कॅल्शियम","hi":"नाइट्रोजन, फास्फोरस, पोटाश, बोरॉन, कैल्शियम"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Black Rot (Xanthomonas)","mr":"काळा कुजवा (ब्लॅक रॉट)","hi":"काला सड़न रोग (ब्लैक रॉट)"},"symptoms":{"en":"V-shaped yellow lesions from leaf margins with blackened veins.","mr":"पानांच्या कडेपासून इंग्रजी V आकाराचे पिवळे डाग व काळ्या शिरा.","hi":"पत्तियों के किनारों से V-आकार के पीले धब्बे व काली नसें।"},"prevention":{"en":"Hot-water seed treatment, 3-year non-brassica rotation, clean nursery.","mr":"गरम पाण्याची बीजप्रक्रिया व ३ वर्षे पीक फेरपालट.","hi":"गर्म पानी बीजोपचार व 3 वर्षीय गैर-गोभी फसल चक्र।"},"management":{"en":"Avoid working in wet foliage; consult KVK for copper management.","mr":"ओल्या शेतात काम टाळा व केव्हीके सल्ला घ्या.","hi":"गीले खेत में काम न करें व KVK सलाह लें।"}}],"pests":[{"name":{"en":"Diamondback Moth (DBM) & Cabbage Butterfly","mr":"चौकोनी ठिपक्याचा पतंग (डीबीएम) व अळी","hi":"डायमंडबैक मॉथ व गोभी तितली की इल्ली"},"symptoms":{"en":"Green wriggling caterpillars eat window holes in outer & inner leaves.","mr":"हिरव्या अळ्या पानांना असंख्य छिद्रे पाडतात.","hi":"हरी सुंडियां पत्तियों में छेद करती हैं।"},"prevention":{"en":"Indian mustard trap crop (2 rows every 25 rows cabbage), pheromone traps (4–5/acre).","mr":"मोहरी सापळा पीक (२५:२ ओळी) व कामगंध सापळे लावा.","hi":"सरसों ट्रैप फसल (25:2 कतार) व फेरोमोन ट्रैप लगाएं।"},"management":{"en":"Spray Bacillus thuringiensis (Bt) / 5% NSKE at early instar; follow KVK IPM.","mr":"सुरुवातीला बीटी (Bt) / ५% निंबोळी अर्क वापरा; केव्हीके मार्गदर्शन घ्या.","hi":"शुरुआत में Bt / 5% नीम अर्क व KVK IPM अपनाएं।"}},{"name":{"en":"Aphids (Mustard/Cabbage Aphid)","mr":"मावा","hi":"माहू (चेपा)"},"symptoms":{"en":"Waxy grey-green colonies inside curled leaves.","mr":"पानांच्या गाभ्यात माव्याची वसाहत व चिकटा.","hi":"पत्तियों के भीतर मटमैले माहू की कॉलोनी।"},"prevention":{"en":"Yellow sticky traps and timely weeding.","mr":"पिवळे चिकट सापळे.","hi":"पीले चिपचिपे ट्रैप।"},"management":{"en":"Neem soap spray or KVK-advised control well before harvest.","mr":"निंबोळी अर्क किंवा कापणीपूर्वी केव्हीके सल्ल्याने सुरक्षित उपाय.","hi":"नीम साबुन स्प्रे या KVK सलाह।"}}]},"harvest":{"durationDays":{"min":65,"max":95,"label":"65–95 days after transplanting"},"indicators":{"en":"Heads become firm, compact, and shiny; do not delay or heads burst.","mr":"गड्डा घट्ट व चमकदार झाल्यावर लगेच कापणी करा (उशीर केल्यास गड्डा फुटतो).","hi":"गांठ ठोस व चमकदार होते ही कटाई करें (देरी से गांठ फटती है)।"},"expectedYieldPerAcre":{"en":"100–160 quintals/acre (10–16 tonnes/acre)","mr":"१००–१६० क्विंटल/एकर (१०–१६ टन/एकर)","hi":"100–160 क्विंटल/एकड़ (10–16 टन/एकड़)","minQuintal":100,"maxQuintal":160},"storageInstructions":{"en":"Trim excess outer leaves leaving 2–3 wrapper leaves for transit protection; market fresh.","mr":"संरक्षणासाठी २–३ बाहेरील पाने ठेवून कापा व तात्काळ बाजारात पाठवा.","hi":"सुरक्षा हेतु 2–3 बाहरी पत्ते छोड़कर काटें और शीघ्र मंडी भेजें।"}},"suitabilityProfile":{"suitableStates":["West Bengal","Odisha","Bihar","Maharashtra","Gujarat","Assam","Karnataka","Uttar Pradesh","Himachal Pradesh"],"preferredIrrigation":["drip","sprinkler","borewell"],"minFarmSizeRecommendedAcres":0.25}}'::jsonb, 'ICAR-IIVR Varanasi / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Golden Acre / Pride of India', 'Early OPV', '65–75 DAT',
  'West Bengal, Odisha, Bihar, Maharashtra',
  '120–150 g/acre (F1 hybrids); 200–250 g/acre (OPV)',
  320, '10 g packet',
  '₹/10 g pack', 'Indicative retail range',
  '{"traits":"Compact 1–1.5 kg heads"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'cabbage'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Green Express / Saint / Bahar', 'F1 Hybrid', '65–75 DAT',
  'West Bengal, Odisha, Bihar, Maharashtra',
  '120–150 g/acre (F1 hybrids); 200–250 g/acre (OPV)',
  320, '10 g packet',
  '₹/10 g pack', 'Indicative retail range',
  '{"traits":"Firm uniform dark-green heads"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'cabbage'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Pusa Drumhead', 'Late OPV', '85–95 DAT',
  'West Bengal, Odisha, Bihar, Maharashtra',
  '120–150 g/acre (F1 hybrids); 200–250 g/acre (OPV)',
  320, '10 g packet',
  '₹/10 g pack', 'Indicative retail range',
  '{"traits":"Large flat heads"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'cabbage'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Avoid waterlogging to prevent black rot and clubroot.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचल्यास काळा कुजवा वाढतो; निचरा ठेवा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव से ब्लैक रॉट बढ़ता है; उचित निकास रखें।'
FROM public.crop_knowledge WHERE slug = 'cabbage'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Fine tilth with raised beds or ridges & furrows at 45–60 cm. Incorporate well-decomposed farmyard manure or compost (8 tonnes FYM/acre + Vermicompost + Azotobacter & PSB). Ideal soil pH: 6–7.', 'जमीन भुसभुशीत करून ४५–६० सें.मी. वर सऱ्या किंवा गादीवाफे करा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (८ टन शेणखत/एकर + गांडूळखत). आदर्श मातीचा सामू (pH): 6–7.', 'बारीक जुताई कर 45–60 सेमी पर मेड़ या क्यारियां बनाएं। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (8 टन गोबर खाद/एकड़ + केंचुआ खाद)। उपयुक्त मिट्टी का pH: 6–7।'
FROM public.crop_knowledge WHERE slug = 'cabbage'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (120–150 g/acre (F1 hybrids); 200–250 g/acre (OPV)). Recommended varieties: Golden Acre / Pride of India, Green Express / Saint / Bahar, Pusa Drumhead. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (१२०–१५० ग्रॅम/एकर (संकरित); २००–२५० ग्रॅम (सुधारित)). शिफारस केलेले वाण: Golden Acre / Pride of India, Green Express / Saint / Bahar, Pusa Drumhead. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (120–150 ग्राम/एकड़ (संकर); 200–250 ग्राम (उन्नत))। अनुशंसित किस्में: Golden Acre / Pride of India, Green Express / Saint / Bahar, Pusa Drumhead। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'cabbage'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Hot-water seed treatment (50°C for 25 min) or KVK-advised bio-treatment prevents black rot.', 'काळा कुजवा टाळण्यासाठी गरम पाण्याची (५०°C, २५ मिनिटे) किंवा केव्हीके बीजप्रक्रिया करा.', 'ब्लैक रॉट से बचाव हेतु गर्म पानी (50°C, 25 मिनट) या KVK बीजोपचार करें।'
FROM public.crop_knowledge WHERE slug = 'cabbage'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (Sept–Nov (Rabi); June–July (Western MH/Hills))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during Sept–Nov (Rabi); June–July (Western MH/Hills) at spacing 45 × 45 cm or 60 × 45 cm and depth 1 cm in nursery. Expected emergence in 4–6 days (nursery); transplant at 25–30 days.', 'सप्टें–नोव्हें (रब्बी); जून–जुलै (पावसाळी पट्टा) मध्ये ४५ × ४५ सें.मी. किंवा ६० × ४५ सें.मी. अंतरावर आणि रोपवाटिकेत १ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 4–6 days (nursery); transplant at 25–30 days.', 'सितंबर–नवंबर (रबी); जून–जुलाई (पर्वतीय/पठारी क्षेत्र) में 45 × 45 सेमी या 60 × 45 सेमी की दूरी और नर्सरी में 1 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 4–6 days (nursery); transplant at 25–30 days।'
FROM public.crop_knowledge WHERE slug = 'cabbage'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Moderate (380–500 mm; uneven watering at head maturity splits heads). Preferred methods: Drip / Micro-sprinkler / Furrow. Avoid both moisture stress during flowering and prolonged waterlogging.', 'मध्यम (३८०–५०० मि.मी.; गड्डा भरताना अनियमित पाण्याने गड्डे तडकतात). योग्य पद्धती: ठिबक / सूक्ष्म तुषार / सरी. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'मध्यम (380–500 मिमी; असमान सिंचाई से गांठें फटती हैं)। उपयुक्त विधियां: ड्रिप / स्प्रिंकलर / नाली। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'cabbage'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–36)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR guideline: ~48–60 kg N, 24 kg P2O5, 24 kg K2O per acre + Boron/Molybdenum where deficient. Adjust per Soil Health Card. Key nutrients: Nitrogen, Phosphorus, Potassium, Boron, Calcium.', 'ICAR शिफारस: ~४८–६० किलो नत्र, २४ किलो स्फुरद, २४ किलो पालाश प्रति एकर. महत्त्वाची पोषकद्रव्ये: नत्र, स्फुरद, पालाश, बोरॉन, कॅल्शियम.', 'ICAR दिशानिर्देश: ~48–60 किग्रा N, 24 किग्रा P2O5, 24 किग्रा K2O/एकड़। प्रमुख पोषक तत्व: नाइट्रोजन, फास्फोरस, पोटाश, बोरॉन, कैल्शियम।'
FROM public.crop_knowledge WHERE slug = 'cabbage'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'cabbage'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–76 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Black Rot (Xanthomonas) and Diamondback Moth (DBM) & Cabbage Butterfly, Aphids (Mustard/Cabbage Aphid). Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. काळा कुजवा (ब्लॅक रॉट) आणि चौकोनी ठिपक्याचा पतंग (डीबीएम) व अळी, मावा साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। काला सड़न रोग (ब्लैक रॉट) तथा डायमंडबैक मॉथ व गोभी तितली की इल्ली, माहू (चेपा) की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'cabbage'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 27–67',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'cabbage'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 65–95',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Heads become firm, compact, and shiny; do not delay or heads burst. Expected yield estimate: 100–160 quintals/acre (10–16 tonnes/acre).', 'गड्डा घट्ट व चमकदार झाल्यावर लगेच कापणी करा (उशीर केल्यास गड्डा फुटतो). अपेक्षित उत्पादन अंदाज: १००–१६० क्विंटल/एकर (१०–१६ टन/एकर).', 'गांठ ठोस व चमकदार होते ही कटाई करें (देरी से गांठ फटती है)। अनुमानित उपज: 100–160 क्विंटल/एकड़ (10–16 टन/एकड़)।'
FROM public.crop_knowledge WHERE slug = 'cabbage'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Trim excess outer leaves leaving 2–3 wrapper leaves for transit protection; market fresh.', 'संरक्षणासाठी २–३ बाहेरील पाने ठेवून कापा व तात्काळ बाजारात पाठवा.', 'सुरक्षा हेतु 2–3 बाहरी पत्ते छोड़कर काटें और शीघ्र मंडी भेजें।'
FROM public.crop_knowledge WHERE slug = 'cabbage'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'cauliflower', 'Cauliflower', 'फ्लॉवर (फुलकोबी)', 'फूलगोभी',
  'Brassica oleracea var. botrytis', 'vegetables', 'Brassicaceae',
  '/assets/crops/cauliflower.svg', ARRAY['Rabi', 'Kharif']::TEXT[], ARRAY['Alluvial Soil', 'Medium Black', 'Sandy Loam', 'Clay Loam']::TEXT[],
  6, 7, 'moderate',
  65, 110,
  ARRAY['phool gobhi', 'gobhi', 'flower', 'phulkobi', 'brassica']::TEXT[], '{"shortDescription":{"en":"High-value winter cole crop requiring temperature-matched varieties for snowy-white compact curds.","mr":"पांढराशुभ्र घट्ट गड्डा मिळवण्यासाठी हवामानानुसार वाण निवड आवश्यक असणारे भाजीपाला पीक.","hi":"सफेद व ठोस फूल पाने के लिए तापमान-अनुकूल किस्म वाली प्रमुख गोभी फसल।"},"season":{"seasons":["Rabi","Kharif"],"bestSowingMonths":{"en":"July–Aug (Early); Sept–Oct (Mid); Nov (Late)","mr":"जुलै–ऑगस्ट (लवकर); सप्टें–ऑक्टो (मध्यम); नोव्हें (उशिरा)","hi":"जुलाई–अगस्त (अगेती); सितंबर–अक्तूबर (मध्यम); नवंबर (पछेती)"},"temperatureC":{"min":14,"max":25,"label":"15–22°C for curd formation (match maturity group!)"},"climate":{"en":"Very temperature-sensitive; sowing a winter variety in warm weather causes buttoning or leafy curds.","mr":"तापमानास अत्यंत संवेदनशील; हंगामानुसारच वाण निवडावा.","hi":"तापमान के प्रति संवेदनशील; मौसम अनुसार ही किस्म चुनें।"},"regionalVariations":{"en":"Bihar, West Bengal, UP, MP, Maharashtra (Pune/Nashik/Nagpur).","mr":"पुणे, नाशिक, सातारा व नागपूर पट्ट्यात मोठ्या प्रमाणावर लागवड.","hi":"बिहार, बंगाल, यूपी, मप्र और महाराष्ट्र प्रमुख उत्पादक हैं।"}},"soil":{"suitableTypes":["Alluvial Soil","Medium Black","Sandy Loam","Clay Loam"],"suitableTypesLabel":{"en":"Deep, rich Loamy to Medium Black Soils","mr":"खोल, कसदार पोयट्याची व मध्यम काळी जमीन","hi":"गहरी उपजाऊ दोमट व मध्यम काली मिट्टी"},"phMin":6,"phMax":7,"soilPreparation":{"en":"Fine tilth with high organic manure; form ridges/beds at 45–60 cm.","mr":"भरपूर शेणखत मिसळून ४५–६० सें.मी. वर सऱ्या किंवा गादीवाफे करा.","hi":"गोबर खाद मिलाकर 45–60 सेमी पर मेड़ या क्यारियां बनाएं।"},"drainage":{"en":"Requires clean drainage; avoid low pH (<5.5) where Molybdenum deficiency (whiptail) occurs.","mr":"निचरा चांगला हवा; आम्लधर्मी जमिनीत मॉलिब्डेनमची कमतरता येते.","hi":"उचित जल निकास आवश्यक; अम्लीय मिट्टी में मॉलिब्डेनम की कमी होती है।"}},"seedInfo":{"quantityPerAcre":{"en":"120–160 g/acre (F1 hybrids); 200–250 g/acre (OPV)","mr":"१२०–१६० ग्रॅम/एकर (संकरित); २००–२५० ग्रॅम (सुधारित)","hi":"120–160 ग्राम/एकड़ (संकर); 200–250 ग्राम (उन्नत)"},"treatment":{"en":"Hot-water seed treatment (50°C, 25 min) + Trichoderma nursery drench.","mr":"गरम पाण्याची बीजप्रक्रिया (५०°C, २५ मिनिटे) व रोपवाटिकेत ट्रायकोडर्मा वापरा.","hi":"गर्म पानी बीजोपचार (50°C, 25 मिनट) व नर्सरी में ट्राइकोडर्मा उपयोग करें।"},"spacing":{"en":"60 × 45 cm or 45 × 45 cm","mr":"६० × ४५ सें.मी. किंवा ४५ × ४५ सें.मी.","hi":"60 × 45 सेमी या 45 × 45 सेमी"},"depth":{"en":"1 cm in nursery","mr":"रोपवाटिकेत १ सें.मी.","hi":"नर्सरी में 1 सेमी"},"germinationDays":{"min":4,"max":6,"label":"4–6 days (nursery); transplant at 25–30 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":3000,"maxInrPerAcre":6500,"packNote":{"en":"Indicative F1 hybrid seed ~₹300–500 per 10 g pack (10–14 packs/acre)","mr":"अंदाजे संकरित बियाणे ~₹३००–५०० प्रति १० ग्रॅम पॅक","hi":"अनुमानित संकर बीज ~₹300–500 प्रति 10 ग्राम पैक"},"retailPrices":[{"variety":"F1 Hybrid Cauliflower","packSize":"10 g packet","approxPriceInr":420,"unit":"₹/10 g pack","note":"Indicative retail range"}]}},"waterAndFertilizer":{"waterLevel":"moderate","waterRequirementMm":"350–500 mm","waterLabel":{"en":"Moderate (350–500 mm; steady moisture prevents buttoning)","mr":"मध्यम (३५०–५०० मि.मी.; नियमित पाण्याने गड्डा चांगला पोसतो)","hi":"मध्यम (350–500 मिमी; नियमित नमी से फूल अच्छा बनता है)"},"irrigationMethods":{"en":"Drip / Furrow / Micro-sprinkler (before curd emergence)","mr":"ठिबक / सरी सिंचन","hi":"ड्रिप / नाली सिंचाई"},"fertilizerRecommendation":{"en":"ICAR guideline: ~50–60 kg N, 25–30 kg P2O5, 25–30 kg K2O per acre + Boron (prevents brown rot/hollow stem) & Molybdenum (whiptail). Adjust per Soil Health Card.","mr":"ICAR शिफारस: ~५०–६० किलो नत्र, २५–३० किलो स्फुरद, २५–३० किलो पालाश प्रति एकर + बोरॉन व मॉलिब्डेनम.","hi":"ICAR दिशानिर्देश: ~50–60 किग्रा N, 25–30 किग्रा P2O5, 25–30 किग्रा K2O/एकड़ + बोरॉन व मॉलिब्डेनम।"},"organicOptions":{"en":"8–10 tonnes FYM/acre + Azotobacter & PSB","mr":"८–१० टन शेणखत/एकर + अझोटोबॅक्टर","hi":"8–10 टन गोबर खाद/एकड़ + एजोटोबैक्टर"},"importantNutrients":{"en":"Boron, Molybdenum, Nitrogen, Potassium, Phosphorus","mr":"बोरॉन, मॉलिब्डेनम, नत्र, पालाश, स्फुरद","hi":"बोरॉन, मॉलिब्डेनम, नाइट्रोजन, पोटाश, फास्फोरस"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Black Rot & Alternaria Leaf Spot","mr":"काळा कुजवा व करपा","hi":"काला सड़न व अल्टरनेरिया धब्बा"},"symptoms":{"en":"V-shaped yellowing on leaf margins or dark concentric spots.","mr":"पानांच्या कडेवर V आकाराचे पिवळे डाग.","hi":"पत्तियों के किनारों पर V-आकार का पीलापन।"},"prevention":{"en":"Hot-water seed treatment and crop rotation.","mr":"गरम पाण्याची बीजप्रक्रिया व फेरपालट.","hi":"गर्म पानी बीजोपचार व फसल चक्र।"},"management":{"en":"Consult KVK for copper/fungicide guidance.","mr":"लक्षणे दिसताच केव्हीके सल्ला घ्या.","hi":"लक्षण दिखने पर KVK सलाह लें।"}}],"pests":[{"name":{"en":"Diamondback Moth & Tobacco Caterpillar","mr":"चौकोनी ठिपक्याचा पतंग व पाने खाणारी अळी","hi":"डायमंडबैक मॉथ व तंबाकू इल्ली"},"symptoms":{"en":"Holes in wrapper leaves and soiled curds.","mr":"पाने खाऊन गड्डे खराब करतात.","hi":"पत्तियों में छेद कर फूल को गंदा करती हैं।"},"prevention":{"en":"Mustard trap crop + pheromone traps.","mr":"मोहरी सापळा पीक व कामगंध सापळे.","hi":"सरसों ट्रैप फसल व फेरोमोन ट्रैप।"},"management":{"en":"Spray Bt or 5% neem extract early; consult KVK.","mr":"बीटी / ५% निंबोळी अर्क वापरा किंवा केव्हीके मार्गदर्शन घ्या.","hi":"शुरुआत में Bt / 5% नीम अर्क या KVK सलाह।"}}]},"harvest":{"durationDays":{"min":65,"max":110,"label":"65–110 days after transplanting (group-dependent)"},"indicators":{"en":"Curds are compact, bright white, and tight before florets begin separating (riciness).","mr":"गड्डा घट्ट व पांढराशुभ्र असतानाच कापा (फुलोरा विस्कळीत होण्यापूर्वी).","hi":"फूल ठोस व सफेद रहते ही कटाई करें (फैलने से पहले)।"},"expectedYieldPerAcre":{"en":"80–130 quintals/acre (8–13 tonnes/acre)","mr":"८०–१३० क्विंटल/एकर (८–१३ टन/एकर)","hi":"80–130 क्विंटल/एकड़ (8–13 टन/एकड़)","minQuintal":80,"maxQuintal":130},"storageInstructions":{"en":"Blanch curds with outer wrapper leaves 3–4 days before harvest to preserve whiteness; retain outer leaves during transport.","mr":"रंग पांढरा राहण्यासाठी काढणीपूर्वी ३–४ दिवस बाहेरील पानांनी गड्डा झाका व पानांसह बाजारात पाठवा.","hi":"सफेदी बनाए रखने के लिए कटाई से 3–4 दिन पहले पत्तियों से ढकें और पत्तियों सहित मंडी भेजें।"}},"suitabilityProfile":{"suitableStates":["West Bengal","Bihar","Uttar Pradesh","Madhya Pradesh","Maharashtra","Gujarat","Haryana","Odisha"],"preferredIrrigation":["drip","sprinkler","borewell"],"minFarmSizeRecommendedAcres":0.25}}'::jsonb, 'ICAR-IIVR Varanasi / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Pusa Meghna / Early Kunwari', 'Early Group', '60–70 DAT',
  'West Bengal, Bihar, Uttar Pradesh, Madhya Pradesh',
  '120–160 g/acre (F1 hybrids); 200–250 g/acre (OPV)',
  420, '10 g packet',
  '₹/10 g pack', 'Indicative retail range',
  '{"traits":"Tolerates 22–26°C early autumn"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'cauliflower'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Pusa Sharad / Pusa Hybrid-2', 'Mid Group', '75–85 DAT',
  'West Bengal, Bihar, Uttar Pradesh, Madhya Pradesh',
  '120–160 g/acre (F1 hybrids); 200–250 g/acre (OPV)',
  420, '10 g packet',
  '₹/10 g pack', 'Indicative retail range',
  '{"traits":"Compact white curd (16–20°C)"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'cauliflower'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Pusa Snowball K-1', 'Late Snowball', '90–105 DAT',
  'West Bengal, Bihar, Uttar Pradesh, Madhya Pradesh',
  '120–160 g/acre (F1 hybrids); 200–250 g/acre (OPV)',
  420, '10 g packet',
  '₹/10 g pack', 'Indicative retail range',
  '{"traits":"Snow-white curds in peak winter (10–16°C)"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'cauliflower'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Requires clean drainage; avoid low pH (<5.5) where Molybdenum deficiency (whiptail) occurs.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. निचरा चांगला हवा; आम्लधर्मी जमिनीत मॉलिब्डेनमची कमतरता येते.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। उचित जल निकास आवश्यक; अम्लीय मिट्टी में मॉलिब्डेनम की कमी होती है।'
FROM public.crop_knowledge WHERE slug = 'cauliflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Fine tilth with high organic manure; form ridges/beds at 45–60 cm. Incorporate well-decomposed farmyard manure or compost (8–10 tonnes FYM/acre + Azotobacter & PSB). Ideal soil pH: 6–7.', 'भरपूर शेणखत मिसळून ४५–६० सें.मी. वर सऱ्या किंवा गादीवाफे करा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (८–१० टन शेणखत/एकर + अझोटोबॅक्टर). आदर्श मातीचा सामू (pH): 6–7.', 'गोबर खाद मिलाकर 45–60 सेमी पर मेड़ या क्यारियां बनाएं। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (8–10 टन गोबर खाद/एकड़ + एजोटोबैक्टर)। उपयुक्त मिट्टी का pH: 6–7।'
FROM public.crop_knowledge WHERE slug = 'cauliflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (120–160 g/acre (F1 hybrids); 200–250 g/acre (OPV)). Recommended varieties: Pusa Meghna / Early Kunwari, Pusa Sharad / Pusa Hybrid-2, Pusa Snowball K-1. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (१२०–१६० ग्रॅम/एकर (संकरित); २००–२५० ग्रॅम (सुधारित)). शिफारस केलेले वाण: Pusa Meghna / Early Kunwari, Pusa Sharad / Pusa Hybrid-2, Pusa Snowball K-1. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (120–160 ग्राम/एकड़ (संकर); 200–250 ग्राम (उन्नत))। अनुशंसित किस्में: Pusa Meghna / Early Kunwari, Pusa Sharad / Pusa Hybrid-2, Pusa Snowball K-1। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'cauliflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Hot-water seed treatment (50°C, 25 min) + Trichoderma nursery drench.', 'गरम पाण्याची बीजप्रक्रिया (५०°C, २५ मिनिटे) व रोपवाटिकेत ट्रायकोडर्मा वापरा.', 'गर्म पानी बीजोपचार (50°C, 25 मिनट) व नर्सरी में ट्राइकोडर्मा उपयोग करें।'
FROM public.crop_knowledge WHERE slug = 'cauliflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (July–Aug (Early); Sept–Oct (Mid); Nov (Late))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during July–Aug (Early); Sept–Oct (Mid); Nov (Late) at spacing 60 × 45 cm or 45 × 45 cm and depth 1 cm in nursery. Expected emergence in 4–6 days (nursery); transplant at 25–30 days.', 'जुलै–ऑगस्ट (लवकर); सप्टें–ऑक्टो (मध्यम); नोव्हें (उशिरा) मध्ये ६० × ४५ सें.मी. किंवा ४५ × ४५ सें.मी. अंतरावर आणि रोपवाटिकेत १ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 4–6 days (nursery); transplant at 25–30 days.', 'जुलाई–अगस्त (अगेती); सितंबर–अक्तूबर (मध्यम); नवंबर (पछेती) में 60 × 45 सेमी या 45 × 45 सेमी की दूरी और नर्सरी में 1 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 4–6 days (nursery); transplant at 25–30 days।'
FROM public.crop_knowledge WHERE slug = 'cauliflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Moderate (350–500 mm; steady moisture prevents buttoning). Preferred methods: Drip / Furrow / Micro-sprinkler (before curd emergence). Avoid both moisture stress during flowering and prolonged waterlogging.', 'मध्यम (३५०–५०० मि.मी.; नियमित पाण्याने गड्डा चांगला पोसतो). योग्य पद्धती: ठिबक / सरी सिंचन. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'मध्यम (350–500 मिमी; नियमित नमी से फूल अच्छा बनता है)। उपयुक्त विधियां: ड्रिप / नाली सिंचाई। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'cauliflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–36)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR guideline: ~50–60 kg N, 25–30 kg P2O5, 25–30 kg K2O per acre + Boron (prevents brown rot/hollow stem) & Molybdenum (whiptail). Adjust per Soil Health Card. Key nutrients: Boron, Molybdenum, Nitrogen, Potassium, Phosphorus.', 'ICAR शिफारस: ~५०–६० किलो नत्र, २५–३० किलो स्फुरद, २५–३० किलो पालाश प्रति एकर + बोरॉन व मॉलिब्डेनम. महत्त्वाची पोषकद्रव्ये: बोरॉन, मॉलिब्डेनम, नत्र, पालाश, स्फुरद.', 'ICAR दिशानिर्देश: ~50–60 किग्रा N, 25–30 किग्रा P2O5, 25–30 किग्रा K2O/एकड़ + बोरॉन व मॉलिब्डेनम। प्रमुख पोषक तत्व: बोरॉन, मॉलिब्डेनम, नाइट्रोजन, पोटाश, फास्फोरस।'
FROM public.crop_knowledge WHERE slug = 'cauliflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'cauliflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–88 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Black Rot & Alternaria Leaf Spot and Diamondback Moth & Tobacco Caterpillar. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. काळा कुजवा व करपा आणि चौकोनी ठिपक्याचा पतंग व पाने खाणारी अळी साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। काला सड़न व अल्टरनेरिया धब्बा तथा डायमंडबैक मॉथ व तंबाकू इल्ली की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'cauliflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 27–77',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'cauliflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 65–110',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Curds are compact, bright white, and tight before florets begin separating (riciness). Expected yield estimate: 80–130 quintals/acre (8–13 tonnes/acre).', 'गड्डा घट्ट व पांढराशुभ्र असतानाच कापा (फुलोरा विस्कळीत होण्यापूर्वी). अपेक्षित उत्पादन अंदाज: ८०–१३० क्विंटल/एकर (८–१३ टन/एकर).', 'फूल ठोस व सफेद रहते ही कटाई करें (फैलने से पहले)। अनुमानित उपज: 80–130 क्विंटल/एकड़ (8–13 टन/एकड़)।'
FROM public.crop_knowledge WHERE slug = 'cauliflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Blanch curds with outer wrapper leaves 3–4 days before harvest to preserve whiteness; retain outer leaves during transport.', 'रंग पांढरा राहण्यासाठी काढणीपूर्वी ३–४ दिवस बाहेरील पानांनी गड्डा झाका व पानांसह बाजारात पाठवा.', 'सफेदी बनाए रखने के लिए कटाई से 3–4 दिन पहले पत्तियों से ढकें और पत्तियों सहित मंडी भेजें।'
FROM public.crop_knowledge WHERE slug = 'cauliflower'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'okra', 'Okra (Lady Finger / Bhindi)', 'भेंडी', 'भिंडी',
  'Abelmoschus esculentus', 'vegetables', 'Malvaceae',
  '/assets/crops/okra.svg', ARRAY['Kharif', 'Zaid']::TEXT[], ARRAY['Black Soil', 'Medium Black', 'Sandy Loam', 'Alluvial Soil', 'Red Soil']::TEXT[],
  6, 7.5, 'moderate',
  90, 115,
  ARRAY['bhindi', 'bhendi', 'lady finger', 'abelmoschus', 'arka anamika']::TEXT[], '{"shortDescription":{"en":"Fast-growing Kharif and Summer warm-season vegetable giving regular cash income every 2–3 days.","mr":"उबदार हवामानात झपाट्याने वाढणारे व दर २–३ दिवसांनी उत्पन्न देणारे भाजीपाला पीक.","hi":"गर्म मौसम में तेजी से बढ़ने वाली सब्जी फसल, जिससे हर 2–3 दिन में तुड़ाई मिलती है।"},"season":{"seasons":["Kharif","Zaid"],"bestSowingMonths":{"en":"June–July (Kharif); Feb–March (Summer)","mr":"जून–जुलै (खरीप); फेब्रु–मार्च (उन्हाळी)","hi":"जून–जुलाई (खरीफ); फरवरी–मार्च (गर्मी)"},"temperatureC":{"min":22,"max":36,"label":"22–36°C (seed fails to germinate <16°C)"},"climate":{"en":"Warm humid climate; frost intolerant.","mr":"उबदार व दमट हवामान; थंडीत वाढ थांबते.","hi":"गर्म व आर्द्र जलवायु; पाले व ठंड में वृद्धि रुकती है।"},"regionalVariations":{"en":"Grown across Maharashtra, Gujarat, WB, Bihar, UP, AP, and TN in Kharif and Summer.","mr":"संपूर्ण महाराष्ट्रात खरीप व उन्हाळी हंगामात भेंडी घेतली जाते.","hi":"महाराष्ट्र, गुजरात, बंगाल, बिहार और यूपी में खरीफ व गर्मी में उगाई जाती है।"}},"soil":{"suitableTypes":["Black Soil","Medium Black","Sandy Loam","Alluvial Soil","Red Soil"],"suitableTypesLabel":{"en":"Well-drained Sandy Loam to Medium Black Soils","mr":"उत्तम निचऱ्याची हलकी ते मध्यम काळी जमीन","hi":"अच्छी जल निकास वाली दोमट से मध्यम काली मिट्टी"},"phMin":6,"phMax":7.5,"soilPreparation":{"en":"1 ploughing + 2 harrowings; form ridges & furrows at 45–60 cm.","mr":"१ नांगरट व २ कुळवण्या करून ४५–६० सें.मी. वर सऱ्या पाडा.","hi":"1 जुताई व 2 हैरो चलाकर 45–60 सेमी पर मेड़ें बनाएं।"},"drainage":{"en":"Avoid waterlogged patches.","mr":"पाणी साचू देऊ नका.","hi":"जलभराव से बचें।"}},"seedInfo":{"quantityPerAcre":{"en":"2–3 kg/acre (Summer/Hybrids); 4–5 kg/acre (Kharif OPV)","mr":"२–३ किलो/एकर (उन्हाळी/संकरित); ४–५ किलो (खरीप)","hi":"2–3 किग्रा/एकड़ (गर्मी/संकर); 4–5 किग्रा (खरीफ)"},"treatment":{"en":"Soak seeds in lukewarm water for 12 hours for faster germination, shade-dry, and treat with Trichoderma (4 g/kg).","mr":"लवकर उगवणीसाठी १२ तास कोमट पाण्यात भिजवून सावलीत सुकवा व ट्रायकोडर्मा लावा.","hi":"शीघ्र अंकुरण हेतु 12 घंटे गुनगुने पानी में भिगोकर छाया में सुखाएं व ट्राइकोडर्मा उपचार करें।"},"spacing":{"en":"45 × 30 cm (Summer) or 60 × 30 cm (Kharif)","mr":"४५ × ३० सें.मी. (उन्हाळी) किंवा ६० × ३० सें.मी. (खरीप)","hi":"45 × 30 सेमी (गर्मी) या 60 × 30 सेमी (खरीफ)"},"depth":{"en":"2–3 cm","mr":"२–३ सें.मी.","hi":"2–3 सेमी"},"germinationDays":{"min":5,"max":8,"label":"5–8 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":1400,"maxInrPerAcre":4200,"packNote":{"en":"Indicative OPV ~₹350–500/kg; F1 hybrids ~₹1,400–2,000/kg","mr":"अंदाजे सुधारित बियाणे ~₹३५०–५००/किलो; संकरित ~₹१,४००–२,०००/किलो","hi":"अनुमानित उन्नत बीज ~₹350–500/किग्रा; संकर ~₹1,400–2,000/किग्रा"},"retailPrices":[{"variety":"Hybrid Okra (F1)","packSize":"500 g pack","approxPriceInr":950,"unit":"₹/500 g pack","note":"Indicative retail range"}]}},"waterAndFertilizer":{"waterLevel":"moderate","waterRequirementMm":"400–550 mm","waterLabel":{"en":"Moderate (400–550 mm; every 4–6 days in Summer for tender pods)","mr":"मध्यम (४००–५०० मि.मी.; उन्हाळ्यात दर ४–६ दिवसांनी पाणी)","hi":"मध्यम (400–550 मिमी; गर्मी में हर 4–6 दिन सिंचाई)"},"irrigationMethods":{"en":"Drip / Furrow","mr":"ठिबक / सरी सिंचन","hi":"ड्रिप / नाली सिंचाई"},"fertilizerRecommendation":{"en":"ICAR guideline: ~40 kg N, 20 kg P2O5, 20 kg K2O per acre (50% N basal, 50% N at 30 DAS). Adjust per Soil Health Card.","mr":"ICAR शिफारस: ~४० किलो नत्र, २० किलो स्फुरद, २० किलो पालाश प्रति एकर.","hi":"ICAR दिशानिर्देश: ~40 किग्रा N, 20 किग्रा P2O5, 20 किग्रा K2O/एकड़।"},"organicOptions":{"en":"6 tonnes FYM/acre + Azospirillum & PSB","mr":"६ टन शेणखत/एकर + अझोस्पिरिलम व पीएसबी","hi":"6 टन गोबर खाद/एकड़ + एजोस्पिरिलम व PSB"},"importantNutrients":{"en":"Nitrogen, Phosphorus, Potassium, Magnesium","mr":"नत्र, स्फुरद, पालाश, मॅग्नेशियम","hi":"नाइट्रोजन, फास्फोरस, पोटाश, मैग्नीशियम"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Yellow Vein Mosaic Virus (YVMV)","mr":"पिवळा शिरा मोझॅक (केवडा)","hi":"पीत शिरा मोजेक (YVMV)"},"symptoms":{"en":"Yellowing of leaf veins turning entire leaf pale yellow; stunted yellowish fruits.","mr":"पानांच्या शिरा पिवळ्या होऊन संपूर्ण पान व शेंगा पिवळसर होतात.","hi":"पत्तियों की नसें पीली होकर पूरी पत्ती व फल पीले पड़ जाते हैं।"},"prevention":{"en":"Grow YVMV-tolerant hybrids/OPVs and control whitefly from day 10.","mr":"रोगप्रतिकारक वाण वापरा व पांढरी माशी नियंत्रित ठेवा.","hi":"रोधी किस्में बोएं व सफेद मक्खी रोकें।"},"management":{"en":"Uproot early affected plants and place yellow sticky traps.","mr":"सुरुवातीची रोगट झाडे उपटून टाका व पिवळे सापळे लावा.","hi":"प्रारंभिक रोगी पौधे उखाड़ें व पीले ट्रैप लगाएं।"}},{"name":{"en":"Powdery Mildew","mr":"भुरी रोग","hi":"चूर्णिल आसिता"},"symptoms":{"en":"White powdery patches on leaf undersides and upper surfaces.","mr":"पानांवर पांढरी भुकटी जमा होते.","hi":"पत्तियों पर सफेद पाउडर जैसी परत।"},"prevention":{"en":"Proper spacing and avoiding dense shade.","mr":"योग्य अंतर ठेवा.","hi":"उचित पौध दूरी रखें।"},"management":{"en":"Consult KVK for safe sulphur/bio-control between pickings.","mr":"तोडणी सुरू असल्याने केव्हीके सल्ल्याने कमी अवशेष कालावधीचा उपाय करा.","hi":"नियमित तुड़ाई के कारण KVK से सुरक्षित उपाय पूछें।"}}],"pests":[{"name":{"en":"Shoot & Fruit Borer (Earias spp.)","mr":"शेंडा व फळ पोखरणारी अळी","hi":"तना एवं फल छेदक"},"symptoms":{"en":"Drooping shoots and curved/bored okra pods.","mr":"शेंडे वाळतात व भेंडी वाकडी होऊन छिद्रे पडतात.","hi":"टहनियां मुरझाती हैं व भिंडी टेढ़ी होकर छेद दिखते हैं।"},"prevention":{"en":"Clip affected shoots, install pheromone traps (4–5/acre), remove wild Malvaceae weeds.","mr":"वाकलेले शेंडे खुडून नष्ट करा व कामगंध सापळे लावा.","hi":"मुरझाए सिरे नष्ट करें व फेरोमोन ट्रैप लगाएं।"},"management":{"en":"Spray 5% neem extract after picking; strictly observe waiting period for any KVK spray.","mr":"तोडणीनंतर ५% निंबोळी अर्क फवारा; केव्हीके सल्ल्यानेच प्रतीक्षा कालावधी पाळून औषध वापरा.","hi":"तुड़ाई के बाद 5% नीम अर्क छिड़कें; प्रतीक्षा अवधि का ध्यान रखें।"}}]},"harvest":{"durationDays":{"min":90,"max":115,"label":"90–115 days (picking starts 45–50 DAS)"},"indicators":{"en":"Pick 7–10 cm long tender pods every 2–3 days before they turn fibrous.","mr":"दर २–३ दिवसांनी ७–१० सें.मी. कोवळी भेंडी तोडा (जून होऊ देऊ नका).","hi":"हर 2–3 दिन में 7–10 सेमी लंबी कोमल भिंडी तोड़ें (रेशेदार न होने दें)।"},"expectedYieldPerAcre":{"en":"40–60 quintals/acre (4–6 tonnes/acre)","mr":"४०–६० क्विंटल/एकर (४–६ टन/एकर)","hi":"40–60 क्विंटल/एकड़ (4–6 टन/एकड़)","minQuintal":40,"maxQuintal":60},"storageInstructions":{"en":"Sort gently (avoid bruising), sprinkle light mist/keep in ventilated baskets, market same or next day.","mr":"हवादार टोपलीत/क्रेटमध्ये भरून १–२ दिवसांत बाजारात पाठवा.","hi":"हवादार टोकरियों में भरकर 1–2 दिन में मंडी भेजें।"}},"suitabilityProfile":{"suitableStates":["West Bengal","Bihar","Odisha","Gujarat","Maharashtra","Andhra Pradesh","Uttar Pradesh","Assam"],"preferredIrrigation":["drip","borewell","canal"],"minFarmSizeRecommendedAcres":0.25}}'::jsonb, 'ICAR-IIVR / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Arka Anamika', 'YVMV Tolerant OPV', '95–105',
  'West Bengal, Bihar, Odisha, Gujarat',
  '2–3 kg/acre (Summer/Hybrids); 4–5 kg/acre (Kharif OPV)',
  950, '500 g pack',
  '₹/500 g pack', 'Indicative retail range',
  '{"traits":"Dark green tender fruits"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'okra'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Phule Utkarsha / Parbhani Kranti', 'OPV', '95–105',
  'West Bengal, Bihar, Odisha, Gujarat',
  '2–3 kg/acre (Summer/Hybrids); 4–5 kg/acre (Kharif OPV)',
  950, '500 g pack',
  '₹/500 g pack', 'Indicative retail range',
  '{"traits":"SAU Maharashtra YVMV tolerant varieties"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'okra'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Radhika / Samrat F1', 'Hybrid', '100–115',
  'West Bengal, Bihar, Odisha, Gujarat',
  '2–3 kg/acre (Summer/Hybrids); 4–5 kg/acre (Kharif OPV)',
  950, '500 g pack',
  '₹/500 g pack', 'Indicative retail range',
  '{"traits":"High yield, continuous picking"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'okra'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Avoid waterlogged patches.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचू देऊ नका.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव से बचें।'
FROM public.crop_knowledge WHERE slug = 'okra'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  '1 ploughing + 2 harrowings; form ridges & furrows at 45–60 cm. Incorporate well-decomposed farmyard manure or compost (6 tonnes FYM/acre + Azospirillum & PSB). Ideal soil pH: 6–7.5.', '१ नांगरट व २ कुळवण्या करून ४५–६० सें.मी. वर सऱ्या पाडा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (६ टन शेणखत/एकर + अझोस्पिरिलम व पीएसबी). आदर्श मातीचा सामू (pH): 6–7.5.', '1 जुताई व 2 हैरो चलाकर 45–60 सेमी पर मेड़ें बनाएं। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (6 टन गोबर खाद/एकड़ + एजोस्पिरिलम व PSB)। उपयुक्त मिट्टी का pH: 6–7.5।'
FROM public.crop_knowledge WHERE slug = 'okra'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (2–3 kg/acre (Summer/Hybrids); 4–5 kg/acre (Kharif OPV)). Recommended varieties: Arka Anamika, Phule Utkarsha / Parbhani Kranti, Radhika / Samrat F1. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (२–३ किलो/एकर (उन्हाळी/संकरित); ४–५ किलो (खरीप)). शिफारस केलेले वाण: Arka Anamika, Phule Utkarsha / Parbhani Kranti, Radhika / Samrat F1. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (2–3 किग्रा/एकड़ (गर्मी/संकर); 4–5 किग्रा (खरीफ))। अनुशंसित किस्में: Arka Anamika, Phule Utkarsha / Parbhani Kranti, Radhika / Samrat F1। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'okra'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Soak seeds in lukewarm water for 12 hours for faster germination, shade-dry, and treat with Trichoderma (4 g/kg).', 'लवकर उगवणीसाठी १२ तास कोमट पाण्यात भिजवून सावलीत सुकवा व ट्रायकोडर्मा लावा.', 'शीघ्र अंकुरण हेतु 12 घंटे गुनगुने पानी में भिगोकर छाया में सुखाएं व ट्राइकोडर्मा उपचार करें।'
FROM public.crop_knowledge WHERE slug = 'okra'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (June–July (Kharif); Feb–March (Summer))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during June–July (Kharif); Feb–March (Summer) at spacing 45 × 30 cm (Summer) or 60 × 30 cm (Kharif) and depth 2–3 cm. Expected emergence in 5–8 days.', 'जून–जुलै (खरीप); फेब्रु–मार्च (उन्हाळी) मध्ये ४५ × ३० सें.मी. (उन्हाळी) किंवा ६० × ३० सें.मी. (खरीप) अंतरावर आणि २–३ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 5–8 days.', 'जून–जुलाई (खरीफ); फरवरी–मार्च (गर्मी) में 45 × 30 सेमी (गर्मी) या 60 × 30 सेमी (खरीफ) की दूरी और 2–3 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 5–8 days।'
FROM public.crop_knowledge WHERE slug = 'okra'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Moderate (400–550 mm; every 4–6 days in Summer for tender pods). Preferred methods: Drip / Furrow. Avoid both moisture stress during flowering and prolonged waterlogging.', 'मध्यम (४००–५०० मि.मी.; उन्हाळ्यात दर ४–६ दिवसांनी पाणी). योग्य पद्धती: ठिबक / सरी सिंचन. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'मध्यम (400–550 मिमी; गर्मी में हर 4–6 दिन सिंचाई)। उपयुक्त विधियां: ड्रिप / नाली सिंचाई। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'okra'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–50)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR guideline: ~40 kg N, 20 kg P2O5, 20 kg K2O per acre (50% N basal, 50% N at 30 DAS). Adjust per Soil Health Card. Key nutrients: Nitrogen, Phosphorus, Potassium, Magnesium.', 'ICAR शिफारस: ~४० किलो नत्र, २० किलो स्फुरद, २० किलो पालाश प्रति एकर. महत्त्वाची पोषकद्रव्ये: नत्र, स्फुरद, पालाश, मॅग्नेशियम.', 'ICAR दिशानिर्देश: ~40 किग्रा N, 20 किग्रा P2O5, 20 किग्रा K2O/एकड़। प्रमुख पोषक तत्व: नाइट्रोजन, फास्फोरस, पोटाश, मैग्नीशियम।'
FROM public.crop_knowledge WHERE slug = 'okra'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'okra'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–92 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Yellow Vein Mosaic Virus (YVMV), Powdery Mildew and Shoot & Fruit Borer (Earias spp.). Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. पिवळा शिरा मोझॅक (केवडा), भुरी रोग आणि शेंडा व फळ पोखरणारी अळी साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। पीत शिरा मोजेक (YVMV), चूर्णिल आसिता तथा तना एवं फल छेदक की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'okra'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 38–81',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'okra'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 90–115',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Pick 7–10 cm long tender pods every 2–3 days before they turn fibrous. Expected yield estimate: 40–60 quintals/acre (4–6 tonnes/acre).', 'दर २–३ दिवसांनी ७–१० सें.मी. कोवळी भेंडी तोडा (जून होऊ देऊ नका). अपेक्षित उत्पादन अंदाज: ४०–६० क्विंटल/एकर (४–६ टन/एकर).', 'हर 2–3 दिन में 7–10 सेमी लंबी कोमल भिंडी तोड़ें (रेशेदार न होने दें)। अनुमानित उपज: 40–60 क्विंटल/एकड़ (4–6 टन/एकड़)।'
FROM public.crop_knowledge WHERE slug = 'okra'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Sort gently (avoid bruising), sprinkle light mist/keep in ventilated baskets, market same or next day.', 'हवादार टोपलीत/क्रेटमध्ये भरून १–२ दिवसांत बाजारात पाठवा.', 'हवादार टोकरियों में भरकर 1–2 दिन में मंडी भेजें।'
FROM public.crop_knowledge WHERE slug = 'okra'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'watermelon', 'Watermelon', 'कलिंगड (टरबूज)', 'तरबूज',
  'Citrullus lanatus', 'fruits', 'Cucurbitaceae',
  '/assets/crops/watermelon.svg', ARRAY['Zaid', 'Kharif']::TEXT[], ARRAY['Sandy Loam', 'Alluvial Soil', 'Red Soil', 'Medium Black']::TEXT[],
  6, 7.2, 'moderate',
  75, 95,
  ARRAY['kalingad', 'tarbuj', 'tarbooz', 'citrullus', 'sugar baby']::TEXT[], '{"shortDescription":{"en":"Short-duration Summer/Zaid cucurbit fruit crop yielding high returns with drip & mulching.","mr":"उन्हाळी हंगामात ठिबक व मल्चिंगवर कमी दिवसांत (७५–९० दिवस) भरपूर नफा देणारे पीक.","hi":"गर्मी (जायद) में ड्रिप व मल्चिंग के साथ 75–90 दिनों में अच्छी आय देने वाली फल फसल।"},"season":{"seasons":["Zaid","Kharif"],"bestSowingMonths":{"en":"Dec–Feb (Summer peak); June–July (dry-zone Kharif)","mr":"डिसें–फेब्रु (उन्हाळी मुख्य); जून–जुलै","hi":"दिसंबर–फरवरी (गर्मी मुख्य); जून–जुलाई"},"temperatureC":{"min":24,"max":36,"label":"24–35°C (high sunshine increases sweetness Brix)"},"climate":{"en":"Warm, dry, sunny climate; rains at ripening lower sweetness and cause fruit cracking.","mr":"उबदार व कोरडे सूर्यप्रकाशित हवामान गोडव्यासाठी उत्तम.","hi":"गर्म, शुष्क और धूप वाला मौसम मिठास (ब्रिक्स) बढ़ाता है।"},"regionalVariations":{"en":"Maharashtra (Solapur/Nashik/Sangli), UP riverbeds, AP, Karnataka, and Rajasthan.","mr":"सोलापूर, नाशिक, सांगली व नगर जिल्ह्यांत उन्हाळी कलिंगड मोठ्या प्रमाणावर घेतले जाते.","hi":"यूपी, महाराष्ट्र, कर्नाटक, आंध्र और राजस्थान प्रमुख उत्पादक हैं।"}},"soil":{"suitableTypes":["Sandy Loam","Alluvial Soil","Red Soil","Medium Black"],"suitableTypesLabel":{"en":"Deep, well-drained Sandy Loam & Riverbed Alluvial Soils","mr":"उत्तम निचऱ्याची वाळूमिश्रित पोयट्याची व नदीकाठची जमीन","hi":"गहरी, अच्छी जल निकास वाली बलुई दोमट व नदी कछार मिट्टी"},"phMin":6,"phMax":7.2,"soilPreparation":{"en":"Form raised beds at 2–2.5 m row spacing with inline drip and silver-black plastic mulch.","mr":"२ ते २.५ मीटर अंतरावर गादीवाफे, इनलाईन ठिबक व चंदेरी-काळे मल्चिंग वापरा.","hi":"2–2.5 मीटर दूरी पर बेड बनाकर ड्रिप व सिल्वर-ब्लैक मल्च बिछाएं।"},"drainage":{"en":"Roots rot quickly under stagnant water; ensure thorough drainage.","mr":"पाणी साचल्यास मुळे सडतात; निचरा ठेवा.","hi":"जलभराव से जड़ें सड़ जाती हैं; उत्तम निकास आवश्यक।"}},"seedInfo":{"quantityPerAcre":{"en":"350–500 g/acre (F1 hybrids); 1–1.2 kg/acre (OPV)","mr":"३५०–५०० ग्रॅम/एकर (संकरित); १–१.२ किलो (सुधारित)","hi":"350–500 ग्राम/एकड़ (संकर); 1–1.2 किग्रा (उन्नत)"},"treatment":{"en":"Pre-soak seeds 6–8 hours and treat with Trichoderma (4 g/kg) before direct dibbling or protray sowing.","mr":"बियाणे ६–८ तास भिजवून ट्रायकोडर्मा प्रक्रिया करून टोकण किंवा रोप लागवड करा.","hi":"बीजों को 6–8 घंटे भिगोकर ट्राइकोडर्मा उपचार के बाद बुवाई या प्रो-ट्रे में लगाएं।"},"spacing":{"en":"200–250 × 60–90 cm","mr":"२००–२५० × ६०–९० सें.मी.","hi":"200–250 × 60–90 सेमी"},"depth":{"en":"2–3 cm","mr":"२–३ सें.मी.","hi":"2–3 सेमी"},"germinationDays":{"min":4,"max":7,"label":"4–7 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":3500,"maxInrPerAcre":7500,"packNote":{"en":"Indicative F1 hybrid seed ~₹450–850 per 50 g pouch (~8–10 pouches/acre)","mr":"अंदाजे संकरित बियाणे ~₹४५०–८५० प्रति ५० ग्रॅम पाकीट","hi":"अनुमानित संकर बीज ~₹450–850 प्रति 50 ग्राम पैकेट"},"retailPrices":[{"variety":"F1 Hybrid Watermelon (Icebox/Striped)","packSize":"50 g packet","approxPriceInr":650,"unit":"₹/50 g pack","note":"Indicative retail range"}]}},"waterAndFertilizer":{"waterLevel":"moderate","waterRequirementMm":"400–550 mm","waterLabel":{"en":"Moderate (400–550 mm; reduce/stop irrigation 7–10 days before harvest to boost sweetness)","mr":"मध्यम (४००–५०० मि.मी.; काढणीपूर्वी ७–१० दिवस पाणी कमी करा म्हणजे गोडवा वाढेल)","hi":"मध्यम (400–550 मिमी; कटाई से 7–10 दिन पहले सिंचाई कम करें ताकि मिठास बढ़े)"},"irrigationMethods":{"en":"Drip + Mulch (strongly recommended)","mr":"ठिबक + मल्चिंग पेपर","hi":"ड्रिप + मल्चिंग"},"fertilizerRecommendation":{"en":"ICAR guideline: ~40–48 kg N, 24 kg P2O5, 32–40 kg K2O per acre (potash & boron boost Brix/sweetness). Adjust per Soil Health Card.","mr":"ICAR शिफारस: ~४०–४८ किलो नत्र, २४ किलो स्फुरद, ३२–४० किलो पालाश प्रति एकर (फळ पोसताना पालाश व बोरॉन उपयुक्त).","hi":"ICAR दिशानिर्देश: ~40–48 किग्रा N, 24 किग्रा P2O5, 32–40 किग्रा K2O/एकड़।"},"organicOptions":{"en":"6–8 tonnes FYM/acre + Vermicompost + Neem cake + Azotobacter & PSB","mr":"६–८ टन शेणखत/एकर + गांडूळखत + निंबोळी पेंड","hi":"6–8 टन गोबर खाद/एकड़ + केंचुआ खाद + नीम खली"},"importantNutrients":{"en":"Potassium, Boron, Calcium, Nitrogen, Phosphorus","mr":"पालाश, बोरॉन, कॅल्शियम, नत्र, स्फुरद","hi":"पोटाश, बोरॉन, कैल्शियम, नाइट्रोजन, फास्फोरस"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Downy Mildew & Powdery Mildew","mr":"केवडा व भुरी रोग","hi":"तुलासिता व चूर्णिल आसिता"},"symptoms":{"en":"Yellow angular spots on upper leaves (Downy) or white powder (Powdery).","mr":"पानांवर पिवळे कोनीय ठिपके (केवडा) किंवा पांढरी भुकटी (भुरी).","hi":"पत्तियों पर पीले कोणीय धब्बे या सफेद चूर्ण।"},"prevention":{"en":"Drip irrigation (keeps foliage dry) and good air circulation.","mr":"ठिबक सिंचन वापरा (पाने ओली होऊ देऊ नका).","hi":"ड्रिप सिंचाई से पत्तियों को सूखा रखें।"},"management":{"en":"Consult KVK at first symptoms.","mr":"सुरुवातीची लक्षणे दिसताच केव्हीके सल्ला घ्या.","hi":"प्रारंभिक लक्षण पर KVK सलाह लें।"}},{"name":{"en":"Bud Necrosis / Mosaic Virus","mr":"बड नेक्रोसिस व मोझॅक विषाणू","hi":"बड नेक्रोसिस व मोजेक वायरस"},"symptoms":{"en":"Necrosis of growing tips, mottled curled leaves, misshapen fruits.","mr":"शेंडे करपणे, पाने पिवळसर-चुरगळणे.","hi":"कोमल सिरे सूखना, पत्तियां सिकुड़ना व फल टेढ़े होना।"},"prevention":{"en":"Silver mulch + blue/yellow sticky traps for thrips/aphids.","mr":"चंदेरी मल्चिंग व निळे/पिवळे सापळे.","hi":"सिल्वर मल्च व नीले/पीले ट्रैप।"},"management":{"en":"Uproot infected vines early.","mr":"रोगट वेल सुरुवातीसच उपटून टाका.","hi":"संक्रमित बेलें शुरुआत में ही उखाड़ दें।"}}],"pests":[{"name":{"en":"Fruit Fly & Red Pumpkin Beetle","mr":"फळमाशी व तांबडा भुंगा","hi":"फल मक्खी व लाल कद्दू भृंग"},"symptoms":{"en":"Maggots rot fruits from inside after sting; beetles chew young cotyledons.","mr":"फळमाशीच्या डंखाने फळ आत सडते; भुंगे कोवळी पाने खातात.","hi":"फल मक्खी डंक मारकर फल सड़ाती है; भृंग नए पत्ते खाते हैं।"},"prevention":{"en":"Install 6–8 Cue-lure fruit fly traps/acre at flowering! Keep honeybees safe during morning pollination.","mr":"फुलोऱ्यापासून एकरी ६–८ क्यू-ल्युर फळमाशी सापळे लावा! सकाळी मधमाश्यांच्या वेळेत फवारणी टाळा.","hi":"फूल आने पर 6–8 क्यू-ल्योर फल मक्खी ट्रैप लगाएं; सुबह परागण समय स्प्रे न करें।"},"management":{"en":"Collect and bury stung fruits; use bait traps per KVK.","mr":"डंख मारलेली फळे नष्ट करा व कामगंध/विषारी आमिष सापळे वापरा.","hi":"संक्रमित फल दबाएं और KVK अनुसार ट्रैप उपयोग करें।"}}]},"harvest":{"durationDays":{"min":75,"max":95,"label":"75–95 days"},"indicators":{"en":"Tendril nearest fruit stalk dries brown, ground spot turns creamy-yellow, dull hollow sound on thumping.","mr":"फळाजवळची दोरी (तंतू) वाळते, जमिनीला लागलेला भाग पिवळसर होतो व वाजवल्यास दबलेला आवाज येतो.","hi":"फल के पास का तंतु सूख जाता है, जमीन से लगा हिस्सा पीला पड़ता है और थपथपाने पर भारी आवाज आती है।"},"expectedYieldPerAcre":{"en":"120–180 quintals/acre (12–18 tonnes/acre)","mr":"१२०–१८० क्विंटल/एकर (१२–१८ टन/एकर)","hi":"120–180 क्विंटल/एकड़ (12–18 टन/एकड़)","minQuintal":120,"maxQuintal":180},"storageInstructions":{"en":"Harvest with 2–3 cm stalk; avoid sun-scald by covering harvested piles with paddy straw; transport cushioned.","mr":"२–३ सें.मी. देठ ठेवून कापा; पेंढ्याने झाकून थंड सावलीत ठेवा.","hi":"2–3 सेमी डंठल सहित तोड़ें, पुआल से ढकें व सुरक्षित परिवहन करें।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Uttar Pradesh","Karnataka","Andhra Pradesh","Rajasthan","Gujarat","Madhya Pradesh","Odisha"],"preferredIrrigation":["drip","borewell"],"minFarmSizeRecommendedAcres":0.5}}'::jsonb, 'ICAR-IIHR Bengaluru / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Sugar Baby / Arka Manik', 'OPV', '80–90',
  'Maharashtra, Uttar Pradesh, Karnataka, Andhra Pradesh',
  '350–500 g/acre (F1 hybrids); 1–1.2 kg/acre (OPV)',
  650, '50 g packet',
  '₹/50 g pack', 'Indicative retail range',
  '{"traits":"Sweet dark-green / striped fruits"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'watermelon'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Kiran / Melody / Madhubala', 'F1 Icebox / Black', '75–85',
  'Maharashtra, Uttar Pradesh, Karnataka, Andhra Pradesh',
  '350–500 g/acre (F1 hybrids); 1–1.2 kg/acre (OPV)',
  650, '50 g packet',
  '₹/50 g pack', 'Indicative retail range',
  '{"traits":"High TSS (11–13% Brix), uniform 3–5 kg fruits"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'watermelon'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Namdhari NS 295 / Bahubali', 'F1 Striped Jumbo', '80–90',
  'Maharashtra, Uttar Pradesh, Karnataka, Andhra Pradesh',
  '350–500 g/acre (F1 hybrids); 1–1.2 kg/acre (OPV)',
  650, '50 g packet',
  '₹/50 g pack', 'Indicative retail range',
  '{"traits":"Long transport keeping quality"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'watermelon'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Roots rot quickly under stagnant water; ensure thorough drainage.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचल्यास मुळे सडतात; निचरा ठेवा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव से जड़ें सड़ जाती हैं; उत्तम निकास आवश्यक।'
FROM public.crop_knowledge WHERE slug = 'watermelon'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Form raised beds at 2–2.5 m row spacing with inline drip and silver-black plastic mulch. Incorporate well-decomposed farmyard manure or compost (6–8 tonnes FYM/acre + Vermicompost + Neem cake + Azotobacter & PSB). Ideal soil pH: 6–7.2.', '२ ते २.५ मीटर अंतरावर गादीवाफे, इनलाईन ठिबक व चंदेरी-काळे मल्चिंग वापरा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (६–८ टन शेणखत/एकर + गांडूळखत + निंबोळी पेंड). आदर्श मातीचा सामू (pH): 6–7.2.', '2–2.5 मीटर दूरी पर बेड बनाकर ड्रिप व सिल्वर-ब्लैक मल्च बिछाएं। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (6–8 टन गोबर खाद/एकड़ + केंचुआ खाद + नीम खली)। उपयुक्त मिट्टी का pH: 6–7.2।'
FROM public.crop_knowledge WHERE slug = 'watermelon'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (350–500 g/acre (F1 hybrids); 1–1.2 kg/acre (OPV)). Recommended varieties: Sugar Baby / Arka Manik, Kiran / Melody / Madhubala, Namdhari NS 295 / Bahubali. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (३५०–५०० ग्रॅम/एकर (संकरित); १–१.२ किलो (सुधारित)). शिफारस केलेले वाण: Sugar Baby / Arka Manik, Kiran / Melody / Madhubala, Namdhari NS 295 / Bahubali. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (350–500 ग्राम/एकड़ (संकर); 1–1.2 किग्रा (उन्नत))। अनुशंसित किस्में: Sugar Baby / Arka Manik, Kiran / Melody / Madhubala, Namdhari NS 295 / Bahubali। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'watermelon'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Pre-soak seeds 6–8 hours and treat with Trichoderma (4 g/kg) before direct dibbling or protray sowing.', 'बियाणे ६–८ तास भिजवून ट्रायकोडर्मा प्रक्रिया करून टोकण किंवा रोप लागवड करा.', 'बीजों को 6–8 घंटे भिगोकर ट्राइकोडर्मा उपचार के बाद बुवाई या प्रो-ट्रे में लगाएं।'
FROM public.crop_knowledge WHERE slug = 'watermelon'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (Dec–Feb (Summer peak); June–July (dry-zone Kharif))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during Dec–Feb (Summer peak); June–July (dry-zone Kharif) at spacing 200–250 × 60–90 cm and depth 2–3 cm. Expected emergence in 4–7 days.', 'डिसें–फेब्रु (उन्हाळी मुख्य); जून–जुलै मध्ये २००–२५० × ६०–९० सें.मी. अंतरावर आणि २–३ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 4–7 days.', 'दिसंबर–फरवरी (गर्मी मुख्य); जून–जुलाई में 200–250 × 60–90 सेमी की दूरी और 2–3 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 4–7 days।'
FROM public.crop_knowledge WHERE slug = 'watermelon'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Moderate (400–550 mm; reduce/stop irrigation 7–10 days before harvest to boost sweetness). Preferred methods: Drip + Mulch (strongly recommended). Avoid both moisture stress during flowering and prolonged waterlogging.', 'मध्यम (४००–५०० मि.मी.; काढणीपूर्वी ७–१० दिवस पाणी कमी करा म्हणजे गोडवा वाढेल). योग्य पद्धती: ठिबक + मल्चिंग पेपर. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'मध्यम (400–550 मिमी; कटाई से 7–10 दिन पहले सिंचाई कम करें ताकि मिठास बढ़े)। उपयुक्त विधियां: ड्रिप + मल्चिंग। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'watermelon'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–41)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR guideline: ~40–48 kg N, 24 kg P2O5, 32–40 kg K2O per acre (potash & boron boost Brix/sweetness). Adjust per Soil Health Card. Key nutrients: Potassium, Boron, Calcium, Nitrogen, Phosphorus.', 'ICAR शिफारस: ~४०–४८ किलो नत्र, २४ किलो स्फुरद, ३२–४० किलो पालाश प्रति एकर (फळ पोसताना पालाश व बोरॉन उपयुक्त). महत्त्वाची पोषकद्रव्ये: पालाश, बोरॉन, कॅल्शियम, नत्र, स्फुरद.', 'ICAR दिशानिर्देश: ~40–48 किग्रा N, 24 किग्रा P2O5, 32–40 किग्रा K2O/एकड़। प्रमुख पोषक तत्व: पोटाश, बोरॉन, कैल्शियम, नाइट्रोजन, फास्फोरस।'
FROM public.crop_knowledge WHERE slug = 'watermelon'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'watermelon'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–76 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Downy Mildew & Powdery Mildew, Bud Necrosis / Mosaic Virus and Fruit Fly & Red Pumpkin Beetle. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. केवडा व भुरी रोग, बड नेक्रोसिस व मोझॅक विषाणू आणि फळमाशी व तांबडा भुंगा साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। तुलासिता व चूर्णिल आसिता, बड नेक्रोसिस व मोजेक वायरस तथा फल मक्खी व लाल कद्दू भृंग की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'watermelon'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 32–67',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'watermelon'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 75–95',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Tendril nearest fruit stalk dries brown, ground spot turns creamy-yellow, dull hollow sound on thumping. Expected yield estimate: 120–180 quintals/acre (12–18 tonnes/acre).', 'फळाजवळची दोरी (तंतू) वाळते, जमिनीला लागलेला भाग पिवळसर होतो व वाजवल्यास दबलेला आवाज येतो. अपेक्षित उत्पादन अंदाज: १२०–१८० क्विंटल/एकर (१२–१८ टन/एकर).', 'फल के पास का तंतु सूख जाता है, जमीन से लगा हिस्सा पीला पड़ता है और थपथपाने पर भारी आवाज आती है। अनुमानित उपज: 120–180 क्विंटल/एकड़ (12–18 टन/एकड़)।'
FROM public.crop_knowledge WHERE slug = 'watermelon'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Harvest with 2–3 cm stalk; avoid sun-scald by covering harvested piles with paddy straw; transport cushioned.', '२–३ सें.मी. देठ ठेवून कापा; पेंढ्याने झाकून थंड सावलीत ठेवा.', '2–3 सेमी डंठल सहित तोड़ें, पुआल से ढकें व सुरक्षित परिवहन करें।'
FROM public.crop_knowledge WHERE slug = 'watermelon'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'garlic', 'Garlic', 'लसूण', 'लहसुन',
  'Allium sativum', 'spices', 'Amaryllidaceae',
  '/assets/crops/garlic.svg', ARRAY['Rabi']::TEXT[], ARRAY['Medium Black', 'Alluvial Soil', 'Sandy Loam', 'Black Soil']::TEXT[],
  6, 7.5, 'moderate',
  130, 155,
  ARRAY['lasun', 'lahsun', 'lehsun', 'allium sativum', 'godavari']::TEXT[], '{"shortDescription":{"en":"High-value Rabi spice bulb crop propagated vegetatively from uniform healthy cloves.","mr":"रब्बी हंगामातील फायदेशीर मसाला कंद पीक; निरोगी व टपोऱ्या पाकळ्यांपासून लागवड.","hi":"रबी की उच्च मूल्य वाली मसाला फसल, जिसकी रोपाई स्वस्थ कलियों से की जाती है।"},"season":{"seasons":["Rabi"],"bestSowingMonths":{"en":"October to November","mr":"ऑक्टोबर ते नोव्हेंबर","hi":"अक्तूबर से नवंबर"},"temperatureC":{"min":12,"max":25,"label":"12–22°C vegetative; 25–28°C curing"},"climate":{"en":"Cool, dry winter for bulb formation and dry weather at harvest.","mr":"थंड व कोरडा हिवाळा कंद पोसण्यासाठी उत्तम.","hi":"कंद बनने हेतु ठंडी और पकते समय शुष्क जलवायु।"},"regionalVariations":{"en":"Madhya Pradesh (Mandsaur/Neemuch), Rajasthan, Gujarat, UP, and Maharashtra (Pune/Nashik/Satara).","mr":"मध्य प्रदेश, राजस्थान व महाराष्ट्रात पुणे/नाशिक/सातारा जिल्ह्यांत रब्बी लसूण.","hi":"मप्र (मंदसौर-नीमच), राजस्थान, गुजरात और यूपी प्रमुख उत्पादक हैं।"}},"soil":{"suitableTypes":["Medium Black","Alluvial Soil","Sandy Loam","Black Soil"],"suitableTypesLabel":{"en":"Friable, rich Loamy to Medium Black Soils","mr":"भुसभुशीत, सेंद्रिय युक्त व निचऱ्याची मध्यम काळी जमीन","hi":"भुरभुरी, उपजाऊ दोमट से मध्यम काली मिट्टी"},"phMin":6,"phMax":7.5,"soilPreparation":{"en":"Fine tilth with raised beds or flat beds; avoid heavy clay that restricts bulb expansion.","mr":"कंद चांगले पोसण्यासाठी माती अत्यंत भुसभुशीत करून गादीवाफे करा.","hi":"कंद विकास हेतु मिट्टी को बारीक भुरभुरी कर उठे बेड बनाएं।"},"drainage":{"en":"Good drainage essential to avoid basal rot.","mr":"पाणी साचल्यास बुंधा सडतो; निचरा ठेवा.","hi":"जलभराव से तना सड़न होती है; जल निकास रखें।"}},"seedInfo":{"quantityPerAcre":{"en":"200–250 kg cloves/acre (select outer bold cloves)","mr":"२००–२५० किलो निवडक टपोऱ्या पाकळ्या/एकर","hi":"200–250 किग्रा स्वस्थ बड़ी कलियां/एकड़"},"treatment":{"en":"Dip cloves in Trichoderma / KVK-recommended carbendazim solution for 15–20 min before dibbling.","mr":"लागवडीपूर्वी पाकळ्या ट्रायकोडर्मा किंवा केव्हीके सल्ल्याने प्रक्रिया करून लावा.","hi":"रोपाई से पहले कलियों को ट्राइकोडर्मा या KVK सलाह से उपचारित करें।"},"spacing":{"en":"15 × 10 cm","mr":"१५ × १० सें.मी.","hi":"15 × 10 सेमी"},"depth":{"en":"3–4 cm (pointed tip upwards)","mr":"३–४ सें.मी. (टोकेरी भाग वर ठेवून)","hi":"3–4 सेमी (नुकीला सिरा ऊपर रखें)"},"germinationDays":{"min":7,"max":12,"label":"7–12 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":16000,"maxInrPerAcre":30000,"packNote":{"en":"Indicative seed bulb cost fluctuates strongly with mandi rates (~₹80–130/kg; 200–250 kg/acre)","mr":"अंदाजे बेणे लसूण खर्च बाजारभावावर अवलंबून असतो (~₹८०–१३०/किलो)","hi":"अनुमानित बीज लहसुन लागत बाजार भाव पर निर्भर (~₹80–130/किग्रा)"},"retailPrices":[{"variety":"G-282 / Phule Baswant Seed Bulbs","packSize":"50 kg bag","approxPriceInr":5200,"unit":"₹/50 kg bag","note":"Indicative seasonal seed-bulb estimate"}]}},"waterAndFertilizer":{"waterLevel":"moderate","waterRequirementMm":"400–550 mm","waterLabel":{"en":"Moderate (400–550 mm; stop irrigation 15 days before harvest)","mr":"मध्यम (४००–५०० मि.मी.; काढणीपूर्वी १५ दिवस पाणी बंद)","hi":"मध्यम (400–550 मिमी; खुदाई से 15 दिन पहले सिंचाई बंद)"},"irrigationMethods":{"en":"Drip / Micro-sprinkler / Check basin","mr":"ठिबक / सूक्ष्म तुषार / वाफे","hi":"ड्रिप / स्प्रिंकलर / क्यारी"},"fertilizerRecommendation":{"en":"ICAR-DOGR guideline: ~40 kg N, 20 kg P2O5, 20 kg K2O + 15–20 kg Sulphur per acre. Adjust per Soil Health Card.","mr":"ICAR-DOGR शिफारस: ~४० किलो नत्र, २० किलो स्फुरद, २० किलो पालाश + १५–२० किलो गंधक प्रति एकर.","hi":"ICAR-DOGR दिशानिर्देश: ~40 किग्रा N, 20 किग्रा P2O5, 20 किग्रा K2O + 15–20 किग्रा सल्फर/एकड़।"},"organicOptions":{"en":"8 tonnes FYM/acre + Trichoderma + Sulphur","mr":"८ टन शेणखत/एकर + ट्रायकोडर्मा + गंधक","hi":"8 टन गोबर खाद/एकड़ + ट्राइकोडर्मा + सल्फर"},"importantNutrients":{"en":"Sulphur (aroma & storability), Potassium, Nitrogen, Phosphorus, Boron","mr":"गंधक, पालाश, नत्र, स्फुरद, बोरॉन","hi":"सल्फर, पोटाश, नाइट्रोजन, फास्फोरस, बोरॉन"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Purple Blotch & Stemphylium Blight","mr":"जांभळा करपा","hi":"बैंगनी धब्बा व झुलसा"},"symptoms":{"en":"Purplish-brown elliptical spots on leaves causing tip dieback.","mr":"पानांवर जांभळट डाग पडून शेंडे करपतात.","hi":"पत्तियों पर बैंगनी-भूरे धब्बे और सिरे सूखना।"},"prevention":{"en":"Crop rotation, well-drained beds, balanced N.","mr":"पीक फेरपालट व गादीवाफे.","hi":"फसल चक्र व उठी क्यारियां।"},"management":{"en":"Consult KVK for protective fungicide rotation.","mr":"केव्हीके सल्ल्याने फवारणी करा.","hi":"KVK सलाह से उपचार करें।"}}],"pests":[{"name":{"en":"Thrips","mr":"फुलकिडे (थ्रिप्स)","hi":"थ्रिप्स"},"symptoms":{"en":"Silvery streaks on leaves and poor bulb size.","mr":"पानांवर पांढरट चट्टे व गड्डा लहान राहतो.","hi":"पत्तियों पर चांदी जैसी धारियां व छोटे कंद।"},"prevention":{"en":"Blue sticky traps (10/acre) and micro-sprinkler/drip.","mr":"निळे चिकट सापळे व सूक्ष्म तुषार.","hi":"नीले चिपचिपे ट्रैप।"},"management":{"en":"Neem extract or KVK IPM.","mr":"निंबोळी अर्क किंवा केव्हीके सल्ला.","hi":"नीम अर्क या KVK सलाह।"}}]},"harvest":{"durationDays":{"min":130,"max":155,"label":"130–155 days"},"indicators":{"en":"Tops turn yellowish-brown and begin falling over.","mr":"पात पिवळी पडून मानेजवळ वाकते.","hi":"पत्तियां पीली-भूरी होकर झुकने लगती हैं।"},"expectedYieldPerAcre":{"en":"35–55 quintals/acre","mr":"३५–५५ क्विंटल/एकर","hi":"35–55 क्विंटल/एकड़","minQuintal":35,"maxQuintal":55},"storageInstructions":{"en":"Cure bulbs in shade with tops for 10–15 days, tie bundles or trim tops leaving 2.5 cm, store in dry ventilated racks.","mr":"सावलीत १०–१५ दिवस सुकवून पातीच्या जुड्या बांधून किंवा २.५ सें.मी. मान ठेवून हवादार खोलीत साठवा.","hi":"छाया में 10–15 दिन सुखाकर 2.5 सेमी डंठल छोड़कर हवादार रैक में रखें।"}},"suitabilityProfile":{"suitableStates":["Madhya Pradesh","Rajasthan","Gujarat","Uttar Pradesh","Maharashtra","Punjab","Odisha"],"preferredIrrigation":["drip","sprinkler","borewell"],"minFarmSizeRecommendedAcres":0.25}}'::jsonb, 'ICAR-DOGR Pune / NHRDF'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Godavari / Phule Baswant', 'Purple-Pink Bold', '135–150',
  'Madhya Pradesh, Rajasthan, Gujarat, Uttar Pradesh',
  '200–250 kg cloves/acre (select outer bold cloves)',
  5200, '50 kg bag',
  '₹/50 kg bag', 'Indicative seasonal seed-bulb estimate',
  '{"traits":"MPKV Rahuri popular varieties"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'garlic'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'G-282 (Yamuna Safed-3)', 'White Extra Bold', '140–150',
  'Madhya Pradesh, Rajasthan, Gujarat, Uttar Pradesh',
  '200–250 kg cloves/acre (select outer bold cloves)',
  5200, '50 kg bag',
  '₹/50 kg bag', 'Indicative seasonal seed-bulb estimate',
  '{"traits":"NHRDF high-yield bold cloves"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'garlic'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Bhima Omkar / Bhima Purple', 'Improved (DOGR)', '125–140',
  'Madhya Pradesh, Rajasthan, Gujarat, Uttar Pradesh',
  '200–250 kg cloves/acre (select outer bold cloves)',
  5200, '50 kg bag',
  '₹/50 kg bag', 'Indicative seasonal seed-bulb estimate',
  '{"traits":"Good storage & uniform cloves"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'garlic'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Good drainage essential to avoid basal rot.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचल्यास बुंधा सडतो; निचरा ठेवा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव से तना सड़न होती है; जल निकास रखें।'
FROM public.crop_knowledge WHERE slug = 'garlic'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Fine tilth with raised beds or flat beds; avoid heavy clay that restricts bulb expansion. Incorporate well-decomposed farmyard manure or compost (8 tonnes FYM/acre + Trichoderma + Sulphur). Ideal soil pH: 6–7.5.', 'कंद चांगले पोसण्यासाठी माती अत्यंत भुसभुशीत करून गादीवाफे करा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (८ टन शेणखत/एकर + ट्रायकोडर्मा + गंधक). आदर्श मातीचा सामू (pH): 6–7.5.', 'कंद विकास हेतु मिट्टी को बारीक भुरभुरी कर उठे बेड बनाएं। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (8 टन गोबर खाद/एकड़ + ट्राइकोडर्मा + सल्फर)। उपयुक्त मिट्टी का pH: 6–7.5।'
FROM public.crop_knowledge WHERE slug = 'garlic'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (200–250 kg cloves/acre (select outer bold cloves)). Recommended varieties: Godavari / Phule Baswant, G-282 (Yamuna Safed-3), Bhima Omkar / Bhima Purple. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (२००–२५० किलो निवडक टपोऱ्या पाकळ्या/एकर). शिफारस केलेले वाण: Godavari / Phule Baswant, G-282 (Yamuna Safed-3), Bhima Omkar / Bhima Purple. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (200–250 किग्रा स्वस्थ बड़ी कलियां/एकड़)। अनुशंसित किस्में: Godavari / Phule Baswant, G-282 (Yamuna Safed-3), Bhima Omkar / Bhima Purple। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'garlic'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Dip cloves in Trichoderma / KVK-recommended carbendazim solution for 15–20 min before dibbling.', 'लागवडीपूर्वी पाकळ्या ट्रायकोडर्मा किंवा केव्हीके सल्ल्याने प्रक्रिया करून लावा.', 'रोपाई से पहले कलियों को ट्राइकोडर्मा या KVK सलाह से उपचारित करें।'
FROM public.crop_knowledge WHERE slug = 'garlic'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (October to November)',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during October to November at spacing 15 × 10 cm and depth 3–4 cm (pointed tip upwards). Expected emergence in 7–12 days.', 'ऑक्टोबर ते नोव्हेंबर मध्ये १५ × १० सें.मी. अंतरावर आणि ३–४ सें.मी. (टोकेरी भाग वर ठेवून) खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 7–12 days.', 'अक्तूबर से नवंबर में 15 × 10 सेमी की दूरी और 3–4 सेमी (नुकीला सिरा ऊपर रखें) गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 7–12 days।'
FROM public.crop_knowledge WHERE slug = 'garlic'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Moderate (400–550 mm; stop irrigation 15 days before harvest). Preferred methods: Drip / Micro-sprinkler / Check basin. Avoid both moisture stress during flowering and prolonged waterlogging.', 'मध्यम (४००–५०० मि.मी.; काढणीपूर्वी १५ दिवस पाणी बंद). योग्य पद्धती: ठिबक / सूक्ष्म तुषार / वाफे. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'मध्यम (400–550 मिमी; खुदाई से 15 दिन पहले सिंचाई बंद)। उपयुक्त विधियां: ड्रिप / स्प्रिंकलर / क्यारी। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'garlic'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–72)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR-DOGR guideline: ~40 kg N, 20 kg P2O5, 20 kg K2O + 15–20 kg Sulphur per acre. Adjust per Soil Health Card. Key nutrients: Sulphur (aroma & storability), Potassium, Nitrogen, Phosphorus, Boron.', 'ICAR-DOGR शिफारस: ~४० किलो नत्र, २० किलो स्फुरद, २० किलो पालाश + १५–२० किलो गंधक प्रति एकर. महत्त्वाची पोषकद्रव्ये: गंधक, पालाश, नत्र, स्फुरद, बोरॉन.', 'ICAR-DOGR दिशानिर्देश: ~40 किग्रा N, 20 किग्रा P2O5, 20 किग्रा K2O + 15–20 किग्रा सल्फर/एकड़। प्रमुख पोषक तत्व: सल्फर, पोटाश, नाइट्रोजन, फास्फोरस, बोरॉन।'
FROM public.crop_knowledge WHERE slug = 'garlic'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'garlic'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–124 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Purple Blotch & Stemphylium Blight and Thrips. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. जांभळा करपा आणि फुलकिडे (थ्रिप्स) साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। बैंगनी धब्बा व झुलसा तथा थ्रिप्स की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'garlic'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 55–109',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'garlic'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 130–155',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Tops turn yellowish-brown and begin falling over. Expected yield estimate: 35–55 quintals/acre.', 'पात पिवळी पडून मानेजवळ वाकते. अपेक्षित उत्पादन अंदाज: ३५–५५ क्विंटल/एकर.', 'पत्तियां पीली-भूरी होकर झुकने लगती हैं। अनुमानित उपज: 35–55 क्विंटल/एकड़।'
FROM public.crop_knowledge WHERE slug = 'garlic'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Cure bulbs in shade with tops for 10–15 days, tie bundles or trim tops leaving 2.5 cm, store in dry ventilated racks.', 'सावलीत १०–१५ दिवस सुकवून पातीच्या जुड्या बांधून किंवा २.५ सें.मी. मान ठेवून हवादार खोलीत साठवा.', 'छाया में 10–15 दिन सुखाकर 2.5 सेमी डंठल छोड़कर हवादार रैक में रखें।'
FROM public.crop_knowledge WHERE slug = 'garlic'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'turmeric', 'Turmeric', 'हळद', 'हल्दी',
  'Curcuma longa', 'spices', 'Zingiberaceae',
  '/assets/crops/turmeric.svg', ARRAY['Kharif']::TEXT[], ARRAY['Medium Black', 'Red Soil', 'Alluvial Soil', 'Sandy Loam']::TEXT[],
  5.5, 7.5, 'high',
  225, 270,
  ARRAY['halad', 'haldi', 'curcuma longa', 'salem', 'waigaon', 'rajapuri']::TEXT[], '{"shortDescription":{"en":"High-value 8–9 month rhizome spice crop suited to well-drained red/black loams with raised-bed drip irrigation.","mr":"८–९ महिन्यांचे प्रमुख मसाला कंद पीक; गादीवाफे व ठिबकवर उत्तम उत्पादन व कुरकुमिन.","hi":"8–9 महीने की उच्च मूल्य वाली प्रकंद मसाला फसल, उठी क्यारी व ड्रिप पर उत्तम उपज।"},"season":{"seasons":["Kharif"],"bestSowingMonths":{"en":"May–June (on pre-monsoon/monsoon onset)","mr":"मे अखेर ते जून (पूर्वमॉन्सून/मॉन्सून सुरुवातीस)","hi":"मई अंत से जून"},"temperatureC":{"min":20,"max":35,"label":"20–35°C (warm & humid)"},"climate":{"en":"Warm humid climate with 1,200+ mm moisture or assured drip.","mr":"उबदार व दमट हवामान आणि खात्रीशीर पाणी.","hi":"गर्म-आर्द्र मौसम और सुनिश्चित सिंचाई।"},"regionalVariations":{"en":"Sangli/Satara/Hingoli/Nanded (MH), Erode (TN), Nizamabad (TS), and Odisha.","mr":"सांगली, सातारा (वायगाव/राजापुरी), हिंगोली व नांदेड जिल्ह्यांत प्रसिद्ध सेलम हळद.","hi":"महाराष्ट्र (सांगली), तेलंगाना (निजामाबाद), तमिलनाडु (इरोड) प्रमुख केंद्र हैं।"}},"soil":{"suitableTypes":["Medium Black","Red Soil","Alluvial Soil","Sandy Loam"],"suitableTypesLabel":{"en":"Friable, well-drained Red Loam & Medium Black Soils (avoid heavy calcareous clay)","mr":"उत्तम निचऱ्याची भुसभुशीत तांबडी व मध्यम काळी जमीन (चोपण व चिकणमाती टाळा)","hi":"अच्छी जल निकास वाली भुरभुरी लाल दोमट व मध्यम काली मिट्टी"},"phMin":5.5,"phMax":7.5,"soilPreparation":{"en":"3–4 deep ploughings + harrowings; form raised beds (120 cm wide, 25–30 cm high) with drip.","mr":"३–४ वेळा खोल नांगरट करून ४ फूट (१२० सें.मी.) रुंद व १ फूट उंच गादीवाफे तयार करा.","hi":"3–4 जुताई कर 120 सेमी चौड़ी व 25–30 सेमी ऊंची क्यारियां (बेड) बनाएं।"},"drainage":{"en":"Crucial! Stagnant water causes catastrophic rhizome rot (gadda kuj).","mr":"पाणी साचल्यास कंदकुज रोग वेगाने पसरतो; निचरा अत्यावश्यक!","hi":"जलभराव से प्रकंद सड़न होती है; जल निकास अत्यंत आवश्यक!"}},"seedInfo":{"quantityPerAcre":{"en":"800–1,000 kg healthy mother/finger rhizomes/acre (30–40 g pieces)","mr":"८००–१,००० किलो निरोगी मातृकंद/बगल गड्डे बेणे प्रति एकर","hi":"800–1,000 किग्रा स्वस्थ प्रकंद बीज/एकड़"},"treatment":{"en":"Dip seed rhizomes for 30 min in Trichoderma + Pseudomonas or KVK-recommended fungicide + insecticide dip, then shade-dry.","mr":"लागवडीपूर्वी बेणे ३० मिनिटे ट्रायकोडर्मा/सुडोमोनास किंवा केव्हीके सुचवलेल्या द्रावणात बुडवून सावलीत सुकवा.","hi":"रोपाई से पहले कंदों को 30 मिनट ट्राइकोडर्मा/KVK अनुशंसित घोल में डुबोकर छाया में सुखाएं।"},"spacing":{"en":"30 × 22.5 cm (2–3 rows on 120 cm raised bed)","mr":"३० × २२.५ सें.मी. (गादीवाफ्यावर २ ते ३ ओळी)","hi":"30 × 22.5 सेमी (बेड पर 2–3 कतारें)"},"depth":{"en":"5–7 cm","mr":"५–७ सें.मी.","hi":"5–7 सेमी"},"germinationDays":{"min":15,"max":25,"label":"15–25 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":32000,"maxInrPerAcre":55000,"packNote":{"en":"Indicative seed rhizome cost ~₹35–55/kg (800–1,000 kg/acre; highest initial investment crop)","mr":"अंदाजे बेणे खर्च ~₹३५–५५/किलो (८००–१,००० किलो/एकर)","hi":"अनुमानित बीज प्रकंद लागत ~₹35–55/किग्रा (800–1,000 किग्रा/एकड़)"},"retailPrices":[{"variety":"Salem / Phule Swarupa Seed Rhizomes","packSize":"50 kg bag","approxPriceInr":2200,"unit":"₹/50 kg bag","note":"Indicative seasonal seed-rhizome rate"}]}},"waterAndFertilizer":{"waterLevel":"high","waterRequirementMm":"1200–1500 mm","waterLabel":{"en":"High (1,200–1,500 mm across 8–9 months; light frequent drip keeps beds moist, never soggy)","mr":"जास्त (१,२००–१,५०० मि.मी.; ठिबकद्वारे बेड ओलसर ठेवा, चिखल करू नका)","hi":"अधिक (1,200–1,500 मिमी; ड्रिप से बेड नम रखें, कीचड़ न होने दें)"},"irrigationMethods":{"en":"Drip + Organic/Straw Mulching (essential) / Sprinkler","mr":"ठिबक + सेंद्रिय पालापाचोळा आच्छादन (अत्यावश्यक)","hi":"ड्रिप + पुआल मल्चिंग (अत्यंत उपयोगी)"},"fertilizerRecommendation":{"en":"MPKV/IISR guideline: ~80 kg N, 40 kg P2O5, 48 kg K2O per acre in splits (basal + 45, 90, 120 DAP) + Micronutrients (Fe, Zn, Mg). Adjust per Soil Health Card.","mr":"MPKV/IISR शिफारस: ~८० किलो नत्र, ४० किलो स्फुरद, ४८ किलो पालाश प्रति एकर + लोह, झिंक, मॅग्नेशियम. माती परीक्षणानुसार द्या.","hi":"ICAR-IISR दिशानिर्देश: ~80 किग्रा N, 40 किग्रा P2O5, 48 किग्रा K2O/एकड़ + सूक्ष्म पोषक तत्व।"},"organicOptions":{"en":"10–12 tonnes well-rotted FYM/acre + Neem cake (400 kg/acre) + Trichoderma & Azospirillum","mr":"१०–१२ टन कुजलेले शेणखत/एकर + निंबोळी पेंड (४०० किलो) + ट्रायकोडर्मा","hi":"10–12 टन गोबर खाद/एकड़ + नीम खली (400 किग्रा) + ट्राइकोडर्मा"},"importantNutrients":{"en":"Potassium, Nitrogen, Phosphorus, Iron, Zinc, Magnesium","mr":"पालाश, नत्र, स्फुरद, लोह, झिंक, मॅग्नेशियम","hi":"पोटाश, नाइट्रोजन, फास्फोरस, आयरन, जिंक, मैग्नीशियम"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Rhizome Rot (Gadda Kuj)","mr":"कंदकुज रोग","hi":"प्रकंद सड़न (राइजोम रॉट)"},"symptoms":{"en":"Yellowing of lower leaves, collar softening, and foul-smelling rotting rhizomes.","mr":"खालची पाने पिवळी पडून बुंधा मऊ होतो व कंद सडतात.","hi":"निचली पत्तियां पीली पड़कर तना मुलायम होता है और कंद सड़ते हैं।"},"prevention":{"en":"Raised beds, healthy treated seed, Trichoderma in FYM, zero waterlogging.","mr":"गादीवाफे, बेणे प्रक्रिया, शेणखतात ट्रायकोडर्मा व उत्तम निचरा.","hi":"उठे बेड, बीजोपचार, गोबर खाद में ट्राइकोडर्मा व जल निकास।"},"management":{"en":"Rogue affected clumps and drench neighboring beds per KVK advisory.","mr":"रोगट बेटे काढून आजूबाजूच्या बेडवर केव्हीके सल्ल्याने आळवणी करा.","hi":"प्रभावित पौधे निकालें व KVK सलाह से ड्रेंचिंग करें।"}},{"name":{"en":"Leaf Blotch & Leaf Spot (Taphira / Karpa)","mr":"करपा व पानांवरील ठिपके","hi":"पत्ती धब्बा व झुलसा"},"symptoms":{"en":"Reddish-brown spots coalescing and drying leaves prematurely.","mr":"पानांवर तांबूस-तपकिरी ठिपके पडून पाने करपतात.","hi":"पत्तियों पर लाल-भूरे धब्बे बनकर पत्तियां सूखती हैं।"},"prevention":{"en":"Maintain airflow and balanced potash nutrition.","mr":"संतुलित पालाश व खेळती हवा.","hi":"संतुलित पोटाश और उचित वायु संचार।"},"management":{"en":"Consult KVK at initial foliar spots.","mr":"सुरुवातीस केव्हीके सल्ल्याने फवारणी करा.","hi":"प्रारंभिक लक्षण पर KVK परामर्श लें।"}}],"pests":[{"name":{"en":"Rhizome Scale & Shoot Borer","mr":"कंदावरील खवले कीड व खोडकीड","hi":"प्रकंद शल्क कीट व तना छेदक"},"symptoms":{"en":"Dead hearts in pseudostems or white scale crusts on stored/field rhizomes.","mr":"पोंगा वाळणे किंवा कंदांवर पांढरट खवले.","hi":"मध्य पत्ता सूखना या कंदों पर सफेद पपड़ी।"},"prevention":{"en":"Seed treatment before planting and clean storage.","mr":"लागवडीपूर्वी बेणे प्रक्रिया व स्वच्छ साठवणूक.","hi":"रोपाई पूर्व बीजोपचार व साफ भंडारण।"},"management":{"en":"Cut dead shoots and consult KVK.","mr":"कीडग्रस्त कोंब कापून नष्ट करा; केव्हीके सल्ला घ्या.","hi":"संक्रमित कल्ले काटें व KVK सलाह लें।"}}]},"harvest":{"durationDays":{"min":225,"max":270,"label":"225–270 days (7.5–9 months)"},"indicators":{"en":"Leaves turn yellow and dry completely down to ground level (Jan–March).","mr":"पाने पूर्ण पिवळी पडून जमिनीपर्यंत वाळतात.","hi":"पत्तियां पूरी तरह पीली पड़कर जमीन तक सूख जाती हैं।"},"expectedYieldPerAcre":{"en":"80–120 quintals/acre fresh (~18–25 quintals/acre cured dry turmeric)","mr":"८०–१२० क्विंटल/एकर ओली हळद (~१८–२५ क्विंटल वाळलेली हळद)","hi":"80–120 क्विंटल/एकड़ कच्ची (~18–25 क्विंटल सूखी हल्दी)","minQuintal":18,"maxQuintal":25},"storageInstructions":{"en":"Boil/steam-cook fresh fingers within 7 days, sun-dry 10–15 days to <10% moisture, polish, and store in dry bags.","mr":"७ दिवसांत उकळून/वाफवून १०–१५ दिवस वाळवा, पॉलिश करा व कोरड्या पोत्यांत साठवा.","hi":"7 दिन में उबालकर/भाप देकर 10–15 दिन सुखाएं, पॉलिश कर सूखे बोरों में रखें।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Telangana","Tamil Nadu","Andhra Pradesh","Karnataka","Odisha","Kerala","Assam"],"preferredIrrigation":["drip","sprinkler"],"minFarmSizeRecommendedAcres":0.5}}'::jsonb, 'ICAR-IISR Kozhikode / MPKV Rahuri Turmeric Research Station'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Salem', 'High Yielding Commercial', '240–260',
  'Maharashtra, Telangana, Tamil Nadu, Andhra Pradesh',
  '800–1,000 kg healthy mother/finger rhizomes/acre (30–40 g pieces)',
  2200, '50 kg bag',
  '₹/50 kg bag', 'Indicative seasonal seed-rhizome rate',
  '{"traits":"Popular in Sangli/Marathwada, good curcumin"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'turmeric'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Phule Swarupa', 'Improved (MPKV)', '240–255',
  'Maharashtra, Telangana, Tamil Nadu, Andhra Pradesh',
  '800–1,000 kg healthy mother/finger rhizomes/acre (30–40 g pieces)',
  2200, '50 kg bag',
  '₹/50 kg bag', 'Indicative seasonal seed-rhizome rate',
  '{"traits":"5.1% curcumin, rhizome-rot tolerant"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'turmeric'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Pratibha / Waigaon', 'High Curcumin', '225–240',
  'Maharashtra, Telangana, Tamil Nadu, Andhra Pradesh',
  '800–1,000 kg healthy mother/finger rhizomes/acre (30–40 g pieces)',
  2200, '50 kg bag',
  '₹/50 kg bag', 'Indicative seasonal seed-rhizome rate',
  '{"traits":"ICAR-IISR Pratibha & GI-tagged Waigaon (>5% curcumin)"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'turmeric'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Crucial! Stagnant water causes catastrophic rhizome rot (gadda kuj).', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचल्यास कंदकुज रोग वेगाने पसरतो; निचरा अत्यावश्यक!', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव से प्रकंद सड़न होती है; जल निकास अत्यंत आवश्यक!'
FROM public.crop_knowledge WHERE slug = 'turmeric'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  '3–4 deep ploughings + harrowings; form raised beds (120 cm wide, 25–30 cm high) with drip. Incorporate well-decomposed farmyard manure or compost (10–12 tonnes well-rotted FYM/acre + Neem cake (400 kg/acre) + Trichoderma & Azospirillum). Ideal soil pH: 5.5–7.5.', '३–४ वेळा खोल नांगरट करून ४ फूट (१२० सें.मी.) रुंद व १ फूट उंच गादीवाफे तयार करा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (१०–१२ टन कुजलेले शेणखत/एकर + निंबोळी पेंड (४०० किलो) + ट्रायकोडर्मा). आदर्श मातीचा सामू (pH): 5.5–7.5.', '3–4 जुताई कर 120 सेमी चौड़ी व 25–30 सेमी ऊंची क्यारियां (बेड) बनाएं। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (10–12 टन गोबर खाद/एकड़ + नीम खली (400 किग्रा) + ट्राइकोडर्मा)। उपयुक्त मिट्टी का pH: 5.5–7.5।'
FROM public.crop_knowledge WHERE slug = 'turmeric'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (800–1,000 kg healthy mother/finger rhizomes/acre (30–40 g pieces)). Recommended varieties: Salem, Phule Swarupa, Pratibha / Waigaon. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (८००–१,००० किलो निरोगी मातृकंद/बगल गड्डे बेणे प्रति एकर). शिफारस केलेले वाण: Salem, Phule Swarupa, Pratibha / Waigaon. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (800–1,000 किग्रा स्वस्थ प्रकंद बीज/एकड़)। अनुशंसित किस्में: Salem, Phule Swarupa, Pratibha / Waigaon। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'turmeric'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Dip seed rhizomes for 30 min in Trichoderma + Pseudomonas or KVK-recommended fungicide + insecticide dip, then shade-dry.', 'लागवडीपूर्वी बेणे ३० मिनिटे ट्रायकोडर्मा/सुडोमोनास किंवा केव्हीके सुचवलेल्या द्रावणात बुडवून सावलीत सुकवा.', 'रोपाई से पहले कंदों को 30 मिनट ट्राइकोडर्मा/KVK अनुशंसित घोल में डुबोकर छाया में सुखाएं।'
FROM public.crop_knowledge WHERE slug = 'turmeric'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (May–June (on pre-monsoon/monsoon onset))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during May–June (on pre-monsoon/monsoon onset) at spacing 30 × 22.5 cm (2–3 rows on 120 cm raised bed) and depth 5–7 cm. Expected emergence in 15–25 days.', 'मे अखेर ते जून (पूर्वमॉन्सून/मॉन्सून सुरुवातीस) मध्ये ३० × २२.५ सें.मी. (गादीवाफ्यावर २ ते ३ ओळी) अंतरावर आणि ५–७ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 15–25 days.', 'मई अंत से जून में 30 × 22.5 सेमी (बेड पर 2–3 कतारें) की दूरी और 5–7 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 15–25 days।'
FROM public.crop_knowledge WHERE slug = 'turmeric'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'High (1,200–1,500 mm across 8–9 months; light frequent drip keeps beds moist, never soggy). Preferred methods: Drip + Organic/Straw Mulching (essential) / Sprinkler. Avoid both moisture stress during flowering and prolonged waterlogging.', 'जास्त (१,२००–१,५०० मि.मी.; ठिबकद्वारे बेड ओलसर ठेवा, चिखल करू नका). योग्य पद्धती: ठिबक + सेंद्रिय पालापाचोळा आच्छादन (अत्यावश्यक). फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'अधिक (1,200–1,500 मिमी; ड्रिप से बेड नम रखें, कीचड़ न होने दें)। उपयुक्त विधियां: ड्रिप + पुआल मल्चिंग (अत्यंत उपयोगी)। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'turmeric'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–124)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'MPKV/IISR guideline: ~80 kg N, 40 kg P2O5, 48 kg K2O per acre in splits (basal + 45, 90, 120 DAP) + Micronutrients (Fe, Zn, Mg). Adjust per Soil Health Card. Key nutrients: Potassium, Nitrogen, Phosphorus, Iron, Zinc, Magnesium.', 'MPKV/IISR शिफारस: ~८० किलो नत्र, ४० किलो स्फुरद, ४८ किलो पालाश प्रति एकर + लोह, झिंक, मॅग्नेशियम. माती परीक्षणानुसार द्या. महत्त्वाची पोषकद्रव्ये: पालाश, नत्र, स्फुरद, लोह, झिंक, मॅग्नेशियम.', 'ICAR-IISR दिशानिर्देश: ~80 किग्रा N, 40 किग्रा P2O5, 48 किग्रा K2O/एकड़ + सूक्ष्म पोषक तत्व। प्रमुख पोषक तत्व: पोटाश, नाइट्रोजन, फास्फोरस, आयरन, जिंक, मैग्नीशियम।'
FROM public.crop_knowledge WHERE slug = 'turmeric'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'turmeric'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–216 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Rhizome Rot (Gadda Kuj), Leaf Blotch & Leaf Spot (Taphira / Karpa) and Rhizome Scale & Shoot Borer. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. कंदकुज रोग, करपा व पानांवरील ठिपके आणि कंदावरील खवले कीड व खोडकीड साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। प्रकंद सड़न (राइजोम रॉट), पत्ती धब्बा व झुलसा तथा प्रकंद शल्क कीट व तना छेदक की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'turmeric'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 95–189',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'turmeric'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 225–270',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Leaves turn yellow and dry completely down to ground level (Jan–March). Expected yield estimate: 80–120 quintals/acre fresh (~18–25 quintals/acre cured dry turmeric).', 'पाने पूर्ण पिवळी पडून जमिनीपर्यंत वाळतात. अपेक्षित उत्पादन अंदाज: ८०–१२० क्विंटल/एकर ओली हळद (~१८–२५ क्विंटल वाळलेली हळद).', 'पत्तियां पूरी तरह पीली पड़कर जमीन तक सूख जाती हैं। अनुमानित उपज: 80–120 क्विंटल/एकड़ कच्ची (~18–25 क्विंटल सूखी हल्दी)।'
FROM public.crop_knowledge WHERE slug = 'turmeric'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Boil/steam-cook fresh fingers within 7 days, sun-dry 10–15 days to <10% moisture, polish, and store in dry bags.', '७ दिवसांत उकळून/वाफवून १०–१५ दिवस वाळवा, पॉलिश करा व कोरड्या पोत्यांत साठवा.', '7 दिन में उबालकर/भाप देकर 10–15 दिन सुखाएं, पॉलिश कर सूखे बोरों में रखें।'
FROM public.crop_knowledge WHERE slug = 'turmeric'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'ginger', 'Ginger', 'आले (अद्रक)', 'अदरक',
  'Zingiber officinale', 'spices', 'Zingiberaceae',
  '/assets/crops/ginger.svg', ARRAY['Kharif']::TEXT[], ARRAY['Red Soil', 'Laterite Soil', 'Sandy Loam', 'Medium Black']::TEXT[],
  5.5, 6.8, 'high',
  200, 250,
  ARRAY['adrak', 'aale', 'ale', 'zingiber officinale', 'mahim']::TEXT[], '{"shortDescription":{"en":"High-value rhizome spice requiring well-drained fertile soils, heavy organic mulching, and strict disease sanitation.","mr":"उत्तम निचरा व सेंद्रिय आच्छादन आवश्यक असणारे उच्च उत्पन्न देणारे मसाला पीक.","hi":"अच्छी जल निकास वाली मिट्टी व जैविक मल्चिंग में उगने वाली उच्च मूल्य मसाला फसल।"},"season":{"seasons":["Kharif"],"bestSowingMonths":{"en":"May to June","mr":"मे ते जून","hi":"मई से जून"},"temperatureC":{"min":20,"max":32,"label":"20–32°C (warm & humid)"},"climate":{"en":"Warm humid climate; partial shade (e.g., intercrop in coconut/areca or shade net) boosts summer survival.","mr":"उबदार व दमट हवामान; उन्हात थोडी सावली फायदेशीर.","hi":"गर्म-आर्द्र जलवायु; तेज धूप में हल्की छाया लाभदायक।"},"regionalVariations":{"en":"Satara/Aurangabad (MH), Karnataka, Kerala, MP, and North-East India.","mr":"सातारा व छत्रपती संभाजीनगर जिल्ह्यांत माहीम आले मोठ्या प्रमाणावर घेतले जाते.","hi":"कर्नाटक, महाराष्ट्र, केरल, मप्र और पूर्वोत्तर भारत प्रमुख उत्पादक हैं।"}},"soil":{"suitableTypes":["Red Soil","Laterite Soil","Sandy Loam","Medium Black"],"suitableTypesLabel":{"en":"Deep, porous, well-drained Sandy Loam, Red & Laterite Soils","mr":"अतिशय उत्तम निचऱ्याची भुसभुशीत तांबडी, जांभी किंवा पोयट्याची जमीन","hi":"अच्छी जल निकास वाली भुरभुरी दोमट, लाल व लैटेराइट मिट्टी"},"phMin":5.5,"phMax":6.8,"soilPreparation":{"en":"Raise 25–30 cm high beds (1 m wide) with deep drainage trenches between beds.","mr":"१ मीटर रुंद व २५–३० सें.मी. उंच गादीवाफे करून मधून खोल निचरा चारी ठेवा.","hi":"1 मीटर चौड़ी व 25–30 सेमी ऊंची क्यारियां और बीच में गहरी जल निकास नालियां बनाएं।"},"drainage":{"en":"Zero tolerance for waterlogging; soft rot destroys entire beds rapidly.","mr":"पाणी साचण्यास शून्य सहनशीलता; निचरा अत्यावश्यक.","hi":"जलभराव बिल्कुल सहन नहीं होता; नरम सड़न तेजी से फैलती है।"}},"seedInfo":{"quantityPerAcre":{"en":"600–800 kg healthy disease-free seed rhizomes/acre","mr":"६००–८०० किलो निरोगी मातृकंद बेणे/एकर","hi":"600–800 किग्रा स्वस्थ बीज प्रकंद/एकड़"},"treatment":{"en":"Select rhizomes ONLY from soft-rot-free plots; dip 30 min per IISR/KVK protocol + Trichoderma/Pseudomonas, shade-dry.","mr":"कंदकुज मुक्त शेतातीलच बेणे घ्या; ३० मिनिटे केव्हीके सुचवलेल्या द्रावणात प्रक्रिया करून सावलीत सुकवा.","hi":"केवल रोगमुक्त खेत से बीज लें; KVK सलाह अनुसार 30 मिनट उपचार कर छाया में सुखाएं।"},"spacing":{"en":"25 × 25 cm on raised bed","mr":"गादीवाफ्यावर २५ × २५ सें.मी.","hi":"बेड पर 25 × 25 सेमी"},"depth":{"en":"4–5 cm","mr":"४–५ सें.मी.","hi":"4–5 सेमी"},"germinationDays":{"min":14,"max":24,"label":"14–24 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":36000,"maxInrPerAcre":68000,"packNote":{"en":"Indicative seed rhizome cost ~₹60–90/kg (600–800 kg/acre; market-linked)","mr":"अंदाजे बेणे खर्च ~₹६०–९०/किलो (बाजारभावावर अवलंबून)","hi":"अनुमानित बीज प्रकंद लागत ~₹60–90/किग्रा (बाजार भाव अनुसार)"},"retailPrices":[{"variety":"Mahim / Varada Seed Rhizomes","packSize":"50 kg bag","approxPriceInr":3600,"unit":"₹/50 kg bag","note":"Indicative seasonal seed-rhizome rate"}]}},"waterAndFertilizer":{"waterLevel":"high","waterRequirementMm":"1200–1400 mm","waterLabel":{"en":"High (1,200–1,400 mm; frequent light drip + heavy straw mulching)","mr":"जास्त (१,२००–१,४०० मि.मी.; हलके ठिबक + भरपूर पाचट आच्छादन)","hi":"अधिक (1,200–1,400 मिमी; हल्का ड्रिप + भारी मल्चिंग)"},"irrigationMethods":{"en":"Drip + Heavy Straw/Green-leaf Mulch","mr":"ठिबक + हिरवा पाला/पाचट आच्छादन","hi":"ड्रिप + पुआल/हरी पत्तियों की मल्चिंग"},"fertilizerRecommendation":{"en":"ICAR-IISR guideline: ~40–50 kg N, 24 kg P2O5, 32–40 kg K2O per acre in splits. Adjust per Soil Health Card.","mr":"ICAR-IISR शिफारस: ~४०–५० किलो नत्र, २४ किलो स्फुरद, ३२–४० किलो पालाश प्रति एकर.","hi":"ICAR-IISR दिशानिर्देश: ~40–50 किग्रा N, 24 किग्रा P2O5, 32–40 किग्रा K2O/एकड़।"},"organicOptions":{"en":"10–12 tonnes FYM/acre + Neem cake (400 kg/acre) + Green leaf mulch (2–3 times) + Trichoderma","mr":"१०–१२ टन शेणखत/एकर + निंबोळी पेंड + २–३ वेळा हिरव्या पाल्याचे आच्छादन","hi":"10–12 टन गोबर खाद/एकड़ + नीम खली + हरी पत्ती मल्चिंग"},"importantNutrients":{"en":"Potassium, Nitrogen, Phosphorus, Calcium, Zinc","mr":"पालाश, नत्र, स्फुरद, कॅल्शियम, झिंक","hi":"पोटाश, नाइट्रोजन, फास्फोरस, कैल्शियम, जिंक"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Soft Rot (Pythium) & Bacterial Wilt","mr":"मऊ कंदकुज व जिवाणूजन्य मर","hi":"नरम प्रकंद सड़न व जीवाणु मुरझान"},"symptoms":{"en":"Water-soaked collar, foul odor, and yellowing leaves pulling out easily.","mr":"बुंध्याजवळ पाणीदार कुजवा व दुर्गंध येऊन झाडे पिवळी पडतात.","hi":"तना आधार पर बदबूदार सड़न और पत्तियां पीली होकर आसानी से निकल जाती हैं।"},"prevention":{"en":"Disease-free seed, solarized beds, Trichoderma + Neem cake, zero waterlogging.","mr":"रोगमुक्त बेणे, ट्रायकोडर्मा + निंबोळी पेंड व उत्कृष्ट निचरा.","hi":"रोगमुक्त बीज, ट्राइकोडर्मा व उत्तम जल निकास।"},"management":{"en":"Immediately uproot affected clumps with surrounding soil and consult KVK.","mr":"रोगट बेटे मातीसह काढून नष्ट करा व केव्हीके सल्ल्याने आळवणी करा.","hi":"प्रभावित पौधे मिट्टी सहित हटाएं व KVK से परामर्श लें।"}}],"pests":[{"name":{"en":"Shoot Borer (Conogethes) & White Grub","mr":"खोडकीड व हुमणी अळी","hi":"तना छेदक व सफेद लट"},"symptoms":{"en":"Dead hearts with frass on shoots, or chewed rhizomes underground.","mr":"कोंब वाळून विष्ठा दिसते किंवा जमिनीत कंद कुरतडतात.","hi":"कल्ले सूखना या जमीन के अंदर कंद कटना।"},"prevention":{"en":"Clean cultivation and neem cake incorporation.","mr":"निंबोळी पेंड वापर व स्वच्छ बांध.","hi":"नीम खली का प्रयोग व साफ खेत।"},"management":{"en":"Cut bored shoots and follow KVK advisory.","mr":"कीडग्रस्त कोंब कापा व केव्हीके सल्ला घ्या.","hi":"संक्रमित कल्ले काटें व KVK सलाह लें।"}}]},"harvest":{"durationDays":{"min":200,"max":250,"label":"200–250 days (7–8.5 months)"},"indicators":{"en":"Leaves turn yellow and pseudostems dry and lodge.","mr":"पाने पिवळी पडून खोड वाळते व खाली झुकते.","hi":"पत्तियां पीली पड़कर तने सूख जाते हैं और झुक जाते हैं।"},"expectedYieldPerAcre":{"en":"60–100 quintals/acre (fresh ginger)","mr":"६०–१०० क्विंटल/एकर (ओले आले)","hi":"60–100 क्विंटल/एकड़ (ताजा अदरक)","minQuintal":60,"maxQuintal":100},"storageInstructions":{"en":"Wash gently, air-dry in shade, and store seed ginger in ventilated pits/sand layers treated with bio-control.","mr":"स्वच्छ धुवून सावलीत वाळवा; बेण्यासाठी वाळूच्या थरात व हवादार खड्ड्यात साठवा.","hi":"धोकर छाया में सुखाएं; बीज अदरक को हवादार गड्ढों में रेत की परतों में रखें।"}},"suitabilityProfile":{"suitableStates":["Karnataka","Maharashtra","Kerala","Assam","Meghalaya","Madhya Pradesh","Odisha"],"preferredIrrigation":["drip","sprinkler"],"minFarmSizeRecommendedAcres":0.25}}'::jsonb, 'ICAR-IISR Kozhikode / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Mahim / Nadia / Varada', 'Commercial / High Yield', '210–240',
  'Karnataka, Maharashtra, Kerala, Assam',
  '600–800 kg healthy disease-free seed rhizomes/acre',
  3600, '50 kg bag',
  '₹/50 kg bag', 'Indicative seasonal seed-rhizome rate',
  '{"traits":"Low fibre, bold rhizomes"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'ginger'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'IISR Varada / Rejatha', 'Improved (IISR)', '200–220',
  'Karnataka, Maharashtra, Kerala, Assam',
  '600–800 kg healthy disease-free seed rhizomes/acre',
  3600, '50 kg bag',
  '₹/50 kg bag', 'Indicative seasonal seed-rhizome rate',
  '{"traits":"High yield, good essential oil"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'ginger'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Zero tolerance for waterlogging; soft rot destroys entire beds rapidly.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचण्यास शून्य सहनशीलता; निचरा अत्यावश्यक.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव बिल्कुल सहन नहीं होता; नरम सड़न तेजी से फैलती है।'
FROM public.crop_knowledge WHERE slug = 'ginger'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Raise 25–30 cm high beds (1 m wide) with deep drainage trenches between beds. Incorporate well-decomposed farmyard manure or compost (10–12 tonnes FYM/acre + Neem cake (400 kg/acre) + Green leaf mulch (2–3 times) + Trichoderma). Ideal soil pH: 5.5–6.8.', '१ मीटर रुंद व २५–३० सें.मी. उंच गादीवाफे करून मधून खोल निचरा चारी ठेवा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (१०–१२ टन शेणखत/एकर + निंबोळी पेंड + २–३ वेळा हिरव्या पाल्याचे आच्छादन). आदर्श मातीचा सामू (pH): 5.5–6.8.', '1 मीटर चौड़ी व 25–30 सेमी ऊंची क्यारियां और बीच में गहरी जल निकास नालियां बनाएं। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (10–12 टन गोबर खाद/एकड़ + नीम खली + हरी पत्ती मल्चिंग)। उपयुक्त मिट्टी का pH: 5.5–6.8।'
FROM public.crop_knowledge WHERE slug = 'ginger'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (600–800 kg healthy disease-free seed rhizomes/acre). Recommended varieties: Mahim / Nadia / Varada, IISR Varada / Rejatha. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (६००–८०० किलो निरोगी मातृकंद बेणे/एकर). शिफारस केलेले वाण: Mahim / Nadia / Varada, IISR Varada / Rejatha. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (600–800 किग्रा स्वस्थ बीज प्रकंद/एकड़)। अनुशंसित किस्में: Mahim / Nadia / Varada, IISR Varada / Rejatha। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'ginger'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Select rhizomes ONLY from soft-rot-free plots; dip 30 min per IISR/KVK protocol + Trichoderma/Pseudomonas, shade-dry.', 'कंदकुज मुक्त शेतातीलच बेणे घ्या; ३० मिनिटे केव्हीके सुचवलेल्या द्रावणात प्रक्रिया करून सावलीत सुकवा.', 'केवल रोगमुक्त खेत से बीज लें; KVK सलाह अनुसार 30 मिनट उपचार कर छाया में सुखाएं।'
FROM public.crop_knowledge WHERE slug = 'ginger'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (May to June)',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during May to June at spacing 25 × 25 cm on raised bed and depth 4–5 cm. Expected emergence in 14–24 days.', 'मे ते जून मध्ये गादीवाफ्यावर २५ × २५ सें.मी. अंतरावर आणि ४–५ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 14–24 days.', 'मई से जून में बेड पर 25 × 25 सेमी की दूरी और 4–5 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 14–24 days।'
FROM public.crop_knowledge WHERE slug = 'ginger'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'High (1,200–1,400 mm; frequent light drip + heavy straw mulching). Preferred methods: Drip + Heavy Straw/Green-leaf Mulch. Avoid both moisture stress during flowering and prolonged waterlogging.', 'जास्त (१,२००–१,४०० मि.मी.; हलके ठिबक + भरपूर पाचट आच्छादन). योग्य पद्धती: ठिबक + हिरवा पाला/पाचट आच्छादन. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'अधिक (1,200–1,400 मिमी; हल्का ड्रिप + भारी मल्चिंग)। उपयुक्त विधियां: ड्रिप + पुआल/हरी पत्तियों की मल्चिंग। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'ginger'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–110)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR-IISR guideline: ~40–50 kg N, 24 kg P2O5, 32–40 kg K2O per acre in splits. Adjust per Soil Health Card. Key nutrients: Potassium, Nitrogen, Phosphorus, Calcium, Zinc.', 'ICAR-IISR शिफारस: ~४०–५० किलो नत्र, २४ किलो स्फुरद, ३२–४० किलो पालाश प्रति एकर. महत्त्वाची पोषकद्रव्ये: पालाश, नत्र, स्फुरद, कॅल्शियम, झिंक.', 'ICAR-IISR दिशानिर्देश: ~40–50 किग्रा N, 24 किग्रा P2O5, 32–40 किग्रा K2O/एकड़। प्रमुख पोषक तत्व: पोटाश, नाइट्रोजन, फास्फोरस, कैल्शियम, जिंक।'
FROM public.crop_knowledge WHERE slug = 'ginger'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'ginger'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–200 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Soft Rot (Pythium) & Bacterial Wilt and Shoot Borer (Conogethes) & White Grub. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. मऊ कंदकुज व जिवाणूजन्य मर आणि खोडकीड व हुमणी अळी साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। नरम प्रकंद सड़न व जीवाणु मुरझान तथा तना छेदक व सफेद लट की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'ginger'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 84–175',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'ginger'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 200–250',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Leaves turn yellow and pseudostems dry and lodge. Expected yield estimate: 60–100 quintals/acre (fresh ginger).', 'पाने पिवळी पडून खोड वाळते व खाली झुकते. अपेक्षित उत्पादन अंदाज: ६०–१०० क्विंटल/एकर (ओले आले).', 'पत्तियां पीली पड़कर तने सूख जाते हैं और झुक जाते हैं। अनुमानित उपज: 60–100 क्विंटल/एकड़ (ताजा अदरक)।'
FROM public.crop_knowledge WHERE slug = 'ginger'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Wash gently, air-dry in shade, and store seed ginger in ventilated pits/sand layers treated with bio-control.', 'स्वच्छ धुवून सावलीत वाळवा; बेण्यासाठी वाळूच्या थरात व हवादार खड्ड्यात साठवा.', 'धोकर छाया में सुखाएं; बीज अदरक को हवादार गड्ढों में रेत की परतों में रखें।'
FROM public.crop_knowledge WHERE slug = 'ginger'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'coriander', 'Coriander (Dhaniya)', 'कोथिंबीर / धणे', 'धनिया',
  'Coriandrum sativum', 'spices', 'Apiaceae',
  '/assets/crops/coriander.svg', ARRAY['Kharif', 'Rabi', 'Zaid']::TEXT[], ARRAY['Medium Black', 'Black Soil', 'Alluvial Soil', 'Sandy Loam']::TEXT[],
  6, 7.5, 'low',
  35, 120,
  ARRAY['dhaniya', 'kothimbir', 'dhane', 'coriandrum']::TEXT[], '{"shortDescription":{"en":"Quick-return culinary herb (leaf harvest in 30–40 days) and Rabi seed spice crop (100–120 days).","mr":"३०–४० दिवसांत कोथिंबीर आणि १००–१२० दिवसांत धणे देणारे अल्प मुदतीचे नगदी पीक.","hi":"हरी पत्ती (30–40 दिन) और साबुत मसाला बीज (100–120 दिन) दोनों के लिए प्रमुख फसल।"},"season":{"seasons":["Kharif","Rabi","Zaid"],"bestSowingMonths":{"en":"Oct–Nov (Grain/seed crop); Year-round staggered (Fresh Kothimbir)","mr":"ऑक्टो–नोव्हें (धणे); वर्षभर टप्प्याटप्प्याने (कोथिंबीर)","hi":"अक्तूबर–नवंबर (दाना धनिया); साल भर (हरी पत्ती)"},"temperatureC":{"min":15,"max":28,"label":"15–28°C (shade net helps in peak Summer)"},"climate":{"en":"Cool dry weather ideal for seed; moderate temperature with partial shade in Summer for green leaf.","mr":"धण्यासाठी थंड-कोरडे; उन्हाळी कोथिंबिरीसाठी ५०% शेडनेट उपयुक्त.","hi":"दाने हेतु ठंडा-शुष्क मौसम; गर्मी में हरी पत्ती हेतु हल्की छाया लाभदायक।"},"regionalVariations":{"en":"MP/Rajasthan/Gujarat lead seed coriander; peri-urban Maharashtra grows year-round fresh kothimbir.","mr":"पुणे, नाशिक व मुंबई परिसरात कोथिंबिरीची बारमाही शेती.","hi":"मप्र, राजस्थान व गुजरात में बीज धनिया; शहरों के पास हरी पत्ती वर्ष भर।"}},"soil":{"suitableTypes":["Medium Black","Black Soil","Alluvial Soil","Sandy Loam"],"suitableTypesLabel":{"en":"Well-drained Loamy to Medium Black Soils","mr":"निचऱ्याची मध्यम काळी व पोयट्याची जमीन","hi":"अच्छी जल निकास वाली दोमट व मध्यम काली मिट्टी"},"phMin":6,"phMax":7.5,"soilPreparation":{"en":"Fine, level flat beds (2 × 1 m or 3 × 2 m) for uniform germination.","mr":"सपाट वाफे तयार करून माती बारीक भुसभुशीत करा.","hi":"समतल क्यारियां बनाकर मिट्टी भुरभुरी करें।"},"drainage":{"en":"Avoid waterlogged soils to prevent stem gall and wilt.","mr":"पाणी साचल्यास मर रोग लागतो; निचरा ठेवा.","hi":"जलभराव से उकठा रोग होता है; जल निकास रखें।"}},"seedInfo":{"quantityPerAcre":{"en":"6–8 kg/acre (seed crop); 10–12 kg/acre (dense leafy kothimbir)","mr":"६–८ किलो/एकर (धणे); १०–१२ किलो (कोथिंबीर)","hi":"6–8 किग्रा/एकड़ (दाना); 10–12 किग्रा (हरी पत्ती)"},"treatment":{"en":"Rub whole fruits gently between wooden plank/palms to split into two mericarps (halves), soak 8–12 hours, and treat with Trichoderma (4 g/kg).","mr":"पेरणीपूर्वी धणे हलकेच रगडून दोन भाग (डाळ) करा, ८–१२ तास पाण्यात भिजवा व ट्रायकोडर्मा चोळा.","hi":"बुवाई से पहले साबुत धनिया को हल्के रगड़कर दो भाग करें, 8–12 घंटे भिगोएं व ट्राइकोडर्मा लगाएं।"},"spacing":{"en":"30 × 10 cm (seed); 15–20 cm rows or broadcast (leaf)","mr":"३० × १० सें.मी. (धणे); १५–२० सें.मी. (कोथिंबीर)","hi":"30 × 10 सेमी (दाना); 15–20 सेमी (पत्ती)"},"depth":{"en":"2–3 cm","mr":"२–३ सें.मी.","hi":"2–3 सेमी"},"germinationDays":{"min":8,"max":14,"label":"8–14 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":1200,"maxInrPerAcre":2400,"packNote":{"en":"Indicative certified seed ~₹160–240/kg","mr":"अंदाजे प्रमाणित बियाणे ~₹१६०–२४०/किलो","hi":"अनुमानित प्रमाणित बीज ~₹160–240/किग्रा"},"retailPrices":[{"variety":"ACr-1 / Pant Haritima (Certified)","packSize":"5 kg bag","approxPriceInr":950,"unit":"₹/5 kg bag","note":"Indicative retail estimate"}]}},"waterAndFertilizer":{"waterLevel":"low","waterRequirementMm":"250–350 mm","waterLabel":{"en":"Low to Moderate (250–350 mm; light frequent sprinkler/drip for leafy crop)","mr":"कमी ते मध्यम (२५०–३५० मि.मी.; कोथिंबिरीसाठी हलके तुषार सिंचन उत्तम)","hi":"कम से मध्यम (250–350 मिमी; हरी पत्ती हेतु हल्की फव्वारा सिंचाई उत्तम)"},"irrigationMethods":{"en":"Micro-sprinkler / Drip / Check basin","mr":"सूक्ष्म तुषार / ठिबक / वाफे","hi":"माइक्रो-स्प्रिंकलर / ड्रिप / क्यारी"},"fertilizerRecommendation":{"en":"ICAR-NRCSS guideline: ~20–24 kg N, 12–16 kg P2O5, 8–12 kg K2O per acre. For leafy harvest, split N after germination.","mr":"ICAR-NRCSS शिफारस: ~२०–२४ किलो नत्र, १२–१६ किलो स्फुरद, ८–१२ किलो पालाश प्रति एकर.","hi":"ICAR-NRCSS दिशानिर्देश: ~20–24 किग्रा N, 12–16 किग्रा P2O5, 8–12 किग्रा K2O/एकड़।"},"organicOptions":{"en":"4 tonnes well-rotted FYM/vermicompost/acre + Azotobacter + PSB","mr":"४ टन कुजलेले शेणखत/गांडूळखत/एकर","hi":"4 टन गोबर खाद/केंचुआ खाद/एकड़"},"importantNutrients":{"en":"Nitrogen (for lush foliage), Phosphorus, Potassium, Sulphur","mr":"नत्र, स्फुरद, पालाश, गंधक","hi":"नाइट्रोजन, फास्फोरस, पोटाश, सल्फर"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Powdery Mildew & Stem Gall","mr":"भुरी रोग व खोडावरील गाठी","hi":"चूर्णिल आसिता व तना पित्तिका"},"symptoms":{"en":"White powdery coating on leaves/umbels or tumor-like galls on stems.","mr":"पानांवर पांढरी भुकटी किंवा खोडावर गाठी.","hi":"पत्तियों पर सफेद पाउडर या तनों पर गांठें।"},"prevention":{"en":"Disease-free seed, crop rotation, avoid damp shade.","mr":"रोगमुक्त बियाणे व पीक फेरपालट.","hi":"स्वस्थ बीज व फसल चक्र।"},"management":{"en":"For leafy crop avoid harsh chemicals; consult KVK for safe organic/wettable sulphur on seed crop.","mr":"कोथिंबिरीवर रासायनिक औषधे टाळा; धणे पिकासाठी केव्हीके सल्ला घ्या.","hi":"हरी पत्ती पर रसायन से बचें; दाने हेतु KVK सलाह लें।"}}],"pests":[{"name":{"en":"Aphids (Mava)","mr":"मावा","hi":"माहू"},"symptoms":{"en":"Sticky honeydew and curled umbels during flowering.","mr":"फुलोऱ्यात मावा चिकट स्त्राव सोडतो.","hi":"फूल आने पर चिपचिपा पदार्थ व उपज में कमी।"},"prevention":{"en":"Yellow sticky traps (6/acre).","mr":"पिवळे चिकट सापळे.","hi":"पीले चिपचिपे ट्रैप।"},"management":{"en":"Spray neem soap/extract in evening; do not spray harsh insecticides during bee pollination.","mr":"मधमाश्यांच्या संरक्षणासाठी सायंकाळी निंबोळी अर्क वापरा.","hi":"शाम को नीम अर्क छिड़कें ताकि मधुमक्खियां सुरक्षित रहें।"}}]},"harvest":{"durationDays":{"min":35,"max":120,"label":"35–45 days (green leaf); 100–120 days (dry seed)"},"indicators":{"en":"Cut/pull tender 15–20 cm green shoots for leaf; harvest seed crop when 50% grains turn straw-yellow.","mr":"कोथिंबिरीसाठी १५–२० सें.मी. उंचीवर उपटा/कापा; धण्यासाठी ५०% दाणे पिवळे होताच कापणी करा.","hi":"हरी पत्ती 15–20 सेमी पर काटें; दाने के लिए 50% दाने पीले पड़ने पर कटाई करें।"},"expectedYieldPerAcre":{"en":"30–45 quintals/acre (green leaf) or 5–7 quintals/acre (dry seed)","mr":"३०–४५ क्विंटल/एकर (हिरवी कोथिंबीर) किंवा ५–७ क्विंटल (धणे)","hi":"30–45 क्विंटल/एकड़ (हरी पत्ती) या 5–7 क्विंटल (साबुत धनिया)","minQuintal":5,"maxQuintal":45},"storageInstructions":{"en":"Tie leafy bunches in damp gunny cloth for cool morning market; dry seed crop in shade to retain green/golden aroma and store <9% moisture.","mr":"कोथिंबिरीच्या जुड्या ओल्या बारदानात ठेवून पहाटे विक्रीस पाठवा; धणे सावलीत वाळवून हवाबंद ठेवा.","hi":"हरी गड्डियां नम बोरी में रखकर सुबह मंडी भेजें; बीज धनिया छाया में सुखाकर रखें।"}},"suitabilityProfile":{"suitableStates":["Madhya Pradesh","Rajasthan","Gujarat","Maharashtra","Andhra Pradesh","Uttar Pradesh","Karnataka"],"preferredIrrigation":["sprinkler","drip","borewell"],"minFarmSizeRecommendedAcres":0.1}}'::jsonb, 'ICAR-NRCSS Ajmer / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Pant Haritima / Sadhana', 'Dual Purpose (Leaf + Seed)', '110–125',
  'Madhya Pradesh, Rajasthan, Gujarat, Maharashtra',
  '6–8 kg/acre (seed crop); 10–12 kg/acre (dense leafy kothimbir)',
  950, '5 kg bag',
  '₹/5 kg bag', 'Indicative retail estimate',
  '{"traits":"Rich aroma, tolerant to stem gall"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'coriander'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'ACr-1 (Ajmer Coriander-1)', 'Improved Seed/Leaf', '115–125',
  'Madhya Pradesh, Rajasthan, Gujarat, Maharashtra',
  '6–8 kg/acre (seed crop); 10–12 kg/acre (dense leafy kothimbir)',
  950, '5 kg bag',
  '₹/5 kg bag', 'Indicative retail estimate',
  '{"traits":"NRCSS Ajmer variety, powdery mildew tolerant"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'coriander'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Surabhi / Local Kothimbir', 'Leafy', '35–45',
  'Madhya Pradesh, Rajasthan, Gujarat, Maharashtra',
  '6–8 kg/acre (seed crop); 10–12 kg/acre (dense leafy kothimbir)',
  950, '5 kg bag',
  '₹/5 kg bag', 'Indicative retail estimate',
  '{"traits":"Fast lush green foliage"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'coriander'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Avoid waterlogged soils to prevent stem gall and wilt.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचल्यास मर रोग लागतो; निचरा ठेवा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव से उकठा रोग होता है; जल निकास रखें।'
FROM public.crop_knowledge WHERE slug = 'coriander'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Fine, level flat beds (2 × 1 m or 3 × 2 m) for uniform germination. Incorporate well-decomposed farmyard manure or compost (4 tonnes well-rotted FYM/vermicompost/acre + Azotobacter + PSB). Ideal soil pH: 6–7.5.', 'सपाट वाफे तयार करून माती बारीक भुसभुशीत करा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (४ टन कुजलेले शेणखत/गांडूळखत/एकर). आदर्श मातीचा सामू (pH): 6–7.5.', 'समतल क्यारियां बनाकर मिट्टी भुरभुरी करें। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (4 टन गोबर खाद/केंचुआ खाद/एकड़)। उपयुक्त मिट्टी का pH: 6–7.5।'
FROM public.crop_knowledge WHERE slug = 'coriander'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (6–8 kg/acre (seed crop); 10–12 kg/acre (dense leafy kothimbir)). Recommended varieties: Pant Haritima / Sadhana, ACr-1 (Ajmer Coriander-1), Surabhi / Local Kothimbir. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (६–८ किलो/एकर (धणे); १०–१२ किलो (कोथिंबीर)). शिफारस केलेले वाण: Pant Haritima / Sadhana, ACr-1 (Ajmer Coriander-1), Surabhi / Local Kothimbir. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (6–8 किग्रा/एकड़ (दाना); 10–12 किग्रा (हरी पत्ती))। अनुशंसित किस्में: Pant Haritima / Sadhana, ACr-1 (Ajmer Coriander-1), Surabhi / Local Kothimbir। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'coriander'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Rub whole fruits gently between wooden plank/palms to split into two mericarps (halves), soak 8–12 hours, and treat with Trichoderma (4 g/kg).', 'पेरणीपूर्वी धणे हलकेच रगडून दोन भाग (डाळ) करा, ८–१२ तास पाण्यात भिजवा व ट्रायकोडर्मा चोळा.', 'बुवाई से पहले साबुत धनिया को हल्के रगड़कर दो भाग करें, 8–12 घंटे भिगोएं व ट्राइकोडर्मा लगाएं।'
FROM public.crop_knowledge WHERE slug = 'coriander'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (Oct–Nov (Grain/seed crop); Year-round staggered (Fresh Kothimbir))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during Oct–Nov (Grain/seed crop); Year-round staggered (Fresh Kothimbir) at spacing 30 × 10 cm (seed); 15–20 cm rows or broadcast (leaf) and depth 2–3 cm. Expected emergence in 8–14 days.', 'ऑक्टो–नोव्हें (धणे); वर्षभर टप्प्याटप्प्याने (कोथिंबीर) मध्ये ३० × १० सें.मी. (धणे); १५–२० सें.मी. (कोथिंबीर) अंतरावर आणि २–३ सें.मी. खोलीवर लागवड/पेरणी करा. उगवण कालावधी: 8–14 days.', 'अक्तूबर–नवंबर (दाना धनिया); साल भर (हरी पत्ती) में 30 × 10 सेमी (दाना); 15–20 सेमी (पत्ती) की दूरी और 2–3 सेमी गहराई पर बुवाई/रोपाई करें। अंकुरण समय: 8–14 days।'
FROM public.crop_knowledge WHERE slug = 'coriander'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Low to Moderate (250–350 mm; light frequent sprinkler/drip for leafy crop). Preferred methods: Micro-sprinkler / Drip / Check basin. Avoid both moisture stress during flowering and prolonged waterlogging.', 'कमी ते मध्यम (२५०–३५० मि.मी.; कोथिंबिरीसाठी हलके तुषार सिंचन उत्तम). योग्य पद्धती: सूक्ष्म तुषार / ठिबक / वाफे. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'कम से मध्यम (250–350 मिमी; हरी पत्ती हेतु हल्की फव्वारा सिंचाई उत्तम)। उपयुक्त विधियां: माइक्रो-स्प्रिंकलर / ड्रिप / क्यारी। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'coriander'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–19)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR-NRCSS guideline: ~20–24 kg N, 12–16 kg P2O5, 8–12 kg K2O per acre. For leafy harvest, split N after germination. Key nutrients: Nitrogen (for lush foliage), Phosphorus, Potassium, Sulphur.', 'ICAR-NRCSS शिफारस: ~२०–२४ किलो नत्र, १२–१६ किलो स्फुरद, ८–१२ किलो पालाश प्रति एकर. महत्त्वाची पोषकद्रव्ये: नत्र, स्फुरद, पालाश, गंधक.', 'ICAR-NRCSS दिशानिर्देश: ~20–24 किग्रा N, 12–16 किग्रा P2O5, 8–12 किग्रा K2O/एकड़। प्रमुख पोषक तत्व: नाइट्रोजन, फास्फोरस, पोटाश, सल्फर।'
FROM public.crop_knowledge WHERE slug = 'coriander'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'coriander'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–96 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Powdery Mildew & Stem Gall and Aphids (Mava). Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. भुरी रोग व खोडावरील गाठी आणि मावा साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। चूर्णिल आसिता व तना पित्तिका तथा माहू की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'coriander'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 25–84',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'coriander'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 35–120',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Cut/pull tender 15–20 cm green shoots for leaf; harvest seed crop when 50% grains turn straw-yellow. Expected yield estimate: 30–45 quintals/acre (green leaf) or 5–7 quintals/acre (dry seed).', 'कोथिंबिरीसाठी १५–२० सें.मी. उंचीवर उपटा/कापा; धण्यासाठी ५०% दाणे पिवळे होताच कापणी करा. अपेक्षित उत्पादन अंदाज: ३०–४५ क्विंटल/एकर (हिरवी कोथिंबीर) किंवा ५–७ क्विंटल (धणे).', 'हरी पत्ती 15–20 सेमी पर काटें; दाने के लिए 50% दाने पीले पड़ने पर कटाई करें। अनुमानित उपज: 30–45 क्विंटल/एकड़ (हरी पत्ती) या 5–7 क्विंटल (साबुत धनिया)।'
FROM public.crop_knowledge WHERE slug = 'coriander'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Tie leafy bunches in damp gunny cloth for cool morning market; dry seed crop in shade to retain green/golden aroma and store <9% moisture.', 'कोथिंबिरीच्या जुड्या ओल्या बारदानात ठेवून पहाटे विक्रीस पाठवा; धणे सावलीत वाळवून हवाबंद ठेवा.', 'हरी गड्डियां नम बोरी में रखकर सुबह मंडी भेजें; बीज धनिया छाया में सुखाकर रखें।'
FROM public.crop_knowledge WHERE slug = 'coriander'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'banana', 'Banana', 'केळी', 'केला',
  'Musa acuminata', 'fruits', 'Musaceae',
  '/assets/crops/banana.svg', ARRAY['Kharif', 'Year-round']::TEXT[], ARRAY['Alluvial Soil', 'Medium Black', 'Black Soil', 'Clay Loam']::TEXT[],
  6, 7.5, 'very_high',
  300, 365,
  ARRAY['keli', 'kela', 'grand naine', 'g9', 'musa']::TEXT[], '{"shortDescription":{"en":"High-yielding perennial-type fruit crop grown from tissue-culture Grand Naine (G-9) plantlets with drip fertigation.","mr":"टिश्यू कल्चर ग्रँड नैन (G-9) रोपांद्वारे ठिबक व फर्टिगेशनवर घेतले जाणारे उच्च उत्पन्न देणारे फळपीक.","hi":"टिशू कल्चर ग्रैंड नेन (G-9) पौध से ड्रिप व फर्टिगेशन पर उगाई जाने वाली उच्च उपज फल फसल।"},"season":{"seasons":["Kharif","Year-round"],"bestSowingMonths":{"en":"June–July (Mrig Bahar); Oct–Nov (Kande Bahar)","mr":"जून–जुलै (मृग बहार); ऑक्टो–नोव्हें (कांदे बहार)","hi":"जून–जुलाई (मृग बहार); अक्तूबर–नवंबर"},"temperatureC":{"min":18,"max":35,"label":"18–35°C (chilling injury <12°C)"},"climate":{"en":"Warm, humid tropical climate; strong hot winds shred leaves—plant windbreak border.","mr":"उबदार व दमट हवामान; वादळी वाऱ्यापासून बचावासाठी शेवरी/बांबूचे कुंपण लावा.","hi":"गर्म-आर्द्र जलवायु; तेज हवा से बचाव हेतु मेड़ पर वायु-अवरोधक लगाएं।"},"regionalVariations":{"en":"Jalgaon/Solapur/Nanded (MH), Gujarat (Bharuch/Surat), AP, TN, and Bihar.","mr":"जळगाव, सोलापूर, नांदेड व कोल्हापूर जिल्ह्यांत केळीची प्रमुख लागवड.","hi":"महाराष्ट्र (जलगांव-सोलापुर), गुजरात, तमिलनाडु और आंध्र प्रमुख उत्पादक हैं।"}},"soil":{"suitableTypes":["Alluvial Soil","Medium Black","Black Soil","Clay Loam"],"suitableTypesLabel":{"en":"Deep (>1 m), fertile, well-drained Alluvial & Medium Black Soils","mr":"खोल (>१ मीटर), सुपीक व उत्तम निचऱ्याची गाळाची किंवा मध्यम काळी जमीन","hi":"गहरी (>1 मीटर), उपजाऊ व अच्छी जल निकास वाली दोमट व काली मिट्टी"},"phMin":6,"phMax":7.5,"soilPreparation":{"en":"Deep ploughing + subsoiling; dig 45 × 45 × 45 cm pits or deep furrows at 1.5 × 1.5 m or 1.8 × 1.5 m.","mr":"खोल नांगरट करून ५×५ फूट किंवा ६×५ फूट अंतरावर सऱ्या किंवा ४५×४५×४५ सें.मी. खड्डे करा.","hi":"गहरी जुताई कर 1.5 × 1.5 मीटर या 1.8 × 1.5 मीटर पर 45 सेमी गड्ढे/नालियां बनाएं।"},"drainage":{"en":"Very sensitive to poor drainage & soil salinity; drain channels must prevent root suffocation.","mr":"क्षारयुक्त जमीन व पाणी साचणे टाळा; निचरा अत्यावश्यक.","hi":"लवणीयता व जलभराव सहन नहीं होता; उचित जल निकास रखें।"}},"seedInfo":{"quantityPerAcre":{"en":"1,200–1,450 virus-indexed tissue culture plants/acre (at 1.8 × 1.5 m or 1.5 × 1.8 m)","mr":"१,२००–१,४५० टिश्यू कल्चर रोपे/एकर","hi":"1,200–1,450 टिशू कल्चर पौधे/एकड़"},"treatment":{"en":"Procure DBT-certified virus-indexed hardened tissue culture plants; drench planting pits with Trichoderma + Neem cake.","mr":"प्रमाणित प्रयोगशाळेतील विषाणूमुक्त टिश्यू कल्चर रोपे निवडा; खड्ड्यात ट्रायकोडर्मा + निंबोळी पेंड वापरा.","hi":"प्रमाणित वायरस-मुक्त टिशू कल्चर पौधे लें; गड्ढों में ट्राइकोडर्मा व नीम खली मिलाएं।"},"spacing":{"en":"1.8 × 1.5 m (6 × 5 ft) or 1.5 × 1.5 m (5 × 5 ft)","mr":"६ × ५ फूट (१.८ × १.५ मी.) किंवा ५ × ५ फूट","hi":"1.8 × 1.5 मीटर (6 × 5 फीट)"},"depth":{"en":"Root ball level in pit","mr":"मुळ्यांचा गोळा जमिनीच्या पातळीवर","hi":"जड़ बॉल भूमि स्तर पर"},"germinationDays":{"min":7,"max":15,"label":"Hardened tissue-culture plantlets establish in 7–15 days"},"seedCostEstimate":{"available":true,"minInrPerAcre":18000,"maxInrPerAcre":26000,"packNote":{"en":"Indicative DBT-certified tissue culture G-9 plantlet ~₹14–18/plant (~1,300 plants/acre)","mr":"अंदाजे टिश्यू कल्चर G-9 रोप ~₹१४–१८/रोप (~१,३०० रोपे/एकर)","hi":"अनुमानित टिशू कल्चर G-9 पौधा ~₹14–18/पौधा (~1,300 पौधे/एकड़)"},"retailPrices":[{"variety":"Grand Naine (G-9) Tissue Culture","packSize":"Per hardened plantlet","approxPriceInr":16,"unit":"₹/plant","note":"Indicative certified lab rate"}]}},"waterAndFertilizer":{"waterLevel":"very_high","waterRequirementMm":"1600–2000 mm","waterLabel":{"en":"Very High (1,600–2,000 mm; daily/alternate-day inline drip recommended)","mr":"खूप जास्त (१,६००–२,००० मि.मी.; ठिबक सिंचन अत्यावश्यक)","hi":"बहुत अधिक (1,600–2,000 मिमी; दैनिक/एकांतर ड्रिप आवश्यक)"},"irrigationMethods":{"en":"Inline Drip + Fertigation (essential)","mr":"इनलाईन ठिबक + विद्राव्य खते (फर्टिगेशन)","hi":"इनलाइन ड्रिप + फर्टिगेशन"},"fertilizerRecommendation":{"en":"ICAR-NRCB guideline: ~200 g N, 40–60 g P2O5, 250–300 g K2O per plant across 10 months (very high potash demand!). Adjust per Soil Health Card.","mr":"ICAR-NRCB शिफारस: प्रति झाड ~२०० ग्रॅम नत्र, ४०–६० ग्रॅम स्फुरद, २५०–३०० ग्रॅम पालाश (पालाशची गरज सर्वाधिक).","hi":"ICAR-NRCB दिशानिर्देश: ~200 ग्राम N, 40–60 ग्राम P2O5, 250–300 ग्राम K2O/पौधा (पोटाश की मांग अधिक)।"},"organicOptions":{"en":"10 kg FYM + 500 g Neem cake per pit + Azospirillum, PSB, VAM","mr":"प्रति खड्डा १० किलो शेणखत + ५०० ग्रॅम निंबोळी पेंड + जीवाणू खते","hi":"प्रति गड्ढा 10 किग्रा गोबर खाद + 500 ग्राम नीम खली"},"importantNutrients":{"en":"Potassium, Nitrogen, Phosphorus, Magnesium, Boron, Zinc","mr":"पालाश, नत्र, स्फुरद, मॅग्नेशियम, बोरॉन, झिंक","hi":"पोटाश, नाइट्रोजन, फास्फोरस, मैग्नीशियम, बोरॉन, जिंक"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Sigatoka Leaf Spot (Karpa)","mr":"सिगाटोका करपा","hi":"सिगाटोका पत्ती धब्बा"},"symptoms":{"en":"Yellow streaks turning rusty-brown necrotic patches along leaf veins.","mr":"पानांवर पिवळसर रेषा पडून नंतर तपकिरी चट्टे होतात.","hi":"पत्तियों की नसों के साथ पीली धारियां जो भूरे धब्बों में बदलती हैं।"},"prevention":{"en":"Proper spacing, drainage, and pruning severely infected dried leaves.","mr":"योग्य अंतर, निचरा व सुकलेली रोगट पाने कापून नष्ट करा.","hi":"उचित दूरी, जल निकास व सूखी पत्तियां हटाएं।"},"management":{"en":"Consult KVK/NRCB for preventive fungicide schedule in humid monsoon.","mr":"पावसाळ्यात केव्हीके सल्ल्याने संरक्षक फवारणी करा.","hi":"मानसून में KVK सलाह से सुरक्षित उपचार करें।"}},{"name":{"en":"Fusarium Wilt (Panama) & Bunchy Top Virus","mr":"पनामा मर व बंची टॉप विषाणू","hi":"पनामा उकठा व गुच्छा शीर्ष विषाणु"},"symptoms":{"en":"Yellowing of older leaves collapsing around pseudostem or choked rosette crown.","mr":"जुनी पाने पिवळी पडून खोडाभोवती लोंबकळतात किंवा शेंडा गुच्छ होतो.","hi":"पुरानी पत्तियां पीली पड़कर लटकती हैं या ऊपरी पत्ते गुच्छे जैसे हो जाते हैं।"},"prevention":{"en":"Always buy certified virus-indexed tissue culture plants and rotate crops.","mr":"प्रमाणित टिश्यू कल्चर रोपे वापरा व पीक फेरपालट करा.","hi":"प्रमाणित टिशू कल्चर पौधे व फसल चक्र अपनाएं।"},"management":{"en":"Rogue bunchy-top plants immediately; manage banana aphid vectors.","mr":"बंची टॉप झाडे उपटून नष्ट करा.","hi":"बंची टॉप पौधे तुरंत उखाड़कर नष्ट करें।"}}],"pests":[{"name":{"en":"Pseudostem Weevil & Rhizome Weevil","mr":"खोड भुंगा व कंद भुंगा","hi":"तना घुन व प्रकंद घुन"},"symptoms":{"en":"Jelly-like sap oozing from bored pseudostem; toppling plants.","mr":"खोडातून चिकट द्रव बाहेर येऊन झाड कमकुवत होते.","hi":"तने से जेली जैसा स्राव निकलता है और पौधा गिर सकता है।"},"prevention":{"en":"Clean field sanitation, remove dry leaf sheaths, set pseudostem traps.","mr":"वाळलेले पोंगे काढा व सडलेल्या खोडाचे सापळे लावा.","hi":"सूखे आवरण हटाएं व तना ट्रैप लगाएं।"},"management":{"en":"Consult KVK for stem injection/biocontrol.","mr":"केव्हीके सल्ल्याने खोड उपचार करा.","hi":"KVK परामर्श से उपचार करें।"}}]},"harvest":{"durationDays":{"min":300,"max":365,"label":"300–365 days (10–12 months)"},"indicators":{"en":"Angles on fingers round out, floral remnants dry, and bunch fills uniformly (~75–80% maturity for transport).","mr":"केळीच्या बोटांच्या धारा गोलाकार होतात व टोकाची फुले सुकतात (७५–८०% पक्वतेवर कापणी).","hi":"फलों के कोने गोल हो जाते हैं और सिरे सूख जाते हैं (75–80% परिपक्वता पर कटाई)।"},"expectedYieldPerAcre":{"en":"250–380 quintals/acre (25–38 tonnes/acre)","mr":"२५०–३८० क्विंटल/एकर (२५–३८ टन/एकर)","hi":"250–380 क्विंटल/एकड़ (25–38 टन/एकड़)","minQuintal":250,"maxQuintal":380},"storageInstructions":{"en":"Bag bunches on plant with perforated skirt bags to prevent sunburn/scars; transport cushioned in foam/crates without bruising.","mr":"घडांवर हवादार पिशव्या (स्कर्टिंग) लावा; कापणीनंतर फोम व क्रेटमध्ये सुरक्षित वाहतूक करा.","hi":"बगीचे में घारों को छिद्रित बैग से ढकें; कटाई के बाद फोम के साथ सुरक्षित परिवहन करें।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Gujarat","Andhra Pradesh","Tamil Nadu","Karnataka","Madhya Pradesh","Uttar Pradesh","Bihar"],"preferredIrrigation":["drip"],"minFarmSizeRecommendedAcres":0.5}}'::jsonb, 'ICAR-NRC Banana Tiruchirappalli / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Grand Naine (G-9)', 'Tissue Culture Cavendish', '330–365',
  'Maharashtra, Gujarat, Andhra Pradesh, Tamil Nadu',
  '1,200–1,450 virus-indexed tissue culture plants/acre (at 1.8 × 1.5 m or 1.5 × 1.8 m)',
  16, 'Per hardened plantlet',
  '₹/plant', 'Indicative certified lab rate',
  '{"traits":"Export & domestic standard, uniform bunches"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'banana'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Shreemanti / Basrai', 'Dwarf Cavendish', '340–380',
  'Maharashtra, Gujarat, Andhra Pradesh, Tamil Nadu',
  '1,200–1,450 virus-indexed tissue culture plants/acre (at 1.8 × 1.5 m or 1.5 × 1.8 m)',
  16, 'Per hardened plantlet',
  '₹/plant', 'Indicative certified lab rate',
  '{"traits":"Wind-tolerant dwarf stature"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'banana'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Yelakki / Nendran', 'Regional Specialty', '330–360',
  'Maharashtra, Gujarat, Andhra Pradesh, Tamil Nadu',
  '1,200–1,450 virus-indexed tissue culture plants/acre (at 1.8 × 1.5 m or 1.5 × 1.8 m)',
  16, 'Per hardened plantlet',
  '₹/plant', 'Indicative certified lab rate',
  '{"traits":"Popular in Karnataka/Kerala"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'banana'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Very sensitive to poor drainage & soil salinity; drain channels must prevent root suffocation.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. क्षारयुक्त जमीन व पाणी साचणे टाळा; निचरा अत्यावश्यक.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। लवणीयता व जलभराव सहन नहीं होता; उचित जल निकास रखें।'
FROM public.crop_knowledge WHERE slug = 'banana'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Deep ploughing + subsoiling; dig 45 × 45 × 45 cm pits or deep furrows at 1.5 × 1.5 m or 1.8 × 1.5 m. Incorporate well-decomposed farmyard manure or compost (10 kg FYM + 500 g Neem cake per pit + Azospirillum, PSB, VAM). Ideal soil pH: 6–7.5.', 'खोल नांगरट करून ५×५ फूट किंवा ६×५ फूट अंतरावर सऱ्या किंवा ४५×४५×४५ सें.मी. खड्डे करा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (प्रति खड्डा १० किलो शेणखत + ५०० ग्रॅम निंबोळी पेंड + जीवाणू खते). आदर्श मातीचा सामू (pH): 6–7.5.', 'गहरी जुताई कर 1.5 × 1.5 मीटर या 1.8 × 1.5 मीटर पर 45 सेमी गड्ढे/नालियां बनाएं। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (प्रति गड्ढा 10 किग्रा गोबर खाद + 500 ग्राम नीम खली)। उपयुक्त मिट्टी का pH: 6–7.5।'
FROM public.crop_knowledge WHERE slug = 'banana'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (1,200–1,450 virus-indexed tissue culture plants/acre (at 1.8 × 1.5 m or 1.5 × 1.8 m)). Recommended varieties: Grand Naine (G-9), Shreemanti / Basrai, Yelakki / Nendran. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (१,२००–१,४५० टिश्यू कल्चर रोपे/एकर). शिफारस केलेले वाण: Grand Naine (G-9), Shreemanti / Basrai, Yelakki / Nendran. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (1,200–1,450 टिशू कल्चर पौधे/एकड़)। अनुशंसित किस्में: Grand Naine (G-9), Shreemanti / Basrai, Yelakki / Nendran। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'banana'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Procure DBT-certified virus-indexed hardened tissue culture plants; drench planting pits with Trichoderma + Neem cake.', 'प्रमाणित प्रयोगशाळेतील विषाणूमुक्त टिश्यू कल्चर रोपे निवडा; खड्ड्यात ट्रायकोडर्मा + निंबोळी पेंड वापरा.', 'प्रमाणित वायरस-मुक्त टिशू कल्चर पौधे लें; गड्ढों में ट्राइकोडर्मा व नीम खली मिलाएं।'
FROM public.crop_knowledge WHERE slug = 'banana'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (June–July (Mrig Bahar); Oct–Nov (Kande Bahar))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during June–July (Mrig Bahar); Oct–Nov (Kande Bahar) at spacing 1.8 × 1.5 m (6 × 5 ft) or 1.5 × 1.5 m (5 × 5 ft) and depth Root ball level in pit. Expected emergence in Hardened tissue-culture plantlets establish in 7–15 days.', 'जून–जुलै (मृग बहार); ऑक्टो–नोव्हें (कांदे बहार) मध्ये ६ × ५ फूट (१.८ × १.५ मी.) किंवा ५ × ५ फूट अंतरावर आणि मुळ्यांचा गोळा जमिनीच्या पातळीवर खोलीवर लागवड/पेरणी करा. उगवण कालावधी: Hardened tissue-culture plantlets establish in 7–15 days.', 'जून–जुलाई (मृग बहार); अक्तूबर–नवंबर में 1.8 × 1.5 मीटर (6 × 5 फीट) की दूरी और जड़ बॉल भूमि स्तर पर गहराई पर बुवाई/रोपाई करें। अंकुरण समय: Hardened tissue-culture plantlets establish in 7–15 days।'
FROM public.crop_knowledge WHERE slug = 'banana'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Very High (1,600–2,000 mm; daily/alternate-day inline drip recommended). Preferred methods: Inline Drip + Fertigation (essential). Avoid both moisture stress during flowering and prolonged waterlogging.', 'खूप जास्त (१,६००–२,००० मि.मी.; ठिबक सिंचन अत्यावश्यक). योग्य पद्धती: इनलाईन ठिबक + विद्राव्य खते (फर्टिगेशन). फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'बहुत अधिक (1,600–2,000 मिमी; दैनिक/एकांतर ड्रिप आवश्यक)। उपयुक्त विधियां: इनलाइन ड्रिप + फर्टिगेशन। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'banana'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–165)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR-NRCB guideline: ~200 g N, 40–60 g P2O5, 250–300 g K2O per plant across 10 months (very high potash demand!). Adjust per Soil Health Card. Key nutrients: Potassium, Nitrogen, Phosphorus, Magnesium, Boron, Zinc.', 'ICAR-NRCB शिफारस: प्रति झाड ~२०० ग्रॅम नत्र, ४०–६० ग्रॅम स्फुरद, २५०–३०० ग्रॅम पालाश (पालाशची गरज सर्वाधिक). महत्त्वाची पोषकद्रव्ये: पालाश, नत्र, स्फुरद, मॅग्नेशियम, बोरॉन, झिंक.', 'ICAR-NRCB दिशानिर्देश: ~200 ग्राम N, 40–60 ग्राम P2O5, 250–300 ग्राम K2O/पौधा (पोटाश की मांग अधिक)। प्रमुख पोषक तत्व: पोटाश, नाइट्रोजन, फास्फोरस, मैग्नीशियम, बोरॉन, जिंक।'
FROM public.crop_knowledge WHERE slug = 'banana'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'banana'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–292 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Sigatoka Leaf Spot (Karpa), Fusarium Wilt (Panama) & Bunchy Top Virus and Pseudostem Weevil & Rhizome Weevil. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. सिगाटोका करपा, पनामा मर व बंची टॉप विषाणू आणि खोड भुंगा व कंद भुंगा साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। सिगाटोका पत्ती धब्बा, पनामा उकठा व गुच्छा शीर्ष विषाणु तथा तना घुन व प्रकंद घुन की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'banana'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 126–255',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'banana'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 300–365',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Angles on fingers round out, floral remnants dry, and bunch fills uniformly (~75–80% maturity for transport). Expected yield estimate: 250–380 quintals/acre (25–38 tonnes/acre).', 'केळीच्या बोटांच्या धारा गोलाकार होतात व टोकाची फुले सुकतात (७५–८०% पक्वतेवर कापणी). अपेक्षित उत्पादन अंदाज: २५०–३८० क्विंटल/एकर (२५–३८ टन/एकर).', 'फलों के कोने गोल हो जाते हैं और सिरे सूख जाते हैं (75–80% परिपक्वता पर कटाई)। अनुमानित उपज: 250–380 क्विंटल/एकड़ (25–38 टन/एकड़)।'
FROM public.crop_knowledge WHERE slug = 'banana'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Bag bunches on plant with perforated skirt bags to prevent sunburn/scars; transport cushioned in foam/crates without bruising.', 'घडांवर हवादार पिशव्या (स्कर्टिंग) लावा; कापणीनंतर फोम व क्रेटमध्ये सुरक्षित वाहतूक करा.', 'बगीचे में घारों को छिद्रित बैग से ढकें; कटाई के बाद फोम के साथ सुरक्षित परिवहन करें।'
FROM public.crop_knowledge WHERE slug = 'banana'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'pomegranate', 'Pomegranate', 'डाळिंब', 'अनार',
  'Punica granatum', 'fruits', 'Lythraceae',
  '/assets/crops/pomegranate.svg', ARRAY['Year-round']::TEXT[], ARRAY['Red Soil', 'Medium Black', 'Sandy Loam', 'Laterite Soil']::TEXT[],
  6, 7.8, 'moderate',
  155, 185,
  ARRAY['dalimb', 'anar', 'bhagwa', 'punica granatum']::TEXT[], '{"shortDescription":{"en":"Drought-tolerant arid/semi-arid orchard crop prized for Bhagwa variety fruits and high export potential.","mr":"दुष्काळी व कमी पावसाच्या भागात भगवा वाणाद्वारे उच्च उत्पन्न देणारे फळबाग पीक.","hi":"कम वर्षा व अर्ध-शुष्क क्षेत्रों की प्रमुख फल फसल (भगवा किस्म अत्यंत लोकप्रिय)।"},"season":{"seasons":["Year-round"],"bestSowingMonths":{"en":"June–Aug or Dec–Jan planting; Bahar regulation: Mrig (June), Hast (Sept), Ambia (Jan)","mr":"जून–ऑगस्ट किंवा डिसें–जाने लागवड; बहार नियोजन: मृग, हस्त किंवा आंबिया बहार","hi":"जून–अगस्त या दिसंबर–जनवरी रोपाई; मृग/हस्त/अंबिया बहार"},"temperatureC":{"min":15,"max":38,"label":"15–38°C (semi-arid dry climate best)"},"climate":{"en":"Semi-arid warm climate; dry weather during flowering & ripening reduces bacterial blight (Telya).","mr":"निम-शुष्क कोरडे हवामान; तेल्या रोगापासून बचावासाठी हस्त/आंबिया बहार अधिक सुरक्षित.","hi":"अर्ध-शुष्क जलवायु; फल पकते समय सूखा मौसम तेल्या रोग से बचाता है।"},"regionalVariations":{"en":"Solapur, Nashik, Sangli, Ahmednagar (MH), Gujarat (Kutch), Rajasthan, and Karnataka.","mr":"सोलापूर, नाशिक, सांगली व अहिल्यानगर डाळिंब उत्पादनाची प्रमुख केंद्रे.","hi":"महाराष्ट्र (सोलापुर-नासिक), गुजरात, राजस्थान और कर्नाटक प्रमुख उत्पादक हैं।"}},"soil":{"suitableTypes":["Red Soil","Medium Black","Sandy Loam","Laterite Soil"],"suitableTypesLabel":{"en":"Well-drained Medium Loamy to Gravelly Soils (avoids heavy waterlogged black clay)","mr":"निचऱ्याची मध्यम, मुरमाड व पोयट्याची जमीन (पाणी साचणारी भारी काळी जमीन टाळा)","hi":"अच्छी जल निकास वाली मध्यम, कंकरीली दोमट मिट्टी"},"phMin":6,"phMax":7.8,"soilPreparation":{"en":"Dig 60 × 60 × 60 cm pits at 4.5 × 3 m (or 4 × 3 m), fill with topsoil + FYM + Neem cake + Trichoderma.","mr":"४.५ × ३ मीटर अंतरावर ६०×६०×६० सें.मी. खड्डे खोदून माती + शेणखत + निंबोळी पेंड + ट्रायकोडर्मा भरा.","hi":"4.5 × 3 मीटर पर 60×60×60 सेमी गड्ढे खोदकर मिट्टी + गोबर खाद + नीम खली + ट्राइकोडर्मा भरें।"},"drainage":{"en":"Strict drainage needed; waterlogging causes Wilt.","mr":"पाणी साचल्यास मर रोग लागतो; उत्तम निचरा आवश्यक.","hi":"जलभराव से उकठा रोग होता है; उचित जल निकास जरूरी।"}},"seedInfo":{"quantityPerAcre":{"en":"300–330 certified air-layered/tissue-culture saplings/acre (at 4.5 × 3 m)","mr":"३००–३३० निरोगी गुटी कलम किंवा टिश्यू कल्चर रोपे/एकर (४.५ × ३ मी.)","hi":"300–330 स्वस्थ पौधे/एकड़ (4.5 × 3 मीटर दूरी)"},"treatment":{"en":"Procure ONLY nematode-free and bacterial-blight-free certified saplings from NRCP/SAU-approved nurseries.","mr":"फक्त NRCP/कृषी विद्यापीठ प्रमाणित रोगमुक्त व सूत्रकृमीमुक्त रोपवाटिकेतूनच रोपे घ्या.","hi":"केवल NRCP/कृषि विश्वविद्यालय प्रमाणित रोग व निमेटोड-मुक्त नर्सरी से ही पौधे लें।"},"spacing":{"en":"4.5 × 3 m (15 × 10 ft) or 4 × 3 m","mr":"४.५ × ३ मी. (१५ × १० फूट)","hi":"4.5 × 3 मीटर (15 × 10 फीट)"},"depth":{"en":"Root ball flush with ground level","mr":"रोपाचा गोळा जमिनीच्या पातळीवर","hi":"जड़ बॉल भूमि स्तर पर"},"germinationDays":{"min":15,"max":30,"label":"Orchard planting: first commercial harvest at 18–24 months"},"seedCostEstimate":{"available":true,"minInrPerAcre":12000,"maxInrPerAcre":22000,"packNote":{"en":"Indicative certified Bhagwa air-layered/tissue culture sapling ~₹40–65/plant (~300–330 plants/acre)","mr":"अंदाजे प्रमाणित भगवा रोप ~₹४०–६५/रोप (~३००–३३० रोपे/एकर)","hi":"अनुमानित प्रमाणित भगवा पौधा ~₹40–65/पौधा (~300–330 पौधे/एकड़)"},"retailPrices":[{"variety":"Bhagwa / Super Bhagwa Sapling","packSize":"Per certified sapling","approxPriceInr":50,"unit":"₹/sapling","note":"Indicative nursery rate"}]}},"waterAndFertilizer":{"waterLevel":"moderate","waterRequirementMm":"500–700 mm","waterLabel":{"en":"Moderate (500–700 mm; controlled drip moisture prevents fruit cracking)","mr":"मध्यम (५००–७०० मि.मी.; ठिबकद्वारे नियमित पाणी दिल्यास फळे तडकणे टळते)","hi":"मध्यम (500–700 मिमी; नियमित ड्रिप से फल फटना रुकता है)"},"irrigationMethods":{"en":"Drip irrigation (double lateral)","mr":"दुहेरी ठिबक सिंचन","hi":"डबल लेटरल ड्रिप सिंचाई"},"fertilizerRecommendation":{"en":"ICAR-NRCP bearing tree guideline (4+ yr): ~625 g N, 250 g P2O5, 500 g K2O per tree per bahar in splits + Boron/Calcium/Mg. Adjust per Soil Health Card.","mr":"ICAR-NRCP (४+ वर्ष झाडासाठी): प्रति झाड प्रति बहार ~६२५ ग्रॅम नत्र, २५० ग्रॅम स्फुरद, ५०० ग्रॅम पालाश + बोरॉन व कॅल्शियम.","hi":"ICAR-NRCP (4+ वर्ष वृक्ष): ~625 ग्राम N, 250 ग्राम P2O5, 500 ग्राम K2O प्रति वृक्ष/बहार।"},"organicOptions":{"en":"15–20 kg FYM + 1–2 kg Neem cake per tree + Trichoderma + VAM","mr":"प्रति झाड १५–२० किलो शेणखत + १–२ किलो निंबोळी पेंड + ट्रायकोडर्मा","hi":"15–20 किग्रा गोबर खाद + 1–2 किग्रा नीम खली प्रति वृक्ष"},"importantNutrients":{"en":"Potassium, Calcium, Boron (prevents fruit cracking), Nitrogen, Zinc","mr":"पालाश, कॅल्शियम, बोरॉन (फळ तडकणे टाळण्यासाठी), नत्र","hi":"पोटाश, कैल्शियम, बोरॉन (फल फटना रोकता है), नाइट्रोजन"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Bacterial Blight (Telya)","mr":"तेल्या रोग (जिवाणूजन्य करपा)","hi":"जीवाणु झुलसा (तेल्या)"},"symptoms":{"en":"Oily water-soaked black spots on leaves, twigs, and fruits leading to fruit cracking.","mr":"पाने, फांद्या व फळांवर तेलकट काळे डाग पडून फळे तडकतात.","hi":"पत्तियों व फलों पर तेलिया काले धब्बे और फल फटना।"},"prevention":{"en":"Sanitized pruning tools, strict rest period, Hast/Ambia bahar in blight zones, orchard sanitation.","mr":"छाटणीची साधने निर्जंतुक करा, स्वच्छ बाग व तेल्याग्रस्त भागात हस्त बहार धरा.","hi":"छंटाई के औजार कीटाणुरहित करें, साफ बगीचा व हस्त बहार चुनें।"},"management":{"en":"Follow ICAR-NRCP Solapur bactericide + copper schedule; collect & burn fallen leaves/fruits.","mr":"पडलेली पाने व फळे जाळून नष्ट करा; NRCP/केव्हीके वेळापत्रक पाळा.","hi":"गिरी पत्तियां व फल नष्ट करें; NRCP/KVK समय-सारणी अपनाएं।"}},{"name":{"en":"Pomegranate Wilt (Ceratocystis)","mr":"डाळिंब मर रोग","hi":"अनार उकठा रोग"},"symptoms":{"en":"Sudden yellowing and wilting of one branch or entire tree; pinhole borer holes at collar.","mr":"झाडाची एक फांदी किंवा संपूर्ण झाड पिवळे पडून वाळते.","hi":"एक शाखा या पूरा पेड़ अचानक पीला पड़कर सूख जाता है।"},"prevention":{"en":"Avoid waterlogging, manage shot-hole borer & root-knot nematodes.","mr":"निचरा ठेवा, शॉट-होल बोरर व सूत्रकृमी नियंत्रण करा.","hi":"जलभराव रोकें व निमेटोड प्रबंधन करें।"},"management":{"en":"Drench root zone per NRCP protocol immediately on early branch yellowing.","mr":"पहिल्या फांदीवर लक्षणे दिसताच NRCP/केव्हीके सल्ल्याने मुळाशी आळवणी करा.","hi":"शुरुआती लक्षण पर तुरंत NRCP/KVK सलाह से ड्रेंचिंग करें।"}}],"pests":[{"name":{"en":"Fruit Borer (Anar Butterfly) & Thrips","mr":"फळ पोखरणारी अळी व फुलकिडे","hi":"अनार तितली (फल छेदक) व थ्रिप्स"},"symptoms":{"en":"Bored holes in fruits with foul oozing; silvery/russet scars on rind from thrips.","mr":"फळाला छिद्र पडून सडते; फुलकिड्यांमुळे सालीवर खरबरीत डाग पडतात.","hi":"फल में छेद व सड़न; थ्रिप्स से छिलके पर खुरदरे धब्बे।"},"prevention":{"en":"Paper/butter-paper fruit bagging, blue sticky traps.","mr":"फळांवर बटर पेपर बॅगिंग व निळे चिकट सापळे.","hi":"फलों पर बटर पेपर बैगिंग व नीले ट्रैप।"},"management":{"en":"Remove bored fruits and follow KVK IPM.","mr":"किडलेली फळे नष्ट करा व केव्हीके सल्ला घ्या.","hi":"क्षतिग्रस्त फल हटाएं व KVK IPM अपनाएं।"}}]},"harvest":{"durationDays":{"min":155,"max":185,"label":"155–185 days from flowering (each bahar)"},"indicators":{"en":"Deep red rind color, metallic ringing sound when tapped, flattened calyx crown.","mr":"गडद भगवा रंग, वाजवल्यास धातूसारखा आवाज व फळाची बाजू चपटी होते.","hi":"गहरा भगवा रंग, ठोकने पर धातु जैसी आवाज और सिरा चपटा होना।"},"expectedYieldPerAcre":{"en":"40–65 quintals/acre (4–6.5 tonnes/acre in bearing orchard)","mr":"४०–६५ क्विंटल/एकर (४–६.५ टन/एकर पूर्ण वाढलेल्या बागेत)","hi":"40–65 क्विंटल/एकड़ (4–6.5 टन/एकड़ पूर्ण बाग में)","minQuintal":40,"maxQuintal":65},"storageInstructions":{"en":"Clip fruits with secateurs (never twist), shade-grade, and pack in corrugated boxes with liners.","mr":"कात्रीने देठ कापून सावलीत प्रतवारी करा व कोरुगेटेड बॉक्समध्ये पॅक करा.","hi":"कैंची से डंठल काटकर छाया में ग्रेडिंग कर कार्टन में पैक करें।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Gujarat","Karnataka","Rajasthan","Andhra Pradesh","Madhya Pradesh"],"preferredIrrigation":["drip"],"minFarmSizeRecommendedAcres":0.5}}'::jsonb, 'ICAR-NRC on Pomegranate Solapur / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Bhagwa (Shendri)', 'Clonal Air-layered / Tissue Culture', '160–180 (bahar)',
  'Maharashtra, Gujarat, Karnataka, Rajasthan',
  '300–330 certified air-layered/tissue-culture saplings/acre (at 4.5 × 3 m)',
  50, 'Per certified sapling',
  '₹/sapling', 'Indicative nursery rate',
  '{"traits":"Glossy saffron-red bold arils, benchmark export quality"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'pomegranate'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Super Bhagwa / Solapur Lal', 'Improved NRCP Clonal', '160–175',
  'Maharashtra, Gujarat, Karnataka, Rajasthan',
  '300–330 certified air-layered/tissue-culture saplings/acre (at 4.5 × 3 m)',
  50, 'Per certified sapling',
  '₹/sapling', 'Indicative nursery rate',
  '{"traits":"Biofortified high Fe/Zn/Vitamin C (Solapur Lal)"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'pomegranate'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Mridula / Ganesh', 'Soft-seeded', '150–165',
  'Maharashtra, Gujarat, Karnataka, Rajasthan',
  '300–330 certified air-layered/tissue-culture saplings/acre (at 4.5 × 3 m)',
  50, 'Per certified sapling',
  '₹/sapling', 'Indicative nursery rate',
  '{"traits":"Early maturing soft-seeded"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'pomegranate'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Strict drainage needed; waterlogging causes Wilt.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. पाणी साचल्यास मर रोग लागतो; उत्तम निचरा आवश्यक.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जलभराव से उकठा रोग होता है; उचित जल निकास जरूरी।'
FROM public.crop_knowledge WHERE slug = 'pomegranate'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Dig 60 × 60 × 60 cm pits at 4.5 × 3 m (or 4 × 3 m), fill with topsoil + FYM + Neem cake + Trichoderma. Incorporate well-decomposed farmyard manure or compost (15–20 kg FYM + 1–2 kg Neem cake per tree + Trichoderma + VAM). Ideal soil pH: 6–7.8.', '४.५ × ३ मीटर अंतरावर ६०×६०×६० सें.मी. खड्डे खोदून माती + शेणखत + निंबोळी पेंड + ट्रायकोडर्मा भरा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (प्रति झाड १५–२० किलो शेणखत + १–२ किलो निंबोळी पेंड + ट्रायकोडर्मा). आदर्श मातीचा सामू (pH): 6–7.8.', '4.5 × 3 मीटर पर 60×60×60 सेमी गड्ढे खोदकर मिट्टी + गोबर खाद + नीम खली + ट्राइकोडर्मा भरें। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (15–20 किग्रा गोबर खाद + 1–2 किग्रा नीम खली प्रति वृक्ष)। उपयुक्त मिट्टी का pH: 6–7.8।'
FROM public.crop_knowledge WHERE slug = 'pomegranate'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (300–330 certified air-layered/tissue-culture saplings/acre (at 4.5 × 3 m)). Recommended varieties: Bhagwa (Shendri), Super Bhagwa / Solapur Lal, Mridula / Ganesh. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (३००–३३० निरोगी गुटी कलम किंवा टिश्यू कल्चर रोपे/एकर (४.५ × ३ मी.)). शिफारस केलेले वाण: Bhagwa (Shendri), Super Bhagwa / Solapur Lal, Mridula / Ganesh. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (300–330 स्वस्थ पौधे/एकड़ (4.5 × 3 मीटर दूरी))। अनुशंसित किस्में: Bhagwa (Shendri), Super Bhagwa / Solapur Lal, Mridula / Ganesh। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'pomegranate'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Procure ONLY nematode-free and bacterial-blight-free certified saplings from NRCP/SAU-approved nurseries.', 'फक्त NRCP/कृषी विद्यापीठ प्रमाणित रोगमुक्त व सूत्रकृमीमुक्त रोपवाटिकेतूनच रोपे घ्या.', 'केवल NRCP/कृषि विश्वविद्यालय प्रमाणित रोग व निमेटोड-मुक्त नर्सरी से ही पौधे लें।'
FROM public.crop_knowledge WHERE slug = 'pomegranate'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (June–Aug or Dec–Jan planting; Bahar regulation: Mrig (June), Hast (Sept), Ambia (Jan))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during June–Aug or Dec–Jan planting; Bahar regulation: Mrig (June), Hast (Sept), Ambia (Jan) at spacing 4.5 × 3 m (15 × 10 ft) or 4 × 3 m and depth Root ball flush with ground level. Expected emergence in Orchard planting: first commercial harvest at 18–24 months.', 'जून–ऑगस्ट किंवा डिसें–जाने लागवड; बहार नियोजन: मृग, हस्त किंवा आंबिया बहार मध्ये ४.५ × ३ मी. (१५ × १० फूट) अंतरावर आणि रोपाचा गोळा जमिनीच्या पातळीवर खोलीवर लागवड/पेरणी करा. उगवण कालावधी: Orchard planting: first commercial harvest at 18–24 months.', 'जून–अगस्त या दिसंबर–जनवरी रोपाई; मृग/हस्त/अंबिया बहार में 4.5 × 3 मीटर (15 × 10 फीट) की दूरी और जड़ बॉल भूमि स्तर पर गहराई पर बुवाई/रोपाई करें। अंकुरण समय: Orchard planting: first commercial harvest at 18–24 months।'
FROM public.crop_knowledge WHERE slug = 'pomegranate'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Moderate (500–700 mm; controlled drip moisture prevents fruit cracking). Preferred methods: Drip irrigation (double lateral). Avoid both moisture stress during flowering and prolonged waterlogging.', 'मध्यम (५००–७०० मि.मी.; ठिबकद्वारे नियमित पाणी दिल्यास फळे तडकणे टळते). योग्य पद्धती: दुहेरी ठिबक सिंचन. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'मध्यम (500–700 मिमी; नियमित ड्रिप से फल फटना रुकता है)। उपयुक्त विधियां: डबल लेटरल ड्रिप सिंचाई। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'pomegranate'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–85)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR-NRCP bearing tree guideline (4+ yr): ~625 g N, 250 g P2O5, 500 g K2O per tree per bahar in splits + Boron/Calcium/Mg. Adjust per Soil Health Card. Key nutrients: Potassium, Calcium, Boron (prevents fruit cracking), Nitrogen, Zinc.', 'ICAR-NRCP (४+ वर्ष झाडासाठी): प्रति झाड प्रति बहार ~६२५ ग्रॅम नत्र, २५० ग्रॅम स्फुरद, ५०० ग्रॅम पालाश + बोरॉन व कॅल्शियम. महत्त्वाची पोषकद्रव्ये: पालाश, कॅल्शियम, बोरॉन (फळ तडकणे टाळण्यासाठी), नत्र.', 'ICAR-NRCP (4+ वर्ष वृक्ष): ~625 ग्राम N, 250 ग्राम P2O5, 500 ग्राम K2O प्रति वृक्ष/बहार। प्रमुख पोषक तत्व: पोटाश, कैल्शियम, बोरॉन (फल फटना रोकता है), नाइट्रोजन।'
FROM public.crop_knowledge WHERE slug = 'pomegranate'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'pomegranate'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–148 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Bacterial Blight (Telya), Pomegranate Wilt (Ceratocystis) and Fruit Borer (Anar Butterfly) & Thrips. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. तेल्या रोग (जिवाणूजन्य करपा), डाळिंब मर रोग आणि फळ पोखरणारी अळी व फुलकिडे साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। जीवाणु झुलसा (तेल्या), अनार उकठा रोग तथा अनार तितली (फल छेदक) व थ्रिप्स की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'pomegranate'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 65–130',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'pomegranate'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 155–185',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Deep red rind color, metallic ringing sound when tapped, flattened calyx crown. Expected yield estimate: 40–65 quintals/acre (4–6.5 tonnes/acre in bearing orchard).', 'गडद भगवा रंग, वाजवल्यास धातूसारखा आवाज व फळाची बाजू चपटी होते. अपेक्षित उत्पादन अंदाज: ४०–६५ क्विंटल/एकर (४–६.५ टन/एकर पूर्ण वाढलेल्या बागेत).', 'गहरा भगवा रंग, ठोकने पर धातु जैसी आवाज और सिरा चपटा होना। अनुमानित उपज: 40–65 क्विंटल/एकड़ (4–6.5 टन/एकड़ पूर्ण बाग में)।'
FROM public.crop_knowledge WHERE slug = 'pomegranate'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Clip fruits with secateurs (never twist), shade-grade, and pack in corrugated boxes with liners.', 'कात्रीने देठ कापून सावलीत प्रतवारी करा व कोरुगेटेड बॉक्समध्ये पॅक करा.', 'कैंची से डंठल काटकर छाया में ग्रेडिंग कर कार्टन में पैक करें।'
FROM public.crop_knowledge WHERE slug = 'pomegranate'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

INSERT INTO public.crop_knowledge (
  slug, name_en, name_mr, name_hi, scientific_name, category, botanical_family,
  image_url, seasons, suitable_soil_types, ph_min, ph_max, water_level,
  duration_days_min, duration_days_max, aliases, details, source_reference
) VALUES (
  'mango', 'Mango', 'आंबा', 'आम',
  'Mangifera indica', 'fruits', 'Anacardiaceae',
  '/assets/crops/mango.svg', ARRAY['Year-round']::TEXT[], ARRAY['Laterite Soil', 'Red Soil', 'Alluvial Soil', 'Medium Black']::TEXT[],
  5.5, 7.5, 'low',
  110, 130,
  ARRAY['amba', 'aam', 'alphonso', 'hapus', 'kesar', 'dasheri', 'mangifera']::TEXT[], '{"shortDescription":{"en":"King of Indian fruits — long-term orchard tree grafted onto vigorous rootstocks (Alphonso, Kesar, Dasheri).","mr":"दीर्घकालीन फळबाग पीक; हापूस, केशर, दशहरी यांसारख्या कलमी वाणांची लागवड.","hi":"भारत का प्रमुख दीर्घकालीन फल वृक्ष; अल्फांसो, केसर, दशहरी आदि कलमी किस्में प्रसिद्ध।"},"season":{"seasons":["Year-round"],"bestSowingMonths":{"en":"June–August (monsoon planting of grafted saplings)","mr":"जून–ऑगस्ट (पावसाळ्यात कलमांची लागवड)","hi":"जून–अगस्त (मानसून में कलमी पौधों की रोपाई)"},"temperatureC":{"min":20,"max":38,"label":"22–35°C (cool dry Dec–Jan induces flowering)"},"climate":{"en":"Tropical/subtropical climate with distinct dry cool winter before flowering and dry weather at fruit maturity.","mr":"फुलोऱ्यापूर्वी थंड-कोरडा हिवाळा व फळ पक्वतेत कोरडे हवामान उत्तम.","hi":"फूल आने से पहले ठंडा-शुष्क मौसम और पकते समय सूखी गर्मी उपयुक्त।"},"regionalVariations":{"en":"Konkan (Alphonso/Ratnagiri/Devgad), Marathwada/Gujarat (Kesar), UP (Dasheri/Langra), AP (Banganapalli).","mr":"कोकणात हापूस तर मराठवाडा व पश्चिम महाराष्ट्रात केशर आंबा प्रमुख.","hi":"कोंकण में हापुस, गुजरात/मराठवाड़ा में केसर, यूपी में दशहरी व आंध्र में बैंगनपल्ली।"}},"soil":{"suitableTypes":["Laterite Soil","Red Soil","Alluvial Soil","Medium Black"],"suitableTypesLabel":{"en":"Deep (>1.5 m), well-drained Laterite, Red & Alluvial Soils (avoid deep calcareous/waterlogged black clay)","mr":"खोल (>१.५ मी.), निचऱ्याची जांभी, तांबडी व गाळाची जमीन (चुनखडी व पाणी साचणारी भारी काळी टाळा)","hi":"गहरी (>1.5 मीटर), अच्छी जल निकास वाली लैटेराइट, लाल व जलोढ़ मिट्टी"},"phMin":5.5,"phMax":7.5,"soilPreparation":{"en":"Dig 1 × 1 × 1 m pits in April–May, solarize 15–20 days, refill with topsoil + 25–30 kg FYM + Neem cake.","mr":"एप्रिल–मे मध्ये १×१×१ मीटर खड्डे खोदून उन्हात तापू द्या व माती + २५–३० किलो शेणखत + निंबोळी पेंडीने भरा.","hi":"अप्रैल–मई में 1×1×1 मीटर गड्ढे खोदकर धूप दिखाएं व मिट्टी + गोबर खाद + नीम खली से भरें।"},"drainage":{"en":"Deep water table (>2 m) and good drainage essential for orchard longevity.","mr":"भूजल पातळी २ मीटरपेक्षा खाली व उत्तम निचरा हवा.","hi":"जल स्तर 2 मीटर से नीचे और अच्छा जल निकास आवश्यक।"}},"seedInfo":{"quantityPerAcre":{"en":"40 saplings/acre (10 × 10 m traditional) or 160 saplings/acre (5 × 5 m Kesar/HDP)","mr":"४० कलमे/एकर (१०×१० मी.) किंवा १६० कलमे/एकर (५×५ मी. केशर सघन लागवड)","hi":"40 कलमी पौधे/एकड़ (10×10 मी.) या 160 पौधे/एकड़ (5×5 मी. सघन)"},"treatment":{"en":"Use certified stone-grafted or veneer-grafted saplings; ensure graft union stays 15–20 cm above ground level.","mr":"प्रमाणित कोय/भेट कलम वापरा; कलमाचा जोड जमिनीपासून १५–२० सें.मी. वर ठेवा.","hi":"प्रमाणित कलमी पौधे चुनें; कलम जोड़ जमीन से 15–20 सेमी ऊपर रखें।"},"spacing":{"en":"10 × 10 m (conventional) or 5 × 5 m (Kesar medium-density)","mr":"१० × १० मी. किंवा ५ × ५ मी. (केशर सघन)","hi":"10 × 10 मीटर या 5 × 5 मीटर (सघन)"},"depth":{"en":"Pit collar level (keep graft union above soil)","mr":"खड्ड्यात कलमाचा जोड वर राहील असा लावा","hi":"कलम जोड़ मिट्टी से ऊपर रखें"},"germinationDays":{"min":20,"max":40,"label":"Orchard crop: commercial bearing from Year 4–5"},"seedCostEstimate":{"available":true,"minInrPerAcre":6000,"maxInrPerAcre":24000,"packNote":{"en":"Indicative certified grafted sapling ~₹120–180/graft (depends on spacing 40 vs 160 plants/acre)","mr":"अंदाजे प्रमाणित कलम ~₹१२०–१८०/कलम (४० ते १६० कलमे/एकर)","hi":"अनुमानित प्रमाणित कलमी पौधा ~₹120–180/पौधा (40–160 पौधे/एकड़)"},"retailPrices":[{"variety":"Kesar / Alphonso Certified Graft","packSize":"Per grafted sapling","approxPriceInr":150,"unit":"₹/sapling","note":"Indicative SAU/government nursery rate"}]}},"waterAndFertilizer":{"waterLevel":"low","waterRequirementMm":"600–900 mm","waterLabel":{"en":"Low-Moderate once established (young plants need irrigation 1–3 yrs; stop water Oct–Nov to induce flowering)","mr":"वाढलेल्या झाडांस कमी (फुलोऱ्यापूर्वी ऑक्टो–नोव्हेंमध्ये पाणी बंद ठेवतात; फळ सेट झाल्यावर वाटाणा ते अंडे आकारात सिंचन फायदेशीर)","hi":"स्थापित वृक्षों में कम (फूल से पहले अक्तूबर–नवंबर सिंचाई बंद; फल लगने पर हल्की सिंचाई)"},"irrigationMethods":{"en":"Drip (ring basin) / Basin irrigation for young orchards","mr":"ठिबक (रिंग पद्धत) / आळे पद्धत","hi":"ड्रिप (रिंग प्रणाली) / थाला सिंचाई"},"fertilizerRecommendation":{"en":"ICAR-CISH / BSKKV bearing tree (10+ yr): ~1 kg N, 0.5 kg P2O5, 1 kg K2O per tree in June + foliar micronutrients at marble stage. Adjust per Soil Health Card.","mr":"ICAR/BSKKV (१०+ वर्ष झाडासाठी): जूनमध्ये प्रति झाड ~१ किलो नत्र, ०.५ किलो स्फुरद, १ किलो पालाश.","hi":"ICAR-CISH (10+ वर्ष वृक्ष): जून में ~1 किग्रा N, 0.5 किग्रा P2O5, 1 किग्रा K2O प्रति वृक्ष।"},"organicOptions":{"en":"50 kg FYM/compost per bearing tree + Green manuring in monsoon inter-rows","mr":"पूर्ण वाढलेल्या झाडास ५० किलो शेणखत + पावसाळ्यात हिरवळीचे खत","hi":"प्रति वयस्क वृक्ष 50 किग्रा गोबर खाद + मानसून में हरी खाद"},"importantNutrients":{"en":"Nitrogen, Phosphorus, Potassium, Boron, Zinc, Calcium","mr":"नत्र, स्फुरद, पालाश, बोरॉन, झिंक, कॅल्शियम","hi":"नाइट्रोजन, फास्फोरस, पोटाश, बोरॉन, जिंक, कैल्शियम"}},"pestsAndDiseases":{"diseases":[{"name":{"en":"Powdery Mildew & Anthracnose","mr":"भुरी रोग व करपा (अँथ्रॅकनोज)","hi":"चूर्णिल आसिता व एंथ्रेक्नोज"},"symptoms":{"en":"White powdery coating on panicles causing flower drop; black spots on fruits during storage.","mr":"मोहोरावर पांढरी भुकटी पडून मोहोर गळतो; फळांवर काळे डाग.","hi":"बौर पर सफेद पाउडर से फूल झड़ना व फलों पर काले धब्बे।"},"prevention":{"en":"Canopy pruning for sunlight & airflow after harvest.","mr":"काढणीनंतर झाडाची हलकी छाटणी करून हवा खेळती ठेवा.","hi":"कटाई के बाद छंटाई कर हवा व धूप प्रवेश सुनिश्चित करें।"},"management":{"en":"Follow university/KVK panicle-emergence protection schedule (wettable sulphur etc.) while protecting pollinators.","mr":"विद्यापीठ/केव्हीके वेळापत्रकानुसार मोहोर संरक्षण फवारणी करा.","hi":"KVK समय-सारणी अनुसार बौर सुरक्षा प्रबंधन करें।"}}],"pests":[{"name":{"en":"Mango Hopper (Tudtude) & Fruit Fly","mr":"तुडतुडे व फळमाशी","hi":"आम का फुदका व फल मक्खी"},"symptoms":{"en":"Honeydew and sooty mold on panicles/leaves; maggots inside ripe fruit.","mr":"मोहोरावर चिकटा व काळी बुरशी (तुडतुडे); फळात अळी (फळमाशी).","hi":"बौर पर चिपचिपा पदार्थ व काली फफूंद; फल में कीड़ा।"},"prevention":{"en":"Methyl eugenol fruit fly traps (4–6/acre) 6 weeks before harvest!","mr":"काढणीपूर्वी ६ आठवडे आधी एकरी ४–६ मिथाईल युजेनॉल फळमाशी सापळे लावा!","hi":"कटाई से 6 सप्ताह पहले 4–6 मिथाइल यूजिनॉल फल मक्खी ट्रैप लगाएं!"},"management":{"en":"Orchard floor ploughing & KVK hopper schedule before full bloom.","mr":"पूर्ण फुलोऱ्यापूर्वी केव्हीके सल्ल्याने तुडतुडे नियंत्रण करा.","hi":"पूर्ण फूल से पहले KVK सलाह अनुसार फुदका नियंत्रण करें।"}}]},"harvest":{"durationDays":{"min":110,"max":130,"label":"110–130 days after fruit set (perennial tree)"},"indicators":{"en":"Shoulders outgrow stem base (\"tapka\" / 14–16% TSS / specific gravity >1.01 in water).","mr":"फळांचे खांदे देठापेक्षा वर येतात व पाण्यात टाकल्यास फळ बुडते (८५% पक्वता).","hi":"फल के कंधे डंठल से ऊपर उठते हैं और पानी में डालने पर फल डूब जाता है।"},"expectedYieldPerAcre":{"en":"30–60 quintals/acre (3–6 tonnes/acre in mature bearing orchard)","mr":"३०–६० क्विंटल/एकर (पूर्ण वाढलेल्या बागेत ३–६ टन/एकर)","hi":"30–60 क्विंटल/एकड़ (वयस्क बाग में 3–6 टन/एकड़)","minQuintal":30,"maxQuintal":60},"storageInstructions":{"en":"Harvest with 2 cm stalk (avoid sap burn), de-sap inverted, wash/hot-water dip if exporting, ripen in paddy-straw/crates.","mr":"देठाचा चिक फळावर पडू देऊ नका; बास्केटमध्ये गवतावर पक्व करा.","hi":"डंठल के रस (सैप) से फल को बचाएं; हवादार क्रेट या पुआल में पकाएं।"}},"suitabilityProfile":{"suitableStates":["Maharashtra","Uttar Pradesh","Andhra Pradesh","Telangana","Karnataka","Gujarat","Bihar","West Bengal","Tamil Nadu"],"preferredIrrigation":["drip","rainfed","borewell"],"minFarmSizeRecommendedAcres":1}}'::jsonb, 'ICAR-CISH Lucknow / Dr. BSKKV Dapoli / MPKV Rahuri'
)
ON CONFLICT (slug) DO UPDATE SET
  name_en = EXCLUDED.name_en,
  name_mr = EXCLUDED.name_mr,
  name_hi = EXCLUDED.name_hi,
  scientific_name = EXCLUDED.scientific_name,
  category = EXCLUDED.category,
  botanical_family = EXCLUDED.botanical_family,
  image_url = EXCLUDED.image_url,
  seasons = EXCLUDED.seasons,
  suitable_soil_types = EXCLUDED.suitable_soil_types,
  ph_min = EXCLUDED.ph_min,
  ph_max = EXCLUDED.ph_max,
  water_level = EXCLUDED.water_level,
  duration_days_min = EXCLUDED.duration_days_min,
  duration_days_max = EXCLUDED.duration_days_max,
  aliases = EXCLUDED.aliases,
  details = EXCLUDED.details,
  source_reference = EXCLUDED.source_reference;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Alphonso (Hapus)', 'Stone-Grafted (Konkan)', 'Bearing year 4+',
  'Maharashtra, Uttar Pradesh, Andhra Pradesh, Telangana',
  '40 saplings/acre (10 × 10 m traditional) or 160 saplings/acre (5 × 5 m Kesar/HDP)',
  150, 'Per grafted sapling',
  '₹/sapling', 'Indicative SAU/government nursery rate',
  '{"traits":"GI-tagged Konkan export king"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'mango'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Kesar', 'Grafted (Marathwada/Gujarat)', 'Bearing year 3–4+',
  'Maharashtra, Uttar Pradesh, Andhra Pradesh, Telangana',
  '40 saplings/acre (10 × 10 m traditional) or 160 saplings/acre (5 × 5 m Kesar/HDP)',
  150, 'Per grafted sapling',
  '₹/sapling', 'Indicative SAU/government nursery rate',
  '{"traits":"Regular bearer, aromatic saffron pulp"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'mango'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_varieties (
  crop_id, variety_name, variety_type, duration_days, recommended_regions,
  seed_rate_note, indicative_seed_price_inr, pack_size, price_unit, price_source, traits
)
SELECT id, 'Dasheri / Amrapali / Mallika', 'High-Density / North-South', 'Bearing year 3+',
  'Maharashtra, Uttar Pradesh, Andhra Pradesh, Telangana',
  '40 saplings/acre (10 × 10 m traditional) or 160 saplings/acre (5 × 5 m Kesar/HDP)',
  150, 'Per grafted sapling',
  '₹/sapling', 'Indicative SAU/government nursery rate',
  '{"traits":"Amrapali suited to 2.5 × 2.5 m HDP"}'::jsonb
FROM public.crop_knowledge WHERE slug = 'mango'
ON CONFLICT (crop_id, variety_name) DO UPDATE SET
  variety_type = EXCLUDED.variety_type,
  duration_days = EXCLUDED.duration_days,
  traits = EXCLUDED.traits;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 1, 'land_preparation', '15–20 days before sowing',
  'Land Preparation', 'जमीन मशागत (पूर्वमशागत)', 'भूमि की तैयारी',
  'Deep summer ploughing followed by 2–3 cross-harrowings to pulverize clods, expose soil-borne pupae/pathogens to sunlight, and remove previous crop stubbles. Deep water table (>2 m) and good drainage essential for orchard longevity.', 'खोल नांगरट करून २-३ वेळा वखरणी/कुळवणी करा, जेणेकरून माती भुसभुशीत होईल व मागील पिकांचे अवशेष व किडींच्या अवस्था नष्ट होतील. भूजल पातळी २ मीटरपेक्षा खाली व उत्तम निचरा हवा.', 'गहरी जुताई के बाद 2–3 बार हैरो चलाकर मिट्टी को भुरभुरा बनाएं तथा पिछली फसल के अवशेष और मिट्टी जनित कीटों को नष्ट करें। जल स्तर 2 मीटर से नीचे और अच्छा जल निकास आवश्यक।'
FROM public.crop_knowledge WHERE slug = 'mango'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 2, 'soil_preparation', '7–10 days before sowing',
  'Soil Preparation', 'माती व बेड/सरी तयारी', 'मिट्टी की तैयारी',
  'Dig 1 × 1 × 1 m pits in April–May, solarize 15–20 days, refill with topsoil + 25–30 kg FYM + Neem cake. Incorporate well-decomposed farmyard manure or compost (50 kg FYM/compost per bearing tree + Green manuring in monsoon inter-rows). Ideal soil pH: 5.5–7.5.', 'एप्रिल–मे मध्ये १×१×१ मीटर खड्डे खोदून उन्हात तापू द्या व माती + २५–३० किलो शेणखत + निंबोळी पेंडीने भरा. जमिनीत चांगले कुजलेले शेणखत किंवा कंपोस्ट मिसळा (पूर्ण वाढलेल्या झाडास ५० किलो शेणखत + पावसाळ्यात हिरवळीचे खत). आदर्श मातीचा सामू (pH): 5.5–7.5.', 'अप्रैल–मई में 1×1×1 मीटर गड्ढे खोदकर धूप दिखाएं व मिट्टी + गोबर खाद + नीम खली से भरें। खेत में अच्छी तरह सड़ी गोबर की खाद या कम्पोस्ट मिलाएं (प्रति वयस्क वृक्ष 50 किग्रा गोबर खाद + मानसून में हरी खाद)। उपयुक्त मिट्टी का pH: 5.5–7.5।'
FROM public.crop_knowledge WHERE slug = 'mango'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 3, 'seed_selection', '5–7 days before sowing',
  'Seed Selection', 'बियाणे निवड', 'बीज चयन',
  'Procure certified, true-to-label seed/planting material (40 saplings/acre (10 × 10 m traditional) or 160 saplings/acre (5 × 5 m Kesar/HDP)). Recommended varieties: Alphonso (Hapus), Kesar, Dasheri / Amrapali / Mallika. Check germination % and expiry on packet.', 'प्रमाणित व रोगमुक्त बियाणे/रोपे वापरा (४० कलमे/एकर (१०×१० मी.) किंवा १६० कलमे/एकर (५×५ मी. केशर सघन लागवड)). शिफारस केलेले वाण: Alphonso (Hapus), Kesar, Dasheri / Amrapali / Mallika. पॅकेटवरील उगवण क्षमता व तारीख तपासा.', 'प्रमाणित और रोग-मुक्त बीज/रोप चुनें (40 कलमी पौधे/एकड़ (10×10 मी.) या 160 पौधे/एकड़ (5×5 मी. सघन))। अनुशंसित किस्में: Alphonso (Hapus), Kesar, Dasheri / Amrapali / Mallika। पैकेट पर अंकुरण प्रतिशत व तिथि जांचें।'
FROM public.crop_knowledge WHERE slug = 'mango'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 4, 'seed_treatment', 'Day 0 (Just before sowing)',
  'Seed Treatment', 'बीजप्रक्रिया', 'बीजोपचार',
  'Use certified stone-grafted or veneer-grafted saplings; ensure graft union stays 15–20 cm above ground level.', 'प्रमाणित कोय/भेट कलम वापरा; कलमाचा जोड जमिनीपासून १५–२० सें.मी. वर ठेवा.', 'प्रमाणित कलमी पौधे चुनें; कलम जोड़ जमीन से 15–20 सेमी ऊपर रखें।'
FROM public.crop_knowledge WHERE slug = 'mango'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 5, 'sowing_planting', 'Day 0 (June–August (monsoon planting of grafted saplings))',
  'Sowing / Planting', 'पेरणी / लागवड', 'बुवाई / रोपाई',
  'Sow/plant during June–August (monsoon planting of grafted saplings) at spacing 10 × 10 m (conventional) or 5 × 5 m (Kesar medium-density) and depth Pit collar level (keep graft union above soil). Expected emergence in Orchard crop: commercial bearing from Year 4–5.', 'जून–ऑगस्ट (पावसाळ्यात कलमांची लागवड) मध्ये १० × १० मी. किंवा ५ × ५ मी. (केशर सघन) अंतरावर आणि खड्ड्यात कलमाचा जोड वर राहील असा लावा खोलीवर लागवड/पेरणी करा. उगवण कालावधी: Orchard crop: commercial bearing from Year 4–5.', 'जून–अगस्त (मानसून में कलमी पौधों की रोपाई) में 10 × 10 मीटर या 5 × 5 मीटर (सघन) की दूरी और कलम जोड़ मिट्टी से ऊपर रखें गहराई पर बुवाई/रोपाई करें। अंकुरण समय: Orchard crop: commercial bearing from Year 4–5।'
FROM public.crop_knowledge WHERE slug = 'mango'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 6, 'irrigation_schedule', 'Every 7–12 days (growth stage based)',
  'Irrigation Schedule', 'सिंचन वेळापत्रक', 'सिंचाई समय-सारणी',
  'Low-Moderate once established (young plants need irrigation 1–3 yrs; stop water Oct–Nov to induce flowering). Preferred methods: Drip (ring basin) / Basin irrigation for young orchards. Avoid both moisture stress during flowering and prolonged waterlogging.', 'वाढलेल्या झाडांस कमी (फुलोऱ्यापूर्वी ऑक्टो–नोव्हेंमध्ये पाणी बंद ठेवतात; फळ सेट झाल्यावर वाटाणा ते अंडे आकारात सिंचन फायदेशीर). योग्य पद्धती: ठिबक (रिंग पद्धत) / आळे पद्धत. फुलोरा अवस्थेत पाण्याचा ताण आणि शेतात पाणी साचणे टाळा.', 'स्थापित वृक्षों में कम (फूल से पहले अक्तूबर–नवंबर सिंचाई बंद; फल लगने पर हल्की सिंचाई)। उपयुक्त विधियां: ड्रिप (रिंग प्रणाली) / थाला सिंचाई। फूल आने के समय नमी की कमी और जलभराव दोनों से बचें।'
FROM public.crop_knowledge WHERE slug = 'mango'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 7, 'fertilizer_application', 'Basal (Day 0) + Top-dressing (Days 25–61)',
  'Fertilizer Application', 'खत व्यवस्थापन', 'उर्वरक प्रबंधन',
  'ICAR-CISH / BSKKV bearing tree (10+ yr): ~1 kg N, 0.5 kg P2O5, 1 kg K2O per tree in June + foliar micronutrients at marble stage. Adjust per Soil Health Card. Key nutrients: Nitrogen, Phosphorus, Potassium, Boron, Zinc, Calcium.', 'ICAR/BSKKV (१०+ वर्ष झाडासाठी): जूनमध्ये प्रति झाड ~१ किलो नत्र, ०.५ किलो स्फुरद, १ किलो पालाश. महत्त्वाची पोषकद्रव्ये: नत्र, स्फुरद, पालाश, बोरॉन, झिंक, कॅल्शियम.', 'ICAR-CISH (10+ वर्ष वृक्ष): जून में ~1 किग्रा N, 0.5 किग्रा P2O5, 1 किग्रा K2O प्रति वृक्ष। प्रमुख पोषक तत्व: नाइट्रोजन, फास्फोरस, पोटाश, बोरॉन, जिंक, कैल्शियम।'
FROM public.crop_knowledge WHERE slug = 'mango'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 8, 'weed_management', 'Days 15–45',
  'Weed Management', 'तण व्यवस्थापन', 'खरपतवार नियंत्रण',
  'Keep the field weed-free during the critical first 30–45 days via 1–2 shallow inter-cultivations / hand weedings or mulching. Timely earthing-up improves root aeration.', 'सुरुवातीचे ३०–४५ दिवस शेत तणमुक्त ठेवण्यासाठी १-२ कोळपणी/खुरपणी किंवा मल्चिंग करा. योग्य वेळी भर लावल्याने मुळांची वाढ चांगली होते.', 'शुरुआती 30–45 दिनों तक खेत को खरपतवार-मुक्त रखने के लिए 1–2 निराई-गुड़ाई या मल्चिंग करें। समय पर मिट्टी चढ़ाने से जड़ों का विकास बेहतर होता है।'
FROM public.crop_knowledge WHERE slug = 'mango'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 9, 'pest_disease_management', 'Days 20–104 (Weekly scouting)',
  'Pest & Disease Management', 'कीड व रोग व्यवस्थापन', 'कीट एवं रोग प्रबंधन',
  'Scout 10–15 plants twice weekly. Watch for Powdery Mildew & Anthracnose and Mango Hopper (Tudtude) & Fruit Fly. Prioritize yellow/blue sticky traps, pheromone traps, neem-based sprays, and consult KVK before chemical use.', 'आठवड्यातून दोनदा पिकाची पाहणी करा. भुरी रोग व करपा (अँथ्रॅकनोज) आणि तुडतुडे व फळमाशी साठी सतर्क राहा. पिवळे/निळे चिकट सापळे, कामगंध सापळे व निंबोळी अर्काचा वापर प्रथम करा आणि केव्हीके सल्ल्याने औषधे वापरा.', 'सप्ताह में दो बार खेत का निरीक्षण करें। चूर्णिल आसिता व एंथ्रेक्नोज तथा आम का फुदका व फल मक्खी की निगरानी रखें। पीले/नीले चिपचिपे ट्रैप, फेरोमोन ट्रैप और नीम आधारित स्प्रे को प्राथमिकता दें, तथा रसायन हेतु KVK से सलाह लें।'
FROM public.crop_knowledge WHERE slug = 'mango'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 10, 'flowering_fruiting', 'Days 46–91',
  'Flowering / Fruiting Stage', 'फुलोरा / फळधारणा अवस्था', 'फूल एवं फल/दाना बनना',
  'Maintain uniform soil moisture and balanced potash/micronutrients during flowering and pod/fruit/grain formation to reduce flower drop and boost filling.', 'फुलोरा व दाणे/फळ भरण्याच्या अवस्थेत जमिनीत समतोल ओलावा आणि पालाश/सूक्ष्म अन्नद्रव्यांचा पुरवठा ठेवा, जेणेकरून फुलगळ टळेल व वजन वाढेल.', 'फूल आने और फल/दाने भरने की अवस्था में समान नमी और पोटाश/सूक्ष्म पोषक तत्व बनाए रखें ताकि फूल झड़ना रुके और उपज बढ़े।'
FROM public.crop_knowledge WHERE slug = 'mango'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 11, 'harvesting', 'Days 110–130',
  'Harvesting', 'कापणी / काढणी', 'कटाई / तुड़ाई',
  'Shoulders outgrow stem base ("tapka" / 14–16% TSS / specific gravity >1.01 in water). Expected yield estimate: 30–60 quintals/acre (3–6 tonnes/acre in mature bearing orchard).', 'फळांचे खांदे देठापेक्षा वर येतात व पाण्यात टाकल्यास फळ बुडते (८५% पक्वता). अपेक्षित उत्पादन अंदाज: ३०–६० क्विंटल/एकर (पूर्ण वाढलेल्या बागेत ३–६ टन/एकर).', 'फल के कंधे डंठल से ऊपर उठते हैं और पानी में डालने पर फल डूब जाता है। अनुमानित उपज: 30–60 क्विंटल/एकड़ (वयस्क बाग में 3–6 टन/एकड़)।'
FROM public.crop_knowledge WHERE slug = 'mango'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;
INSERT INTO public.crop_growing_stages (
  crop_id, stage_number, stage_key, timing_label,
  title_en, title_mr, title_hi, description_en, description_mr, description_hi
)
SELECT id, 12, 'post_harvest_storage', 'Post-harvest (Immediately after harvest)',
  'Post-Harvest Storage', 'काढणीनंतर साठवणूक', 'कटाई के बाद भंडारण',
  'Harvest with 2 cm stalk (avoid sap burn), de-sap inverted, wash/hot-water dip if exporting, ripen in paddy-straw/crates.', 'देठाचा चिक फळावर पडू देऊ नका; बास्केटमध्ये गवतावर पक्व करा.', 'डंठल के रस (सैप) से फल को बचाएं; हवादार क्रेट या पुआल में पकाएं।'
FROM public.crop_knowledge WHERE slug = 'mango'
ON CONFLICT (crop_id, stage_number) DO UPDATE SET
  stage_key = EXCLUDED.stage_key,
  timing_label = EXCLUDED.timing_label,
  title_en = EXCLUDED.title_en,
  title_mr = EXCLUDED.title_mr,
  title_hi = EXCLUDED.title_hi,
  description_en = EXCLUDED.description_en,
  description_mr = EXCLUDED.description_mr,
  description_hi = EXCLUDED.description_hi;

COMMIT;