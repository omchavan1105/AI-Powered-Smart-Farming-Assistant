-- Expand government_schemes metadata safely (additive & idempotent) and seed All-India + Multi-State verified schemes

ALTER TABLE public.government_schemes
  ADD COLUMN IF NOT EXISTS category TEXT DEFAULT 'General Agriculture',
  ADD COLUMN IF NOT EXISTS scheme_level TEXT DEFAULT 'Central',
  ADD COLUMN IF NOT EXISTS ministry TEXT,
  ADD COLUMN IF NOT EXISTS verified_source TEXT DEFAULT 'Official Govt Portal',
  ADD COLUMN IF NOT EXISTS verified_at DATE DEFAULT CURRENT_DATE;

UPDATE public.government_schemes
SET
  category = COALESCE(NULLIF(category, ''), 'Direct Income Support'),
  scheme_level = COALESCE(NULLIF(scheme_level, ''), 'Central'),
  application_link = CASE
    WHEN scheme_name = 'PM-KISAN' THEN 'https://www.myscheme.gov.in/schemes/pm-kisan'
    ELSE application_link
  END
WHERE scheme_name IN ('PM-KISAN', 'Pradhan Mantri Fasal Bima Yojana');

INSERT INTO public.government_schemes (scheme_name, category, scheme_level, ministry, description, eligibility, benefits, application_link, state, verified_source)
SELECT 'Kisan Credit Card (KCC) & Modified Interest Subvention', 'Credit & Loans', 'Central', 'Ministry of Agriculture & Dept. of Financial Services',
  'Provides timely short-term institutional credit for crop cultivation, post-harvest expenses, animal husbandry, and fisheries working capital.',
  'Individual/joint farmers, owner cultivators, tenant farmers, oral lessees, and SHGs across India.',
  'Short-term crop loans up to ₹3 Lakhs at effective 4% annual interest (with 3% prompt repayment incentive).',
  'https://www.myscheme.gov.in/schemes/kcc', 'All India', 'myScheme.gov.in'
WHERE NOT EXISTS (SELECT 1 FROM public.government_schemes WHERE LOWER(scheme_name) LIKE '%kisan credit card%');

INSERT INTO public.government_schemes (scheme_name, category, scheme_level, ministry, description, eligibility, benefits, application_link, state, verified_source)
SELECT 'Soil Health Card (SHC) Scheme', 'Soil & Testing', 'Central', 'Ministry of Agriculture & Farmers Welfare',
  'Evaluates farm soil nutrient status (N, P, K, pH, EC, organic carbon, micronutrients) every cycle and issues crop-wise balanced fertilizer advice.',
  'All farmers across every Indian State and Union Territory.',
  'Soil sampling, lab analysis, and customized crop-wise nutrient & fertilizer dosage advisory.',
  'https://soilhealth.dac.gov.in/', 'All India', 'soilhealth.dac.gov.in'
WHERE NOT EXISTS (SELECT 1 FROM public.government_schemes WHERE LOWER(scheme_name) LIKE '%soil health card%');

INSERT INTO public.government_schemes (scheme_name, category, scheme_level, ministry, description, eligibility, benefits, application_link, state, verified_source)
SELECT 'PMKSY — Per Drop More Crop (Micro Irrigation)', 'Irrigation Subsidy', 'Central', 'Ministry of Agriculture & Farmers Welfare',
  'Financial assistance for installing drip and sprinkler micro-irrigation systems to boost water efficiency and crop productivity.',
  'All farmers across India cultivating agricultural or horticultural land.',
  '55% minimum subsidy for small/marginal farmers and 45% for other farmers on unit micro-irrigation systems.',
  'https://pmksy.gov.in/', 'All India', 'pmksy.gov.in'
WHERE NOT EXISTS (SELECT 1 FROM public.government_schemes WHERE LOWER(scheme_name) LIKE '%pmksy%');

INSERT INTO public.government_schemes (scheme_name, category, scheme_level, ministry, description, eligibility, benefits, application_link, state, verified_source)
SELECT 'PM-KUSUM (Solar Agricultural Pumps & Grid Solarization)', 'Solar & Energy', 'Central', 'Ministry of New & Renewable Energy',
  'Supports installation of standalone solar water pumps and solarization of grid-connected irrigation pumps nationwide.',
  'Individual farmers, FPOs, water user associations, and panchayats across India.',
  'Combined Central (30%) + State (30%+) subsidy lowering solar irrigation installation cost.',
  'https://www.myscheme.gov.in/schemes/pm-kusum', 'All India', 'myScheme.gov.in'
WHERE NOT EXISTS (SELECT 1 FROM public.government_schemes WHERE LOWER(scheme_name) LIKE '%pm-kusum%');

