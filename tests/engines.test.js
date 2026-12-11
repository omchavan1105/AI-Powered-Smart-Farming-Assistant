import test from 'node:test';
import assert from 'node:assert/strict';
import { generateDailyFarmCopilot } from '../src/services/farmCopilotEngine.js';
import { calculateFarmHealthScore } from '../src/services/farmHealthScoreEngine.js';
import { generate7DayActionPlan } from '../src/services/actionPlanEngine.js';
import { generateFusionAdvisory } from '../src/services/fusionAdvisoryEngine.js';
import { calculateTrend, generateSellHoldAdvice } from '../src/services/marketAnalytics.js';
import treatmentOptions from '../src/data/treatmentOptions.js';

test('generateDailyFarmCopilot postpones spray when disease + high rain coexist and discloses missing soil', () => {
  const res = generateDailyFarmCopilot({
    profile: { village: 'Baramati' },
    crops: [{ crop_name: 'Tomato', season: 'Kharif' }],
    soilRecord: null,
    weatherData: { temp: 26, rainProb: 75, isDemo: false },
    recentDisease: { disease: 'Late Blight', confidence: 91, severity: 'High' }
  });

  assert.equal(res.riskLevel, 'High');
  assert.match(res.primaryAction, /Postpone spraying/i);
  assert.ok(res.missingData.includes('Soil Test Record'));
});

test('calculateFarmHealthScore refuses to invent a score when insufficient real inputs exist', () => {
  const res = calculateFarmHealthScore({
    soilRecord: null,
    recentDisease: null,
    weatherData: null,
    crops: []
  });

  assert.equal(res.hasSufficientData, false);
  assert.equal(res.score, null);
  assert.equal(res.dataCoveragePct, 0);
  assert.equal(res.rating, 'Data Unavailable');
});

test('generate7DayActionPlan never invents 28C forecast when forecast array is empty', () => {
  const plan = generate7DayActionPlan({
    cropName: 'Tomato',
    weatherForecast: [],
    soilRecord: null,
    recentDisease: null
  });

  assert.equal(plan.length, 7);
  assert.equal(plan[0].weather, null);
  assert.match(plan[0].dataSource, /Weather Forecast Unavailable/);
});

test('generateFusionAdvisory handles <60% confidence as inconclusive without advising chemical spray', () => {
  const adv = generateFusionAdvisory(
    { disease: 'Early Blight', confidence: 48, crop: 'Tomato', severity: 'Moderate', isUncertain: true },
    [{ day: 'Mon', temp: 28, rainProb: 10 }],
    null
  );

  assert.match(adv.headline, /Inconclusive/i);
  assert.match(adv.action, /KVK/i);
});

test('calculateTrend & generateSellHoldAdvice are deterministic without randomness', () => {
  const t1 = calculateTrend(4500, 4000);
  const t2 = calculateTrend(4500, 4000);
  assert.deepEqual(t1, t2);
  assert.equal(t1.direction, 'up');
  assert.equal(t1.percentChange, 12.5);

  const advice = generateSellHoldAdvice('Tomato', 4500, 4000, t1, 3800, 4600);
  assert.equal(advice.recommendation, 'Sell');
});

test('treatmentOptions contains canonical PlantVillage disease keys', () => {
  for (const key of ['Tomato___Early_Blight', 'Tomato___Late_Blight', 'Potato___Late_Blight', 'Corn___Common_Rust']) {
    assert.ok(treatmentOptions[key], `Missing treatment key: ${key}`);
    assert.ok(treatmentOptions[key].branded?.name);
    assert.ok(treatmentOptions[key].generic?.name);
    assert.ok(treatmentOptions[key].homeRemedy?.name);
  }
});
