import { supabase } from '../lib/supabase';
import { SEED_CROP_CATALOG, CROP_TO_MARKET_NAMES } from '../data/seedCropCatalog.js';
import { buildGrowingStages } from '../data/cropStagesBuilder.js';

/**
 * Known APMC-to-District mapping for rows in `market_prices` that pre-date
 * the optional `district` column.
 */
const MARKET_DISTRICT_MAP = {
  'pune apmc': 'Pune',
  'lasalgaon': 'Nashik',
  'lasalgaon apmc': 'Nashik',
  'latur': 'Latur',
  'latur apmc': 'Latur',
  'amravati': 'Amravati',
  'amravati apmc': 'Amravati',
  'khanna apmc': 'Ludhiana',
  'indore apmc': 'Indore',
  'karnal apmc': 'Karnal'
};

/**
 * Offline demo sample fallback — ONLY used when explicitly opted-in, and strictly
 * badged `isDemo: true, isLive: false`. Never fabricated for unsupported crops.
 */
const SAMPLE_DEMO_MANDI_PRICES = [
  { id: 'demo-mp-1', crop_name: 'Tomato', market_name: 'Pune APMC', district: 'Pune', state: 'Maharashtra', min_price: 3800, max_price: 4800, modal_price: 4500, recorded_date: '2026-08-11', unit: '₹/Quintal', source: 'Offline Sample Benchmark (Demo)', isDemo: true, isDatabaseSnapshot: false, isLive: false },
  { id: 'demo-mp-2', crop_name: 'Onion', market_name: 'Lasalgaon APMC', district: 'Nashik', state: 'Maharashtra', min_price: 2100, max_price: 2400, modal_price: 2250, recorded_date: '2026-08-11', unit: '₹/Quintal', source: 'Offline Sample Benchmark (Demo)', isDemo: true, isDatabaseSnapshot: false, isLive: false },
  { id: 'demo-mp-3', crop_name: 'Soybean', market_name: 'Latur APMC', district: 'Latur', state: 'Maharashtra', min_price: 4050, max_price: 4350, modal_price: 4200, recorded_date: '2026-08-11', unit: '₹/Quintal', source: 'Offline Sample Benchmark (Demo)', isDemo: true, isDatabaseSnapshot: false, isLive: false },
  { id: 'demo-mp-4', crop_name: 'Cotton', market_name: 'Amravati APMC', district: 'Amravati', state: 'Maharashtra', min_price: 6900, max_price: 7250, modal_price: 7100, recorded_date: '2026-08-11', unit: '₹/Quintal', source: 'Offline Sample Benchmark (Demo)', isDemo: true, isDatabaseSnapshot: false, isLive: false },
  { id: 'demo-mp-5', crop_name: 'Wheat', market_name: 'Khanna APMC', district: 'Ludhiana', state: 'Punjab', min_price: 2275, max_price: 2380, modal_price: 2320, recorded_date: '2026-08-11', unit: '₹/Quintal', source: 'Offline Sample Benchmark (Demo)', isDemo: true, isDatabaseSnapshot: false, isLive: false },
  { id: 'demo-mp-6', crop_name: 'Gram (Chana)', market_name: 'Indore APMC', district: 'Indore', state: 'Madhya Pradesh', min_price: 5750, max_price: 6150, modal_price: 6000, recorded_date: '2026-08-11', unit: '₹/Quintal', source: 'Offline Sample Benchmark (Demo)', isDemo: true, isDatabaseSnapshot: false, isLive: false },
  { id: 'demo-mp-7', crop_name: 'Rice (Paddy)', market_name: 'Karnal APMC', district: 'Karnal', state: 'Haryana', min_price: 2180, max_price: 2320, modal_price: 2260, recorded_date: '2026-08-11', unit: '₹/Quintal', source: 'Offline Sample Benchmark (Demo)', isDemo: true, isDatabaseSnapshot: false, isLive: false }
];

function inferDistrict(row) {
  if (row.district) return row.district;
  const key = String(row.market_name || '').trim().toLowerCase();
  return MARKET_DISTRICT_MAP[key] || null;
}

