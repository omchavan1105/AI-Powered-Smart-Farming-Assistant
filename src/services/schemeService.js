import { supabase } from '../lib/supabase';
import {
  ALL_INDIA_GOVERNMENT_SCHEMES,
  ALL_INDIAN_STATES_AND_UTS,
  SCHEME_CATEGORIES,
} from '../data/allIndiaSchemesCatalog.js';
import {
  normalizeSchemeCanonicalKey,
  mergeAndDeduplicateSchemes,
  filterGovernmentSchemes,
} from './schemeHelper.js';

export { normalizeSchemeCanonicalKey, mergeAndDeduplicateSchemes, filterGovernmentSchemes };

const EDGE_TIMEOUT_MS = 10000;

export const schemeService = {
  /**
   * Fetches All-India schemes via `get_government_schemes` Edge Function (connecting
   * myScheme Official API + Open Government Data data.gov.in + Supabase DB), merging
   * cleanly with the verified Central & State schemes catalog.
   */
  getGovernmentSchemesDetailed: async ({
    state = 'All',
    category = 'All',
    schemeLevel = 'All',
    search = '',
    includeOgd = true,
  } = {}) => {
    let liveSchemes = [];
    let dbSchemes = [];
    let isLiveMySchemeApi = false;
    let mySchemeApiStatus = 'catalog_only';
    let mySchemeApiMessage = null;
    let ogdStatus = 'unavailable';
    let ogdTotalResources = 0;
    let ogdDatasets = [];

    let edgeSucceeded = false;
    let timeoutId = null;
    try {
      const invokePromise = supabase.functions.invoke('get_government_schemes', {
        body: { state, search, size: 50, includeOgd },
      });
      const timeoutPromise = new Promise((_, reject) => {
        timeoutId = setTimeout(() => reject(new Error('Government schemes API timed out')), EDGE_TIMEOUT_MS);
      });
      const { data, error } = await Promise.race([invokePromise, timeoutPromise]);

      if (!error && data?.success) {
        edgeSucceeded = true;
        liveSchemes = Array.isArray(data.liveSchemes) ? data.liveSchemes : [];
        dbSchemes = Array.isArray(data.dbSchemes) ? data.dbSchemes : [];
        isLiveMySchemeApi = Boolean(data.isLiveMySchemeApi);
        mySchemeApiStatus = data.mySchemeApiStatus || 'key_not_configured';
        mySchemeApiMessage = data.mySchemeApiMessage || null;
        ogdStatus = data.ogdStatus || 'unavailable';
        ogdTotalResources = data.ogdTotalResources || 0;
        ogdDatasets = Array.isArray(data.ogdDatasets) ? data.ogdDatasets : [];
      }
    } catch (edgeErr) {
      console.warn('get_government_schemes edge function unavailable, querying DB directly:', edgeErr?.message || edgeErr);
    } finally {
      if (timeoutId) clearTimeout(timeoutId);
    }

    if (!edgeSucceeded) {
      try {
        const { data, error } = await supabase
          .from('government_schemes')
          .select('*')
          .order('created_at', { ascending: true });
        if (!error && Array.isArray(data)) {
          dbSchemes = data;
          mySchemeApiStatus = 'edge_not_deployed';
        }
      } catch (dbErr) {
        console.warn('Direct government_schemes query failed:', dbErr?.message || dbErr);
      }
    }

    const mergedAll = mergeAndDeduplicateSchemes({
      liveSchemes,
      dbSchemes,
      baselineSchemes: ALL_INDIA_GOVERNMENT_SCHEMES,
    });

    const filtered = filterGovernmentSchemes(mergedAll, {
      state,
      category,
      schemeLevel,
      search,
    });

    const sourceLabel = isLiveMySchemeApi
      ? 'Live Official API (myScheme.gov.in) + Verified Catalog'
      : ogdStatus === 'live'
      ? 'Verified All-India Govt Catalog + Live OGD (data.gov.in)'
      : 'Verified All-India & State Govt Portal Catalog';

    return {
      schemes: filtered,
      meta: {
        totalUnfiltered: mergedAll.length,
        isLiveMySchemeApi,
        mySchemeApiStatus,
        mySchemeApiMessage,
        sourceLabel,
        ogdStatus,
        ogdTotalResources,
        ogdDatasets,
      },
    };
  },

  /**
   * Backward-compatible array accessor used by simpler callers.
   */
  getGovernmentSchemes: async (stateFilter = 'All', categoryFilter = 'All', extra = {}) => {
    const { schemes } = await schemeService.getGovernmentSchemesDetailed({
      state: stateFilter || 'All',
      category: categoryFilter || 'All',
      schemeLevel: extra?.schemeLevel || 'All',
      search: extra?.search || '',
    });
    return schemes;
  },

  getAvailableCategories: () => SCHEME_CATEGORIES,

  getAvailableStates: () => ALL_INDIAN_STATES_AND_UTS,
};
