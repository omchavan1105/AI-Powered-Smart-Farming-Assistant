import { describe, it } from 'node:test';
import assert from 'node:assert/strict';
import {
  parseAgmarknetDateToISO,
  buildMarketSeriesKey,
  computeComparableHistory,
  buildMarketComparison,
  evaluateFreshness,
} from '../src/services/marketAnalytics.js';

describe('AGMARKNET Market Date & Series Normalization', () => {
  it('parses DD/MM/YYYY and YYYY-MM-DD and rejects invalid calendar dates', () => {
    assert.equal(parseAgmarknetDateToISO('19/12/2026'), '2026-12-19');
    assert.equal(parseAgmarknetDateToISO('5-1-2026'), '2026-01-05');
    assert.equal(parseAgmarknetDateToISO('2026-08-11'), '2026-08-11');
    assert.equal(parseAgmarknetDateToISO('31/02/2026'), null);
    assert.equal(parseAgmarknetDateToISO('not-a-date'), null);
  });

  it('builds consistent keys scoped by commodity, variety, market, and unit', () => {
    const k1 = buildMarketSeriesKey({
      commodity: 'Onion',
      variety: 'Red',
      market: 'Lasalgaon',
      price_unit: '₹/Quintal',
    });
    const k2 = buildMarketSeriesKey({
      commodity: ' onion ',
      variety: 'RED',
      market: 'lasalgaon',
      price_unit: '₹/Quintal',
    });
    const kDiffVariety = buildMarketSeriesKey({
      commodity: 'Onion',
      variety: 'White',
      market: 'Lasalgaon',
      price_unit: '₹/Quintal',
    });

    assert.equal(k1, k2);
    assert.notEqual(k1, kDiffVariety);
  });
});

describe('Strict Comparable Market History & Deduplication', () => {
  it('refuses percentage change when only one arrival date exists for a series', () => {
    const { latestItems, historyBySeries } = computeComparableHistory([
      {
        id: '1',
        state: 'Maharashtra',
        district: 'Pune',
        market: 'Pune APMC',
        commodity: 'Tomato',
        variety: 'Hybrid',
        arrival_date: '2026-12-19',
        min_price: 1800,
        max_price: 2600,
        modal_price: 2200,
        price_unit: '₹/Quintal',
      },
    ]);

    assert.equal(latestItems.length, 1);
    assert.equal(latestItems[0].hasComparableHistory, false);
    assert.equal(latestItems[0].previousPrice, null);
    assert.equal(latestItems[0].percentChange, null);
    assert.equal(latestItems[0].trend, 'no_history');
    assert.equal(historyBySeries[latestItems[0].seriesKey].length, 1);
  });

  it('computes accurate delta across distinct arrival dates and keeps varieties separate', () => {
    const { latestItems, historyBySeries } = computeComparableHistory([
      {
        id: 'a1',
        state: 'Maharashtra',
        district: 'Nashik',
        market: 'Lasalgaon',
        commodity: 'Onion',
        variety: 'Red',
        arrival_date: '2026-12-18',
        min_price: 1900,
        max_price: 2100,
        modal_price: 2000,
        price_unit: '₹/Quintal',
        fetched_at: '2026-12-18T10:00:00Z',
      },
      // Duplicate date with newer fetched_at overrides cleanly
      {
        id: 'a2',
        state: 'Maharashtra',
        district: 'Nashik',
        market: 'Lasalgaon',
        commodity: 'Onion',
        variety: 'Red',
        arrival_date: '2026-12-19',
        min_price: 2100,
        max_price: 2400,
        modal_price: 2300,
        price_unit: '₹/Quintal',
        fetched_at: '2026-12-19T12:00:00Z',
      },
      {
        id: 'a2-older',
        state: 'Maharashtra',
        district: 'Nashik',
        market: 'Lasalgaon',
        commodity: 'Onion',
        variety: 'Red',
        arrival_date: '2026-12-19',
        min_price: 2000,
        max_price: 2200,
        modal_price: 2100,
        price_unit: '₹/Quintal',
        fetched_at: '2026-12-19T08:00:00Z',
      },
      // Different variety must NOT cross-contaminate Red's history
      {
        id: 'b1',
        state: 'Maharashtra',
        district: 'Nashik',
        market: 'Lasalgaon',
        commodity: 'Onion',
        variety: 'Pole',
        arrival_date: '2026-12-19',
        min_price: 2500,
        max_price: 2700,
        modal_price: 2600,
        price_unit: '₹/Quintal',
      },
    ]);

    assert.equal(latestItems.length, 2);
    const red = latestItems.find((i) => i.variety === 'Red');
    const pole = latestItems.find((i) => i.variety === 'Pole');

    assert.equal(red.hasComparableHistory, true);
    assert.equal(red.previousPrice, 2000);
    assert.equal(red.currentPrice, 2300);
    assert.equal(red.absoluteChange, 300);
    assert.equal(red.percentChange, 15);
    assert.equal(red.trend, 'up');
    assert.equal(historyBySeries[red.seriesKey].length, 2);

    assert.equal(pole.hasComparableHistory, false);
    assert.equal(pole.percentChange, null);
  });
});

describe('Market Comparison & Freshness Evaluation', () => {
  it('ranks mandis by highest modal price and filters variety when requested', () => {
    const { latestItems } = computeComparableHistory([
      {
        state: 'Maharashtra',
        district: 'Latur',
        market: 'Latur APMC',
        commodity: 'Soybean',
        variety: 'Yellow',
        arrival_date: '2026-12-19',
        min_price: 4100,
        max_price: 4400,
        modal_price: 4300,
        price_unit: '₹/Quintal',
      },
      {
        state: 'Madhya Pradesh',
        district: 'Indore',
        market: 'Indore APMC',
        commodity: 'Soybean',
        variety: 'Local',
        arrival_date: '2026-12-19',
        min_price: 4200,
        max_price: 4600,
        modal_price: 4500,
        price_unit: '₹/Quintal',
      },
    ]);

    const allVar = buildMarketComparison(latestItems, 'Soybean');
    assert.equal(allVar.length, 2);
    assert.equal(allVar[0].market, 'Indore APMC');

    const onlyYellow = buildMarketComparison(latestItems, 'Soybean', 'Yellow');
    assert.equal(onlyYellow.length, 1);
    assert.equal(onlyYellow[0].market, 'Latur APMC');
  });

  it('detects outdated arrival dates relative to today', () => {
    const fresh = evaluateFreshness('2026-12-20', '2026-12-20');
    assert.equal(fresh.isToday, true);
    assert.equal(fresh.isOutdated, false);
    assert.equal(fresh.daysStale, 0);

    const stale = evaluateFreshness('2026-12-18', '2026-12-20');
    assert.equal(stale.isToday, false);
    assert.equal(stale.isOutdated, true);
    assert.equal(stale.daysStale, 2);
  });
});