function normalizeDbCropRow(row, catalogFallbackMap) {
  const fallback = catalogFallbackMap[row.slug] || null;
  const details = row.details || {};
  const dbVarieties = Array.isArray(row.crop_varieties)
    ? row.crop_varieties.map((v) => ({
        name: v.variety_name,
        type: v.variety_type || '',
        durationDays: v.duration_days || '',
        traits: v.traits?.traits || ''
      }))
    : null;

  const dbStages = Array.isArray(row.crop_growing_stages) && row.crop_growing_stages.length === 12
    ? [...row.crop_growing_stages]
        .sort((a, b) => a.stage_number - b.stage_number)
        .map((st) => ({
          stageNumber: st.stage_number,
          stageKey: st.stage_key,
          title: { en: st.title_en, mr: st.title_mr, hi: st.title_hi },
          timing: st.timing_label,
          description: { en: st.description_en, mr: st.description_mr, hi: st.description_hi }
        }))
    : null;

  const merged = {
    ...(fallback || {}),
    slug: row.slug,
    category: row.category || fallback?.category,
    botanicalFamily: row.botanical_family || fallback?.botanicalFamily,
    image: row.image_url || fallback?.image,
    names: {
      en: row.name_en || fallback?.names?.en,
      mr: row.name_mr || fallback?.names?.mr,
      hi: row.name_hi || fallback?.names?.hi
    },
    aliases: Array.isArray(row.aliases) && row.aliases.length > 0 ? row.aliases : fallback?.aliases || [],
    scientificName: row.scientific_name || fallback?.scientificName,
    shortDescription: details.shortDescription || fallback?.shortDescription,
    season: details.season || fallback?.season,
    soil: details.soil || fallback?.soil,
    seedInfo: {
      ...(fallback?.seedInfo || {}),
      ...(details.seedInfo || {}),
      varieties: dbVarieties && dbVarieties.length > 0 ? dbVarieties : fallback?.seedInfo?.varieties || []
    },
    waterAndFertilizer: details.waterAndFertilizer || fallback?.waterAndFertilizer,
    pestsAndDiseases: details.pestsAndDiseases || fallback?.pestsAndDiseases,
    harvest: details.harvest || fallback?.harvest,
    suitabilityProfile: details.suitabilityProfile || fallback?.suitabilityProfile,
    sourceReference: row.source_reference || fallback?.sourceReference,
    dataSource: 'Supabase PostgreSQL (crop_knowledge)',
    isReferenceCatalog: false
  };

  merged.growingStages = dbStages || fallback?.growingStages || buildGrowingStages(merged);
  return merged;
}

