import { supabase } from '../lib/supabase';
import {
  computeComparableHistory,
  evaluateFreshness,
  calculateTrend,
  generateSellHoldAdvice,
  AGMARKNET_RESOURCE_ID,
  AGMARKNET_SOURCE_LABEL,
} from './marketAnalytics';

export const marketService = {
  /**
   * Fetch verified government mandi price history and sync metadata from Supabase.
   * Zero demo/mock/hardcoded fallbacks.
   */
  getMarketDashboardData: async (filters = {}) => {
    const {
      state = '',
      district = '',
      market = '',
      commodity = '',
      variety = '',
      limit = 1000,
    } = filters;

    let query = supabase
      .from('market_price_history')
      .select('*')
      .order('arrival_date', { ascending: false })
      .order('commodity', { ascending: true })
      .limit(limit);

    if (state.trim()) query = query.ilike('state', state.trim());
    if (district.trim()) query = query.ilike('district', district.trim());
    if (market.trim()) query = query.ilike('market', market.trim());
    if (commodity.trim()) query = query.ilike('commodity', `%${commodity.trim()}%`);
    if (variety.trim()) query = query.ilike('variety', variety.trim());

    const [recordsRes, syncRes] = await Promise.all([
      query,
      supabase
        .from('market_sync_status')
        .select('*')
        .eq('id', 'agmarknet_daily')
        .maybeSingle(),
    ]);

    if (recordsRes.error) {
      throw new Error(recordsRes.error.message || 'Failed to load verified market history.');
    }

    const rawRecords = recordsRes.data || [];
    const { latestItems, historyBySeries } = computeComparableHistory(rawRecords);
    const syncStatus = syncRes.data || {
      id: 'agmarknet_daily',
      resource_id: AGMARKNET_RESOURCE_ID,
      source: AGMARKNET_SOURCE_LABEL,
      status: 'never_synced',
    };

    const latestArrivalDate =
      syncStatus?.latest_arrival_date || latestItems[0]?.arrivalDate || null;
    const freshness = evaluateFreshness(latestArrivalDate);

    return {
      rawRecords,
      latestItems,
      historyBySeries,
      syncStatus,
      freshness,
      source: AGMARKNET_SOURCE_LABEL,
      resourceId: AGMARKNET_RESOURCE_ID,
    };
  },

  /**
   * Backward-compatible array fetcher used by Dashboard and Fusion Advisory.
   * Queries verified AGMARKNET `market_price_history` only (no demo prices).
   */
  getMarketPrices: async (cropName = '', state = '', options = {}) => {
    try {
      const { latestItems } = await marketService.getMarketDashboardData({
        commodity: cropName || '',
        state: state || '',
        limit: options?.limit || 500,
      });
      return latestItems;
    } catch (err) {
      console.warn('Verified market_price_history query failed:', err?.message || err);
      return [];
    }
  },

  /**
   * Invoke Supabase Edge Function `get_market_prices` to sync live records from AGMARKNET / data.gov.in.
   */
  syncMarketPrices: async (params = {}) => {
    const {
      state = '',
      district = '',
      market = '',
      commodity = '',
      forceRefresh = true,
      action = 'sync',
    } = params;

    const { data, error } = await supabase.functions.invoke('get_market_prices', {
      body: {
        action,
        forceRefresh,
        syncIfStale: action === 'query',
        state,
        district,
        market,
        commodity,
      },
    });

    if (error) {
      let detail = error.message || 'Failed to synchronize market prices.';
      let code = 'SYNC_ERROR';
      try {
        if (error.context && typeof error.context.json === 'function') {
          const errJson = await error.context.json();
          if (errJson?.error) detail = errJson.error;
          if (errJson?.code) code = errJson.code;
        }
      } catch {
        // Use fallback error message
      }
      const err = new Error(detail);
      err.code = code;
      throw err;
    }

    if (data?.error) {
      const err = new Error(data.error);
      err.code = data.code || 'SYNC_ERROR';
      throw err;
    }

    return data;
  },

  /**
   * Get specific Sell / Hold advice for a given crop and verified market price.
   */
  getCropAdvice: (crop, currentPrice, previousPrice, minPrice, maxPrice) => {
    const hasHistory = previousPrice !== null && previousPrice !== undefined;
    const trend = hasHistory
      ? calculateTrend(currentPrice, previousPrice)
      : { direction: 'no_history', percentChange: null, absoluteChange: null };
    return generateSellHoldAdvice(crop, currentPrice, previousPrice, trend, minPrice, maxPrice);
  },
};
