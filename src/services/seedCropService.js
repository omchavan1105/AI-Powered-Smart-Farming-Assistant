import { supabase } from '../lib/supabase';
import { SEED_CROP_CATALOG, CROP_TO_MARKET_NAMES } from '../data/seedCropCatalog.js';
import { buildGrowingStages } from '../data/cropStagesBuilder.js';

function inferDistrict(row) {
  return row.district || null;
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
   * Fetch harvested crop market prices from verified `market_price_history`
   * (AGMARKNET / data.gov.in), supporting State, District, and Market filters.
   * Zero demo prices returned in production flow.
   */
  getCropMarketPrices: async (cropSlugOrName, options = {}) => {
    const { state = '', district = '', market = '' } = options;
    const slug = String(cropSlugOrName || '').trim().toLowerCase();
    const candidateNames = CROP_TO_MARKET_NAMES[slug] || [cropSlugOrName].filter(Boolean);

    let rawRecords = [];
    let queryError = false;

    try {
      const { data, error } = await supabase
        .from('market_price_history')
        .select('*')
        .order('arrival_date', { ascending: false })
        .limit(500);

      if (error) {
        queryError = true;
      } else if (Array.isArray(data)) {
        rawRecords = data
          .filter((row) => {
            const rowCrop = String(row.commodity || '').trim().toLowerCase();
            return candidateNames.some(
              (cand) => rowCrop === cand.toLowerCase() || rowCrop.includes(cand.toLowerCase())
            );
          })
          .map((row) => ({
            id: row.id,
            cropName: row.commodity,
            variety: row.variety || 'FAQ',
            market: row.market,
            district: inferDistrict(row),
            state: row.state || null,
            minPrice: row.min_price != null ? Number(row.min_price) : null,
            maxPrice: row.max_price != null ? Number(row.max_price) : null,
            modalPrice: row.modal_price != null ? Number(row.modal_price) : null,
            recordedDate: row.arrival_date || null,
            unit: row.price_unit || '₹/Quintal',
            source: row.source || 'AGMARKNET / data.gov.in',
            isDatabaseSnapshot: true,
            isDemo: false,
            isLive: true
          }));
      }
    } catch (err) {
      queryError = true;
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
      hasDemoRecords: false,
      hasDatabaseSnapshot: finalRecords.length > 0,
      queryError
    };
  },

  /**
   * Fetch all available verified market snapshots once as a slug -> latest record map for Crop Comparison.
   */
  getComparisonPriceMap: async () => {
    const map = {};
    try {
      const { data, error } = await supabase
        .from('market_price_history')
        .select('*')
        .order('arrival_date', { ascending: false })
        .limit(500);

      if (!error && Array.isArray(data) && data.length > 0) {
        for (const [slug, names] of Object.entries(CROP_TO_MARKET_NAMES)) {
          const match = data.find((row) =>
            names.some((n) => String(row.commodity || '').toLowerCase() === n.toLowerCase())
          );
          if (match) {
            map[slug] = {
              modalPrice: match.modal_price,
              market: match.market,
              state: match.state,
              recordedDate: match.arrival_date,
              unit: match.price_unit || '₹/Quintal',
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