export const seedCropService = {
  /**
   * Load crops from Supabase `crop_knowledge` (+ varieties & growing stages),
   * merging cleanly with the verified 32-crop local reference catalog if DB
   * tables are not yet seeded or offline.
   */
  loadCrops: async () => {
    const catalogMap = Object.fromEntries(SEED_CROP_CATALOG.map((c) => [c.slug, c]));

    try {
      const { data, error } = await supabase
        .from('crop_knowledge')
        .select('*, crop_varieties(*), crop_growing_stages(*)')
        .order('name_en', { ascending: true });

      if (!error && Array.isArray(data) && data.length > 0) {
        const dbCrops = data.map((row) => normalizeDbCropRow(row, catalogMap));
        const dbSlugs = new Set(dbCrops.map((c) => c.slug));
        const missingFromDb = SEED_CROP_CATALOG.filter((c) => !dbSlugs.has(c.slug));
        return {
          crops: [...dbCrops, ...missingFromDb],
          sourceMode: 'supabase_db',
          dbCount: dbCrops.length
        };
      }
    } catch (err) {
      console.warn('crop_knowledge query fallback to reference catalog:', err?.message || err);
    }

    return {
      crops: SEED_CROP_CATALOG,
      sourceMode: 'reference_catalog',
      dbCount: 0
    };
  },

  /**
   * Fetch harvested crop market prices from Supabase `market_prices` for a crop,
   * supporting State, District, and Market filters.
   *
   * Strict truthfulness:
   * - Supabase rows are tagged `isDatabaseSnapshot: true, isDemo: false, isLive: false`
   * - Offline demo rows are ONLY returned if `includeDemoSample === true` and
   *   strictly badged `isDemo: true, isLive: false`
   * - When no records exist for a crop, returns `isUnavailable: true`
   */
  getCropMarketPrices: async (cropSlugOrName, options = {}) => {
    const { state = '', district = '', market = '', includeDemoSample = false } = options;
    const slug = String(cropSlugOrName || '').trim().toLowerCase();
    const candidateNames = CROP_TO_MARKET_NAMES[slug] || [cropSlugOrName].filter(Boolean);

    let rawRecords = [];
    let queryError = false;

    try {
      const { data, error } = await supabase
        .from('market_prices')
        .select('*')
        .order('recorded_date', { ascending: false });

      if (error) {
        queryError = true;
      } else if (Array.isArray(data)) {
        rawRecords = data
          .filter((row) => {
            const rowCrop = String(row.crop_name || '').trim().toLowerCase();
            return candidateNames.some(
              (cand) => rowCrop === cand.toLowerCase() || rowCrop.includes(cand.toLowerCase())
            );
          })
          .map((row) => ({
            id: row.id,
            cropName: row.crop_name,
            market: row.market_name,
            district: inferDistrict(row),
            state: row.state || null,
            minPrice: row.min_price != null ? Number(row.min_price) : null,
            maxPrice: row.max_price != null ? Number(row.max_price) : null,
            modalPrice: row.modal_price != null ? Number(row.modal_price) : null,
            recordedDate: row.recorded_date || null,
            unit: '₹/Quintal',
            source: row.source || 'Supabase APMC Snapshot',
            isDatabaseSnapshot: true,
            isDemo: false,
            isLive: false
          }));
      }
    } catch (err) {
      queryError = true;
    }

    // Only use offline sample benchmark if DB failed or user explicitly requested sample preview
    if (rawRecords.length === 0 && (includeDemoSample || queryError)) {
      const demoMatches = SAMPLE_DEMO_MANDI_PRICES.filter((row) => {
        const rowCrop = row.crop_name.toLowerCase();
        return candidateNames.some(
          (cand) => rowCrop === cand.toLowerCase() || rowCrop.includes(cand.toLowerCase())
        );
      }).map((row) => ({
        id: row.id,
        cropName: row.crop_name,
        market: row.market_name,
        district: row.district,
        state: row.state,
        minPrice: row.min_price,
        maxPrice: row.max_price,
        modalPrice: row.modal_price,
        recordedDate: row.recorded_date,
        unit: row.unit,
        source: row.source,
        isDatabaseSnapshot: false,
        isDemo: true,
        isLive: false
      }));

      if (includeDemoSample) {
        rawRecords = demoMatches;
      }
    }

    const availableStates = [...new Set(rawRecords.map((r) => r.state).filter(Boolean))].sort();
    const stateFiltered = state
      ? rawRecords.filter((r) => r.state?.toLowerCase() === state.toLowerCase())
      : rawRecords;

    const availableDistricts = [...new Set(stateFiltered.map((r) => r.district).filter(Boolean))].sort();
    const districtFiltered = district
      ? stateFiltered.filter((r) => r.district?.toLowerCase() === district.toLowerCase())
      : stateFiltered;

    const availableMarkets = [...new Set(districtFiltered.map((r) => r.market).filter(Boolean))].sort();
    const finalRecords = market
      ? districtFiltered.filter((r) => r.market?.toLowerCase() === market.toLowerCase())
      : districtFiltered;

    return {
      records: finalRecords,
      allCropRecordsCount: rawRecords.length,
      availableStates,
      availableDistricts,
      availableMarkets,
      isUnavailable: finalRecords.length === 0,
      hasDemoRecords: finalRecords.some((r) => r.isDemo),
      hasDatabaseSnapshot: finalRecords.some((r) => r.isDatabaseSnapshot),
      queryError
    };
  },

  /**
   * Fetch all available market snapshots once as a slug -> latest record map for Crop Comparison.
   */
  getComparisonPriceMap: async () => {
    const map = {};
    try {
      const { data, error } = await supabase
        .from('market_prices')
        .select('*')
        .order('recorded_date', { ascending: false });

      if (!error && Array.isArray(data) && data.length > 0) {
        for (const [slug, names] of Object.entries(CROP_TO_MARKET_NAMES)) {
          const match = data.find((row) =>
            names.some((n) => String(row.crop_name || '').toLowerCase() === n.toLowerCase())
          );
          if (match) {
            map[slug] = {
              modalPrice: match.modal_price,
              market: match.market_name,
              state: match.state,
              recordedDate: match.recorded_date,
              isDemo: false
            };
          }
        }
      }
    } catch (e) {
      // Leave map empty so unavailable prices honestly display "Price data currently unavailable"
    }
    return map;
  }
};
