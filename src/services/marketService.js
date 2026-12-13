import { supabase } from '../lib/supabase';
import { enrichMarketItem, generateSellHoldAdvice, calculateTrend } from './marketAnalytics';

/**
 * Reference APMC baseline dataset used ONLY if Supabase database query fails.
 * Fixed reference date (never fabricates today's date) and flagged isDemo: true.
 */
const BASELINE_MARKET_PRICES = [
  { id: '1', crop_name: "Tomato", market_name: "Pune APMC", state: "Maharashtra", min_price: 3800, max_price: 4800, modal_price: 4500, recorded_date: "2026-08-11", unit: "₹/Quintal", source: "Sample Benchmark (Offline)", isDemo: true, isLive: false },
  { id: '2', crop_name: "Onion", market_name: "Lasalgaon APMC", state: "Maharashtra", min_price: 2100, max_price: 2400, modal_price: 2250, recorded_date: "2026-08-11", unit: "₹/Quintal", source: "Sample Benchmark (Offline)", isDemo: true, isLive: false },
  { id: '3', crop_name: "Soybean", market_name: "Latur APMC", state: "Maharashtra", min_price: 4050, max_price: 4350, modal_price: 4200, recorded_date: "2026-08-11", unit: "₹/Quintal", source: "Sample Benchmark (Offline)", isDemo: true, isLive: false },
  { id: '4', crop_name: "Cotton", market_name: "Amravati APMC", state: "Maharashtra", min_price: 6900, max_price: 7250, modal_price: 7100, recorded_date: "2026-08-11", unit: "₹/Quintal", source: "Sample Benchmark (Offline)", isDemo: true, isLive: false },
  { id: '5', crop_name: "Wheat", market_name: "Khanna APMC", state: "Punjab", min_price: 2275, max_price: 2380, modal_price: 2320, recorded_date: "2026-08-11", unit: "₹/Quintal", source: "Sample Benchmark (Offline)", isDemo: true, isLive: false },
  { id: '6', crop_name: "Gram (Chana)", market_name: "Indore APMC", state: "Madhya Pradesh", min_price: 5750, max_price: 6150, modal_price: 6000, recorded_date: "2026-08-11", unit: "₹/Quintal", source: "Sample Benchmark (Offline)", isDemo: true, isLive: false },
  { id: '7', crop_name: "Rice (Paddy)", market_name: "Karnal APMC", state: "Haryana", min_price: 2180, max_price: 2320, modal_price: 2260, recorded_date: "2026-08-11", unit: "₹/Quintal", source: "Sample Benchmark (Offline)", isDemo: true, isLive: false }
];

export const marketService = {
  /**
   * Fetch market prices from Supabase `market_prices` snapshot table.
   * Explicitly tags DB records (`isDatabaseSnapshot: true`, `isLive: false`) so stored
   * snapshots are never misrepresented as a live external Agmarknet feed.
   */
  getMarketPrices: async (cropName = '', state = '', options = {}) => {
    const { allowBaselineFallback = true } = options;
    try {
      let query = supabase
        .from('market_prices')
        .select('*')
        .order('recorded_date', { ascending: false });

      if (cropName && cropName.trim()) {
        query = query.ilike('crop_name', `%${cropName.trim()}%`);
      }

      if (state && state.trim()) {
        query = query.ilike('state', `%${state.trim()}%`);
      }

      const { data, error } = await query;

      if (error) {
        console.warn("Could not query Supabase market_prices table:", error.message);
        return allowBaselineFallback ? filterAndEnrichBaseline(cropName, state) : [];
      }

      if (data && data.length > 0) {
        return data.map(item =>
          enrichMarketItem({
            ...item,
            unit: '₹/Quintal',
            source: 'Supabase APMC Database',
            isDatabaseSnapshot: true,
            isLive: false,
            isDemo: false
          })
        );
      }

      return allowBaselineFallback && !cropName && !state
        ? filterAndEnrichBaseline(cropName, state)
        : [];

    } catch (err) {
      console.warn("Market Service exception:", err);
      return allowBaselineFallback ? filterAndEnrichBaseline(cropName, state) : [];
    }
  },

  /**
   * Get specific Sell / Hold advice for a given crop and market price
   */
  getCropAdvice: (crop, currentPrice, previousPrice, minPrice, maxPrice) => {
    const trend = calculateTrend(currentPrice, previousPrice);
    return generateSellHoldAdvice(crop, currentPrice, previousPrice, trend, minPrice, maxPrice);
  }
};

function filterAndEnrichBaseline(cropName, state) {
  let list = [...BASELINE_MARKET_PRICES];
  if (cropName && cropName.trim()) {
    list = list.filter(p => p.crop_name.toLowerCase().includes(cropName.toLowerCase()));
  }
  if (state && state.trim()) {
    list = list.filter(p => p.state.toLowerCase().includes(state.toLowerCase()));
  }
  return list.map(item => enrichMarketItem(item));
}
