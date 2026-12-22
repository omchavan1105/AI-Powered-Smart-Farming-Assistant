import { supabase } from '../lib/supabase';
import { enrichMarketItem, generateSellHoldAdvice, calculateTrend } from './marketAnalytics';

const MANDI_TIMEOUT_MS = 12000;

async function fetchLiveAgmarknet(filters = {}) {
  const { crop = '', state = '', district = '', market = '', arrivalDate = '', limit = 50 } = filters;
  let timeoutId = null;
  try {
    const invokePromise = supabase.functions.invoke('mandi_prices', {
      body: { crop, state, district, market, arrivalDate, limit }
    });
    const timeoutPromise = new Promise((_, reject) => {
      timeoutId = setTimeout(() => reject(new Error('AGMARKNET request timed out')), MANDI_TIMEOUT_MS);
    });
    const { data, error } = await Promise.race([invokePromise, timeoutPromise]);
    if (error) {
      return { ok: false, code: 'FUNCTION_UNAVAILABLE', error: error.message || 'Live mandi endpoint unavailable' };
    }
    if (!data || data.success === false) {
      return { ok: false, code: data?.code || 'UPSTREAM_UNAVAILABLE', error: data?.error || 'Live mandi feed unavailable' };
    }
    const items = (data.records || []).map(rec => enrichMarketItem({ ...rec, isLive: true, isDatabaseSnapshot: false, isDemo: false }));
    return { ok: true, items, total: data.total || items.length, source: data.source || 'AGMARKNET (data.gov.in Live API)' };
  } catch (err) {
    return { ok: false, code: 'NETWORK_OR_TIMEOUT', error: err?.message || 'Network error reaching live mandi API' };
  } finally {
    if (timeoutId) clearTimeout(timeoutId);
  }
}

async function fetchCachedSupabaseMandi(filters = {}) {
  const { crop = '', state = '', district = '', market = '', arrivalDate = '' } = filters;
  let query = supabase
    .from('market_prices')
    .select('*')
    .order('recorded_date', { ascending: false });

  if (crop && crop.trim()) query = query.ilike('crop_name', `%${crop.trim()}%`);
  if (state && state.trim()) query = query.ilike('state', `%${state.trim()}%`);
  if (market && market.trim()) query = query.ilike('market_name', `%${market.trim()}%`);
  if (arrivalDate && arrivalDate.trim()) query = query.eq('recorded_date', arrivalDate.trim());

  const { data, error } = await query;
  if (error) throw error;

  let rows = data || [];
  // Optional client filter by district if DB schema has no district column
  if (district && district.trim()) {
    const dLower = district.trim().toLowerCase();
    rows = rows.filter(r =>
      String(r.district || r.market_name || '').toLowerCase().includes(dLower)
    );
  }

  return rows.map(item =>
    enrichMarketItem({
      ...item,
      unit: '₹/Quintal',
      source: 'Cached Historical DB (Supabase market_prices)',
      isDatabaseSnapshot: true,
      isLive: false,
      isDemo: false
    })
  );
}

export const marketService = {
  /**
   * Primary detailed fetch returning both records and explicit provenance metadata.
   * Priority:
   *  1. Live AGMARKNET API via `mandi_prices` Edge Function (requires DATA_GOV_IN_API_KEY secret)
   *  2. Cached historical snapshot in Supabase `market_prices` table (clearly badged cached)
   *  3. Unavailable state (never fabricates fake live prices)
   */
  getMarketPricesDetailed: async (filters = {}) => {
    const live = await fetchLiveAgmarknet(filters);
    if (live.ok) {
      return {
        items: live.items,
        meta: {
          mode: 'live',
          sourceLabel: 'Live AGMARKNET (data.gov.in)',
          message: live.items.length === 0
            ? 'Connected to live AGMARKNET feed, but no arrivals matched your active filters.'
            : null,
          liveErrorCode: null
        }
      };
    }

    try {
      const dbItems = await fetchCachedSupabaseMandi(filters);
      if (dbItems.length > 0) {
        const needsKey = live.code === 'API_KEY_NOT_CONFIGURED' || live.code === 'FUNCTION_UNAVAILABLE';
        return {
          items: dbItems,
          meta: {
            mode: 'cached_db',
            sourceLabel: 'Cached Historical DB (Supabase)',
            liveErrorCode: live.code,
            message: needsKey
              ? 'Live AGMARKNET API key (DATA_GOV_IN_API_KEY) / Edge Function is not active yet — displaying cached historical database records.'
              : `Live AGMARKNET API temporarily unavailable (${live.error}). Displaying cached historical database records.`
          }
        };
      }

      return {
        items: [],
        meta: {
          mode: 'unavailable',
          sourceLabel: 'Data Currently Unavailable',
          liveErrorCode: live.code,
          message: 'No live AGMARKNET data and no cached Supabase records match your query.'
        }
      };
    } catch (dbErr) {
      console.error('Market DB fallback failed:', dbErr);
      return {
        items: [],
        meta: {
          mode: 'unavailable',
          sourceLabel: 'Data Currently Unavailable',
          liveErrorCode: live.code,
          message: 'Mandi price data is currently unavailable because both live AGMARKNET and database services could not be reached.'
        }
      };
    }
  },

  /**
   * Backward-compatible array interface for Dashboard, DiseaseDetection, and Alerts.
   */
  getMarketPrices: async (cropName = '', state = '', extra = {}) => {
    const { items } = await marketService.getMarketPricesDetailed({
      crop: cropName,
      state,
      ...(typeof extra === 'object' ? extra : {})
    });
    return items;
  },

  /**
   * Get specific Sell / Hold advice for a given crop and market price
   */
  getCropAdvice: (crop, currentPrice, previousPrice, minPrice, maxPrice) => {
    const trend = calculateTrend(currentPrice, previousPrice);
    return generateSellHoldAdvice(crop, currentPrice, previousPrice, trend, minPrice, maxPrice);
  }
};
