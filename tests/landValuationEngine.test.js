import test from 'node:test';
import assert from 'node:assert/strict';
import { convertLandArea, calculateLandValuation } from '../src/services/landValuationEngine.js';

test('convertLandArea accurately converts hectares to acres and gunthas', () => {
  const res = convertLandArea(1.0, 0.2);
  assert.equal(res.cultivableHa, 1.0);
  assert.equal(res.potKharabHa, 0.2);
  assert.equal(res.totalHa, 1.2);
  assert.equal(res.cultivableAcres, 2.471);
  assert.equal(res.cultivableGuntha, 98.8);
});

test('calculateLandValuation handles zero or negative cultivable area honestly', () => {
  const res = calculateLandValuation({ cultivableAreaHa: 0, potKharabHa: 0.5 });
  assert.equal(res.hasValidArea, false);
  assert.equal(res.estimatedValueInr, null);
});

test('calculateLandValuation uses farmer-entered rate cleanly when supplied', () => {
  const res = calculateLandValuation({
    cultivableAreaHa: 1.0,
    potKharabHa: 0,
    landType: 'Irrigated (Bagayat)',
    soilType: 'Red Soil', // multiplier 1.00
    roadAccess: 'village_track', // multiplier 1.00
    customRatePerAcreInr: 1000000
  });

  assert.equal(res.hasValidArea, true);
  assert.equal(res.isBenchmarkEstimate, false);
  assert.equal(res.ratePerAcreInr, 1000000);
  assert.equal(res.estimatedValueInr, 2471000);
});

test('calculateLandValuation flags regional benchmark estimates clearly', () => {
  const res = calculateLandValuation({
    cultivableAreaHa: 2.0,
    landType: 'Dryland (Jirayat)',
    soilType: 'Black Soil',
    roadAccess: 'paved_road'
  });

  assert.equal(res.hasValidArea, true);
  assert.equal(res.isBenchmarkEstimate, true);
  assert.ok(res.valuationBasis.includes('Benchmark'));
  assert.ok(res.rangeMinInr < res.estimatedValueInr);
  assert.ok(res.estimatedValueInr < res.rangeMaxInr);
});
