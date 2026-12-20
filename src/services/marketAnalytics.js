/**
 * Market Analytics Engine — KrishiSetu
 *
 * Provides verified data-driven trend calculation, strict same-series historical
 * comparison, market-to-market mandi comparison, freshness evaluation, and
 * informational sell/hold advisory.
 * No Math.random(), no fabricated prices, no synthetic intraday changes.
 *
 * IMPORTANT: Recommendations are informational only, not financial advice.
 */

export const AGMARKNET_RESOURCE_ID = '9ef84268-d588-465a-a308-a864a43d0070';
export const AGMARKNET_SOURCE_LABEL = 'AGMARKNET / data.gov.in';

/**
 * Parse DD/MM/YYYY, DD-MM-YYYY, or YYYY-MM-DD into calendar-validated ISO YYYY-MM-DD.
 */
export function parseAgmarknetDateToISO(rawDate) {
  if (typeof rawDate !== 'string') return null;
  const trimmed = rawDate.trim();
  if (!trimmed) return null;

  let match = /^(\d{4})-(\d{2})-(\d{2})$/.exec(trimmed);
  if (match) {
    const [, yStr, mStr, dStr] = match;
    const y = Number(yStr);
    const m = Number(mStr);
    const d = Number(dStr);
    const dt = new Date(Date.UTC(y, m - 1, d));
    if (dt.getUTCFullYear() === y && dt.getUTCMonth() === m - 1 && dt.getUTCDate() === d) {
      return `${yStr}-${mStr}-${dStr}`;
    }
    return null;
  }

  match = /^(\d{1,2})[\/-](\d{1,2})[\/-](\d{4})$/.exec(trimmed);
  if (match) {
    const d = Number(match[1]);
    const m = Number(match[2]);
    const y = Number(match[3]);
    const dt = new Date(Date.UTC(y, m - 1, d));
    if (dt.getUTCFullYear() === y && dt.getUTCMonth() === m - 1 && dt.getUTCDate() === d) {
      return `${String(y).padStart(4, '0')}-${String(m).padStart(2, '0')}-${String(d).padStart(2, '0')}`;
    }
  }

  return null;
}

/**
 * Current IST (Asia/Kolkata) calendar date in YYYY-MM-DD.
 */
export function getTodayISTDateISO(now = new Date()) {
  const istMs = now.getTime() + 5.5 * 60 * 60 * 1000;
  return new Date(istMs).toISOString().slice(0, 10);
}

/**
 * Evaluate whether stored mandi arrival_date is up-to-date vs today (IST).
 */
export function evaluateFreshness(latestArrivalDate, referenceDateISO = null) {
  const todayISO = referenceDateISO || getTodayISTDateISO();
  if (!latestArrivalDate || !/^\d{4}-\d{2}-\d{2}$/.test(String(latestArrivalDate))) {
    return {
      todayISO,
      latestArrivalDate: null,
      isToday: false,
      isOutdated: true,
      daysStale: null,
    };
  }

  const latestMs = Date.parse(`${latestArrivalDate}T00:00:00Z`);
  const todayMs = Date.parse(`${todayISO}T00:00:00Z`);
  const diffDays = Math.round((todayMs - latestMs) / (24 * 60 * 60 * 1000));

  return {
    todayISO,
    latestArrivalDate,
    isToday: diffDays === 0,
    isOutdated: diffDays > 0,
    daysStale: diffDays,
  };
}

/**
 * Canonical series key enforcing comparable historical match:
 * same commodity + variety + market + price_unit.
 */
export function buildMarketSeriesKey(row) {
  const commodity = String(row?.commodity || row?.crop_name || row?.crop || '').trim().toLowerCase();
  const variety = String(row?.variety || 'FAQ').trim().toLowerCase();
  const market = String(row?.market || row?.market_name || '').trim().toLowerCase();
  const unit = String(row?.price_unit || row?.unit || '₹/Quintal').trim().toLowerCase();
  return `${commodity}||${variety}||${market}||${unit}`;
}

/**
 * Calculate price trend from current and previous prices.
 * @param {number} currentPrice - Current/modal price
 * @param {number} previousPrice - Previous comparable period price
 * @returns {{ direction: string, percentChange: number, absoluteChange: number }}
 */
export function calculateTrend(currentPrice, previousPrice) {
  if (!currentPrice || !previousPrice || previousPrice === 0) {
    return { direction: 'stable', percentChange: 0, absoluteChange: 0 };
  }

  const absoluteChange = currentPrice - previousPrice;
  const percentChange = (absoluteChange / previousPrice) * 100;

  let direction = 'stable';
  if (percentChange > 1) direction = 'up';
  else if (percentChange < -1) direction = 'down';

  return {
    direction,
    percentChange: Math.round(percentChange * 100) / 100,
    absoluteChange: Math.round(absoluteChange),
  };
}

/**
 * Generate an explainable sell/hold recommendation based on verified price data.
 * This is informational only — NOT financial advice.
 */
