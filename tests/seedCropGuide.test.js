import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';

import { SEED_CROP_CATALOG, getCropBySlug } from '../src/data/seedCropCatalog.js';
import {
  searchSeedCrops,
  evaluateCropSuitability,
  buildCropComparison
} from '../src/services/seedCropEngine.js';
import { en } from '../src/locales/en.js';
import { hi } from '../src/locales/hi.js';
import { mr } from '../src/locales/mr.js';

test('SEED_CROP_CATALOG contains >= 30 Indian crops including all 20 core examples and 12 stages each', () => {
  assert.ok(SEED_CROP_CATALOG.length >= 30, `Expected >= 30 crops, got ${SEED_CROP_CATALOG.length}`);

  const requiredSlugs = [
    'tomato', 'onion', 'wheat', 'rice', 'cotton', 'soybean', 'maize',
    'groundnut', 'chilli', 'brinjal', 'potato', 'sugarcane', 'turmeric',
    'gram', 'pigeon-pea', 'green-gram', 'sunflower', 'mustard', 'cabbage', 'cauliflower'
  ];

  for (const slug of requiredSlugs) {
    assert.ok(getCropBySlug(slug), `Missing required crop slug: ${slug}`);
  }

  for (const crop of SEED_CROP_CATALOG) {
    assert.ok(crop.names?.en && crop.names?.mr && crop.names?.hi, `Missing multilingual names on ${crop.slug}`);
    assert.ok(crop.scientificName, `Missing scientificName on ${crop.slug}`);
    assert.ok(crop.seedInfo?.varieties?.length >= 2, `Expected >= 2 varieties on ${crop.slug}`);
    assert.equal(crop.growingStages?.length, 12, `Expected 12 growing stages on ${crop.slug}`);

    for (const st of crop.growingStages) {
      assert.ok(st.timing, `Missing timing on stage ${st.stageNumber} of ${crop.slug}`);
      assert.ok(st.title?.en && st.title?.mr && st.title?.hi, `Missing stage title translations on ${crop.slug}`);
      assert.ok(st.description?.en && st.description?.mr && st.description?.hi, `Missing stage description translations on ${crop.slug}`);
    }

    const svgPath = path.resolve('public', crop.image.replace(/^\//, ''));
    assert.ok(fs.existsSync(svgPath), `Missing SVG image asset at ${svgPath}`);
  }
});

test('searchSeedCrops supports EN, MR, HI, scientific names, varieties, and autocomplete suggestions', () => {
  const enSearch = searchSeedCrops(SEED_CROP_CATALOG, 'Tomato');
  assert.equal(enSearch.results[0].slug, 'tomato');
  assert.ok(enSearch.suggestions.length >= 1);

  const mrSearch = searchSeedCrops(SEED_CROP_CATALOG, 'कांदा');
  assert.equal(mrSearch.results[0].slug, 'onion');

  const hiSearch = searchSeedCrops(SEED_CROP_CATALOG, 'गेहूं');
  assert.equal(hiSearch.results[0].slug, 'wheat');

  const sciSearch = searchSeedCrops(SEED_CROP_CATALOG, 'Glycine max');
  assert.equal(sciSearch.results[0].slug, 'soybean');

  const varietySearch = searchSeedCrops(SEED_CROP_CATALOG, 'Bhima Super');
  assert.equal(varietySearch.results[0].slug, 'onion');
  assert.equal(varietySearch.suggestions[0].matchType, 'variety');

  const facetSearch = searchSeedCrops(SEED_CROP_CATALOG, '', { category: 'pulses', season: 'Rabi' });
  assert.ok(facetSearch.results.some((c) => c.slug === 'gram'));
  assert.ok(!facetSearch.results.some((c) => c.slug === 'wheat'));
});

test('evaluateCropSuitability produces deterministic rule-based verdicts and detects rotation/water conflicts', () => {
  const soybean = getCropBySlug('soybean');
  const banana = getCropBySlug('banana');
  const brinjal = getCropBySlug('brinjal');

  const goodProfile = {
    state: 'Maharashtra',
    district: 'Latur',
    soil_type: 'Medium Black',
    irrigation_type: 'Sprinkler',
    farm_size_acres: 5
  };

  const suitOk = evaluateCropSuitability(soybean, goodProfile, [], { ph_level: 6.5 }, 'en');
  assert.equal(suitOk.status, 'suitable');
  assert.ok(suitOk.scorePct >= 75);

  const dryProfile = {
    state: 'Rajasthan',
    soil_type: 'Sandy Soil',
    irrigation_type: 'Rainfed',
    farm_size_acres: 2
  };
  const suitBad = evaluateCropSuitability(banana, dryProfile, [], null, 'en');
  assert.equal(suitBad.status, 'not_recommended');

  const rotationCheck = evaluateCropSuitability(
    brinjal,
    { state: 'Maharashtra', soil_type: 'Medium Black', irrigation_type: 'Drip', farm_size_acres: 3 },
    [{ crop_name: 'Tomato', status: 'active' }],
    null,
    'mr'
  );
  const rotationReason = rotationCheck.reasons.find((r) => r.key === 'rotation');
  assert.equal(rotationReason?.status, 'warn');
  assert.match(rotationReason?.detail || '', /Solanaceae/);

  const emptyProfileRes = evaluateCropSuitability(soybean, null, [], null, 'en');
  assert.ok(emptyProfileRes.missingInputs.length >= 3);
});

test('buildCropComparison compares 3 crops across all 8 fields and never fabricates missing mandi prices', () => {
  const crops = [getCropBySlug('tomato'), getCropBySlug('onion'), getCropBySlug('turmeric')];
  const priceMap = {
    tomato: { modalPrice: 4500, market: 'Pune APMC', recordedDate: '2026-08-11', isDemo: false }
  };

  const cmp = buildCropComparison(crops, priceMap, 'en');
  assert.equal(cmp.crops.length, 3);
  assert.equal(cmp.rows.length, 8);

  const marketRow = cmp.rows.find((r) => r.key === 'marketPrice');
  assert.match(marketRow.values[0], /4,500/);
  assert.equal(marketRow.values[1], 'Price data currently unavailable');
  assert.equal(marketRow.values[2], 'Price data currently unavailable');
});

test('English, Hindi, and Marathi locales all define every seedGuide and sidebar.seedCropGuide key', () => {
  const seedKeys = Object.keys(en).filter((k) => k.startsWith('seedGuide.') || k === 'sidebar.seedCropGuide');
  assert.ok(seedKeys.length >= 60);

  for (const key of seedKeys) {
    assert.ok(hi[key] && hi[key].trim().length > 0, `Missing Hindi translation for ${key}`);
    assert.ok(mr[key] && mr[key].trim().length > 0, `Missing Marathi translation for ${key}`);
  }
});