INSERT INTO public.government_schemes (scheme_name, category, scheme_level, ministry, description, eligibility, benefits, application_link, state, verified_source)
SELECT 'SMAM — Sub-Mission on Agricultural Mechanization', 'Machinery Subsidy', 'Central', 'Ministry of Agriculture & Farmers Welfare',
  'Expands farm mechanization access via individual equipment subsidies, Custom Hiring Centres (CHCs), and agri-drone adoption.',
  'Individual farmers, FPOs, cooperatives, and rural SHGs across India.',
  '40% to 50% subsidy on tractors, rotavators, seed drills, sprayers, and harvesters.',
  'https://agrimachinery.nic.in/', 'All India', 'agrimachinery.nic.in'
WHERE NOT EXISTS (SELECT 1 FROM public.government_schemes WHERE LOWER(scheme_name) LIKE '%smam%');

INSERT INTO public.government_schemes (scheme_name, category, scheme_level, ministry, description, eligibility, benefits, application_link, state, verified_source)
SELECT 'PKVY — Paramparagat Krishi Vikas Yojana', 'Organic Farming', 'Central', 'Ministry of Agriculture & Farmers Welfare',
  'Encourages cluster-based chemical-free organic farming with PGS-India certification and direct market linkages.',
  'Farmer clusters across India practicing or transitioning to certified organic farming.',
  'Financial assistance up to ₹31,500–₹50,000 per hectare over 3 years for organic inputs and certification.',
  'https://pgsindia-ncof.gov.in/', 'All India', 'pgsindia-ncof.gov.in'
WHERE NOT EXISTS (SELECT 1 FROM public.government_schemes WHERE LOWER(scheme_name) LIKE '%pkvy%');

INSERT INTO public.government_schemes (scheme_name, category, scheme_level, ministry, description, eligibility, benefits, application_link, state, verified_source)
SELECT 'Agriculture Infrastructure Fund (AIF)', 'Market & Infrastructure', 'Central', 'Ministry of Agriculture & Farmers Welfare',
  'Medium-to-long-term debt financing facility for post-harvest cold chains, warehouses, sorting/grading, and primary processing.',
  'Farmers, FPOs, PACS, agri-entrepreneurs, and cooperatives across India.',
  '3% interest subvention on loans up to ₹2 Crore for 7 years + credit guarantee.',
  'https://agriinfra.dac.gov.in/', 'All India', 'agriinfra.dac.gov.in'
WHERE NOT EXISTS (SELECT 1 FROM public.government_schemes WHERE LOWER(scheme_name) LIKE '%agriculture infrastructure fund%');

INSERT INTO public.government_schemes (scheme_name, category, scheme_level, ministry, description, eligibility, benefits, application_link, state, verified_source)
SELECT 'e-NAM (National Agriculture Market)', 'Market & Infrastructure', 'Central', 'Ministry of Agriculture & Farmers Welfare',
  'Pan-India electronic trading portal networking existing APMC mandis into a unified national agricultural commodity market.',
  'Registered farmers, FPOs, and licensed traders across participating states.',
  'Transparent online auction price discovery, quality assaying, and bank settlement.',
  'https://www.myscheme.gov.in/schemes/enam', 'All India', 'myScheme.gov.in'
WHERE NOT EXISTS (SELECT 1 FROM public.government_schemes WHERE LOWER(scheme_name) LIKE '%e-nam%');

INSERT INTO public.government_schemes (scheme_name, category, scheme_level, ministry, description, eligibility, benefits, application_link, state, verified_source)
SELECT 'PM-KMY (Pradhan Mantri Kisan Maandhan Yojana)', 'Pension & Social Security', 'Central', 'Ministry of Agriculture & Farmers Welfare',
  'Voluntary contributory old-age pension scheme ensuring financial security for small and marginal farmers nationwide.',
  'Small and marginal farmers aged 18–40 years owning up to 2 hectares of land.',
  'Assured ₹3,000 monthly pension from age 60.',
  'https://maandhan.in/', 'All India', 'maandhan.in'
WHERE NOT EXISTS (SELECT 1 FROM public.government_schemes WHERE LOWER(scheme_name) LIKE '%pm-kmy%');

INSERT INTO public.government_schemes (scheme_name, category, scheme_level, ministry, description, eligibility, benefits, application_link, state, verified_source)
SELECT 'Namo Shetkari Mahasanman Nidhi Yojana', 'Direct Income Support', 'State', 'Govt. of Maharashtra',
  'Maharashtra state top-up matching PM-KISAN, transferring an additional ₹6,000 per year directly to eligible Maharashtra farmer families.',
  'Active PM-KISAN eligible farmer families resident in Maharashtra.',
  'Additional ₹6,000/year direct bank transfer.',
  'https://www.myscheme.gov.in/schemes/nsmny', 'Maharashtra', 'myScheme.gov.in'
WHERE NOT EXISTS (SELECT 1 FROM public.government_schemes WHERE LOWER(scheme_name) LIKE '%namo shetkari%');