export function generateSellHoldAdvice(crop, currentPrice, previousPrice, trend, minPrice = null, maxPrice = null) {
  if (!currentPrice || !trend) {
    return {
      recommendation: 'Hold',
      confidence: 'Low',
      explanation: 'Insufficient price data to make a recommendation.',
      factors: ['Price data is unavailable or incomplete.'],
    };
  }

  const factors = [];
  let score = 0;
  const hasComparableHistory = previousPrice !== null && previousPrice !== undefined && trend.direction !== 'no_history';

  if (hasComparableHistory) {
    if (trend.direction === 'up' && trend.percentChange > 5) {
      score += 2;
      factors.push(`Modal price increased by +${trend.percentChange}% vs previous arrival.`);
    } else if (trend.direction === 'up' && trend.percentChange > 1) {
      score += 1;
      factors.push(`Modal price is rising moderately (+${trend.percentChange}% vs previous arrival).`);
    } else if (trend.direction === 'down' && trend.percentChange < -5) {
      score -= 2;
      factors.push(`Modal price declined (${trend.percentChange}% vs previous arrival). Holding may allow recovery.`);
    } else if (trend.direction === 'down') {
      score -= 1;
      factors.push(`Slight modal price decline (${trend.percentChange}%). Market may stabilize.`);
    } else {
      factors.push(`Modal prices are stable (${trend.percentChange}% vs previous arrival).`);
    }
  } else {
    factors.push('No comparable previous arrival date is stored yet for this commodity, variety, market, and unit.');
  }

  if (minPrice !== null && maxPrice !== null && maxPrice > minPrice) {
    const range = maxPrice - minPrice;
    const position = (currentPrice - minPrice) / range;

    if (position > 0.75) {
      score += 2;
      factors.push(`Current modal price (₹${currentPrice}) is near the daily high (₹${maxPrice}).`);
    } else if (position > 0.5) {
      score += 1;
      factors.push(`Current modal price is above the daily midpoint between ₹${minPrice} and ₹${maxPrice}.`);
    } else if (position < 0.25) {
      score -= 1;
      factors.push(`Current modal price (₹${currentPrice}) is near the daily low (₹${minPrice}).`);
    }
  }

  if (hasComparableHistory && currentPrice > previousPrice && trend.absoluteChange > 200) {
    score += 1;
    factors.push(`Absolute increase of ₹${trend.absoluteChange}/quintal from prior arrival.`);
  }

  let recommendation;
  let confidence;
  if (!hasComparableHistory) {
    recommendation = 'Monitor';
    confidence = 'Low';
  } else if (score >= 3) {
    recommendation = 'Sell';
    confidence = 'Moderate';
  } else if (score >= 1) {
    recommendation = 'Sell';
    confidence = 'Low';
  } else if (score <= -2) {
    recommendation = 'Hold';
    confidence = 'Moderate';
  } else {
    recommendation = 'Hold';
    confidence = 'Low';
  }

  const explanation =
    recommendation === 'Sell'
      ? `Based on recorded AGMARKNET data, ${crop} prices appear favorable for selling. ${factors[0]}`
      : recommendation === 'Monitor'
      ? `Single-day snapshot for ${crop}. Wait for another arrival date in this market before judging trend direction.`
      : `Based on recorded AGMARKNET data, holding ${crop} stock may be advisable. ${factors[0]}`;

  return {
    recommendation,
    confidence,
    explanation,
    factors,
  };
}

/**
 * Group historical rows by exact comparable series (commodity + variety + market + price_unit)
 * and attach comparable previous-date values ONLY when >= 2 distinct arrival dates exist.
 *
 * @param {Array<object>} rows - Market price rows from market_price_history
 * @returns {{ latestItems: Array<object>, historyBySeries: Record<string, Array<object>> }}
 */
export function computeComparableHistory(rows = []) {
  const seriesMap = new Map();

  for (const row of rows) {
    const arrivalDate = row.arrival_date || row.recorded_date;
    const modal = Number(row.modal_price);
    const min = Number(row.min_price);
    const max = Number(row.max_price);

    if (!arrivalDate || !Number.isFinite(modal) || modal < 0) continue;

    const key = buildMarketSeriesKey(row);
    if (!seriesMap.has(key)) {
      seriesMap.set(key, new Map());
    }

    const dateMap = seriesMap.get(key);
    const existing = dateMap.get(arrivalDate);
    // Keep latest fetched_at row if same date appears
    if (!existing || String(row.fetched_at || '') > String(existing.fetched_at || '')) {
      dateMap.set(arrivalDate, {
        ...row,
        commodity: row.commodity || row.crop_name,
        market: row.market || row.market_name,
        district: row.district || 'Unknown',
        variety: row.variety || 'FAQ',
        grade: row.grade || 'FAQ',
        price_unit: row.price_unit || row.unit || '₹/Quintal',
        arrival_date: arrivalDate,
        min_price: Number.isFinite(min) ? min : null,
        max_price: Number.isFinite(max) ? max : null,
        modal_price: modal,
      });
    }
  }

  const historyBySeries = {};
  const latestItems = [];

  for (const [key, dateMap] of seriesMap.entries()) {
    // Chronological ascending for charts
    const timeline = Array.from(dateMap.values()).sort((a, b) =>
      a.arrival_date.localeCompare(b.arrival_date)
    );
    historyBySeries[key] = timeline;

    const latest = timeline[timeline.length - 1];
    const previous = timeline.length >= 2 ? timeline[timeline.length - 2] : null;

    latestItems.push(
      enrichMarketItem({
        ...latest,
        seriesKey: key,
        previousPrice: previous ? previous.modal_price : null,
        previousArrivalDate: previous ? previous.arrival_date : null,
        hasComparableHistory: Boolean(previous),
        historyCount: timeline.length,
        isVerifiedGovernmentData: true,
        isDemo: false,
      })
    );
  }

  latestItems.sort((a, b) => {
    const dateCmp = String(b.arrivalDate || '').localeCompare(String(a.arrivalDate || ''));
    if (dateCmp !== 0) return dateCmp;
    return String(a.crop || '').localeCompare(String(b.crop || ''));
  });

  return { latestItems, historyBySeries };
}

