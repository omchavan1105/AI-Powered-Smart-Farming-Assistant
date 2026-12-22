import test from 'node:test';
import assert from 'node:assert/strict';
import { enrichMarketItem, calculateTrend, generateSellHoldAdvice } from '../src/services/marketAnalytics.js';

test('enrichMarketItem preserves AGMARKNET live source, district, variety, date, and quintal units', () => {
  const enriched = enrichMarketItem({
    id: 'agm-1',
    crop_name: 'Onion',
    variety: 'Red',
    market_name: 'Lasalgaon APMC',
    district: 'Nashik',
    state: 'Maharashtra',
    min_price: 2100,
    max_price: 2600,
    modal_price: 2450,
    recorded_date: '2026-12-22',
    unit: '₹/Quintal',
    source: 'AGMARKNET (data.gov.in Live API)',
    isLive: true,
    isDatabaseSnapshot: false,
    isDemo: false
  });

  assert.equal(enriched.isLive, true);
  assert.equal(enriched.isDatabaseSnapshot, false);
  assert.equal(enriched.district, 'Nashik');
  assert.equal(enriched.variety, 'Red');
  assert.equal(enriched.unit, '₹/Quintal');
  assert.equal(enriched.recordedDate, '2026-12-22');
  assert.equal(enriched.source, 'AGMARKNET (data.gov.in Live API)');
  assert.equal(enriched.trend, 'up');
});

test('enrichMarketItem clearly marks cached Supabase database snapshots as non-live', () => {
  const cached = enrichMarketItem({
    id: 'db-1',
    crop_name: 'Soybean',
    market_name: 'Latur',
    state: 'Maharashtra',
    min_price: 4100,
    max_price: 4300,
    modal_price: 4200,
    recorded_date: '2026-08-11',
    isDatabaseSnapshot: true,
    isLive: false,
    isDemo: false
  });

  assert.equal(cached.isLive, false);
  assert.equal(cached.isDatabaseSnapshot, true);
  assert.equal(cached.source, 'Supabase APMC Database');
});