INSERT INTO public.government_schemes (scheme_name, category, scheme_level, ministry, description, eligibility, benefits, application_link, state, verified_source)
SELECT 'MahaDBT Farmer Schemes (PoCRA / Drip / Mechanization)', 'Machinery Subsidy', 'State', 'Dept. of Agriculture, Maharashtra',
  'Unified Maharashtra portal for tractors, drip/sprinklers, polyhouses, farm ponds, and climate-resilient agriculture subsidies.',
  'Farmers in Maharashtra with 7/12 extract and Aadhaar-bank linkage.',
  'Direct benefit transfer subsidies across agriculture and horticulture components.',
  'https://mahadbt.maharashtra.gov.in/Farmer/Login/Login', 'Maharashtra', 'mahadbt.maharashtra.gov.in'
WHERE NOT EXISTS (SELECT 1 FROM public.government_schemes WHERE LOWER(scheme_name) LIKE '%mahadbt%');

INSERT INTO public.government_schemes (scheme_name, category, scheme_level, ministry, description, eligibility, benefits, application_link, state, verified_source)
SELECT 'Gujarat i-Khedut Farmer Subsidy Portal', 'Machinery Subsidy', 'State', 'Dept. of Agriculture, Gujarat',
  'Single-window Gujarat portal for tractor, rotavator, crop fencing, smart soil tools, and horticulture subsidies.',
  'Landholding farmers of Gujarat with valid 7/12 & 8A land records.',
  'Direct subsidy assistance on approved agricultural implements and inputs.',
  'https://ikhedut.gujarat.gov.in/', 'Gujarat', 'ikhedut.gujarat.gov.in'
WHERE NOT EXISTS (SELECT 1 FROM public.government_schemes WHERE LOWER(scheme_name) LIKE '%i-khedut%');

INSERT INTO public.government_schemes (scheme_name, category, scheme_level, ministry, description, eligibility, benefits, application_link, state, verified_source)
SELECT 'Rajasthan RajKisan Sathi Portal (Tarbandi, Diggi, Farm Pond)', 'Irrigation Subsidy', 'State', 'Dept. of Agriculture, Rajasthan',
  'Subsidies for rainwater diggis, farm ponds, wire crop fencing (Tarbandi), pipelines, solar pumps, and certified seeds.',
  'Jan Aadhaar registered farmers in Rajasthan owning cultivable land.',
  'Up to 50%–75% subsidy on irrigation tanks, fencing, and micro-irrigation.',
  'https://rajkisan.rajasthan.gov.in/', 'Rajasthan', 'rajkisan.rajasthan.gov.in'
WHERE NOT EXISTS (SELECT 1 FROM public.government_schemes WHERE LOWER(scheme_name) LIKE '%rajkisan%');

INSERT INTO public.government_schemes (scheme_name, category, scheme_level, ministry, description, eligibility, benefits, application_link, state, verified_source)
SELECT 'Haryana Meri Fasal Mera Byora & Bhavantar Bharpai Yojana', 'Direct Income Support', 'State', 'Govt. of Haryana',
  'Unified crop registration, MSP access, and price-deficit compensation (Bhavantar Bharpai) for notified crops in Haryana.',
  'Farmers cultivating land in Haryana registered via MFMB portal.',
  'Direct compensation when market prices fall below protected rate + subsidy access.',
  'https://www.myscheme.gov.in/schemes/mfmb', 'Haryana', 'myScheme.gov.in'
WHERE NOT EXISTS (SELECT 1 FROM public.government_schemes WHERE LOWER(scheme_name) LIKE '%meri fasal%');

INSERT INTO public.government_schemes (scheme_name, category, scheme_level, ministry, description, eligibility, benefits, application_link, state, verified_source)
SELECT 'Odisha CM-KISAN / KALIA & SAFAL Credit Portal', 'Direct Income Support', 'State', 'Dept. of Agriculture, Odisha',
  'Seasonal agricultural input assistance for small/marginal farmers and landless agri-households in Odisha.',
  'Verified small/marginal farmers and landless cultivators in Odisha.',
  'Kharif/Rabi input support and streamlined crop loan access.',
  'https://krushak.odisha.gov.in/', 'Odisha', 'krushak.odisha.gov.in'
WHERE NOT EXISTS (SELECT 1 FROM public.government_schemes WHERE LOWER(scheme_name) LIKE '%kalia%');

INSERT INTO public.government_schemes (scheme_name, category, scheme_level, ministry, description, eligibility, benefits, application_link, state, verified_source)
SELECT 'West Bengal Krishak Bandhu Scheme', 'Direct Income Support', 'State', 'Dept. of Agriculture, West Bengal',
  'Annual Kharif & Rabi financial grant plus ₹2 Lakh social security death cover for farmers in West Bengal.',
  'Recorded farmers and bargadars aged 18–60 in West Bengal.',
  '₹4,000–₹10,000/year agricultural grant + ₹2 Lakh insurance.',
  'https://www.myscheme.gov.in/schemes/kb-wb', 'West Bengal', 'myScheme.gov.in'
WHERE NOT EXISTS (SELECT 1 FROM public.government_schemes WHERE LOWER(scheme_name) LIKE '%krishak bandhu%');