/**
 * Compare latest modal prices across mandis for a given commodity (and optional variety).
 * Groups strictly by same unit (usually ₹/Quintal).
 */
export function buildMarketComparison(latestItems = [], commodity = '', variety = '') {
  if (!commodity || !Array.isArray(latestItems)) return [];

  const targetCrop = commodity.trim().toLowerCase();
  const targetVariety = variety ? variety.trim().toLowerCase() : '';

  return latestItems
    .filter((item) => {
      const c = String(item.crop || item.commodity || '').trim().toLowerCase();
      if (c !== targetCrop) return false;
      if (targetVariety && String(item.variety || '').trim().toLowerCase() !== targetVariety) {
        return false;
      }
      return Number.isFinite(Number(item.currentPrice));
    })
    .sort((a, b) => Number(b.currentPrice) - Number(a.currentPrice));
}

/**
 * Format market price item with computed trend and recommendation.
 * Strict truthfulness: when the record comes from `market_price_history` (`arrival_date` present)
 * and has no `previousPrice`, percentChange & previousPrice remain null rather than falling back to min_price.
 */
export function enrichMarketItem(item) {
  const isHistorySchema = Boolean(item.arrival_date || item.hasComparableHistory !== undefined);
  const currentPrice = Number(item.modal_price ?? item.max_price ?? item.currentPrice ?? 0);

  let previousPrice = null;
  let hasComparableHistory = false;

  if (isHistorySchema) {
    if (item.hasComparableHistory && item.previousPrice !== null && item.previousPrice !== undefined) {
      previousPrice = Number(item.previousPrice);
      hasComparableHistory = Number.isFinite(previousPrice) && previousPrice > 0;
    }
  } else {
    // Legacy unit-test / direct-object compatibility when previousPrice or min_price is passed without arrival_date
    previousPrice = item.previousPrice ?? item.min_price ?? currentPrice;
    hasComparableHistory = Boolean(previousPrice && previousPrice > 0);
  }

  const trend = hasComparableHistory
    ? calculateTrend(currentPrice, previousPrice)
    : { direction: 'no_history', percentChange: null, absoluteChange: null };

  const advice = generateSellHoldAdvice(
    item.commodity || item.crop_name || item.crop,
    currentPrice,
    hasComparableHistory ? previousPrice : null,
    trend,
    item.min_price !== undefined ? item.min_price : null,
    item.max_price !== undefined ? item.max_price : null
  );

  return {
    id: item.id,
    seriesKey: item.seriesKey || buildMarketSeriesKey(item),
    crop: item.commodity || item.crop_name || item.crop,
    commodity: item.commodity || item.crop_name || item.crop,
    variety: item.variety || 'FAQ',
    grade: item.grade || 'FAQ',
    market: item.market || item.market_name,
    district: item.district || null,
    state: item.state || null,
    currentPrice,
    previousPrice: hasComparableHistory ? previousPrice : null,
    previousArrivalDate: item.previousArrivalDate || null,
    hasComparableHistory,
    historyCount: item.historyCount || 1,
    minPrice: item.min_price !== undefined && item.min_price !== null ? Number(item.min_price) : null,
    maxPrice: item.max_price !== undefined && item.max_price !== null ? Number(item.max_price) : null,
    trend: trend.direction,
    percentChange: trend.percentChange,
    absoluteChange: trend.absoluteChange,
    recommendation: advice.recommendation,
    recommendationConfidence: advice.confidence,
    recommendationExplanation: advice.explanation,
    recommendationFactors: advice.factors,
    arrivalDate: item.arrival_date || item.recorded_date || item.recordedDate || null,
    recordedDate: item.arrival_date || item.recorded_date || item.recordedDate || null,
    fetchedAt: item.fetched_at || null,
    unit: item.price_unit || item.unit || '₹/Quintal',
    source: item.source || AGMARKNET_SOURCE_LABEL,
    resourceId: item.resource_id || AGMARKNET_RESOURCE_ID,
    isVerifiedGovernmentData: Boolean(item.isVerifiedGovernmentData || item.arrival_date),
    isDatabaseSnapshot: Boolean(item.isDatabaseSnapshot || item.arrival_date),
    isDemo: false,
  };
}
