import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import {
  ALL_INDIA_GOVERNMENT_SCHEMES,
  ALL_INDIAN_STATES_AND_UTS,
  SCHEME_CATEGORIES,
} from '../src/data/allIndiaSchemesCatalog.js';
import {
  mergeAndDeduplicateSchemes,
  filterGovernmentSchemes,
} from '../src/services/schemeHelper.js';
import { en } from '../src/locales/en.js';
import { hi } from '../src/locales/hi.js';
import { mr } from '../src/locales/mr.js';

test('All-India schemes catalog covers 30+ verified Central & Multi-State schemes with valid HTTPS govt portals', () => {
  assert.ok(ALL_INDIA_GOVERNMENT_SCHEMES.length >= 30);
  assert.ok(ALL_INDIAN_STATES_AND_UTS.length >= 35);
  assert.ok(SCHEME_CATEGORIES.length >= 10);

  for (const s of ALL_INDIA_GOVERNMENT_SCHEMES) {
    assert.ok(s.id && s.name && s.state && s.category);
    assert.match(s.link, /^https:\/\/([a-z0-9-]+\.)*(gov\.in|nic\.in|myscheme\.gov\.in|maandhan\.in|mahadiscom\.in)/i);
  }
});

test('mergeAndDeduplicateSchemes ensures 2 legacy DB rows never truncate the All-India schemes list', () => {
  const legacyTwoDbRows = [
    {
      id: 'db-uuid-1',
      scheme_name: 'PM-KISAN',
      description: 'Short DB text',
      eligibility: 'Small farmers',
      benefits: '₹6000/year',
      application_link: 'https://pmkisan.gov.in/',
      state: 'All India',
    },
    {
      id: 'db-uuid-2',
      scheme_name: 'Pradhan Mantri Fasal Bima Yojana',
      description: 'Short PMFBY DB text',
      eligibility: 'All farmers',
      benefits: 'Insurance',
      application_link: 'https://pmfby.gov.in/',
      state: 'All India',
    },
  ];

  const merged = mergeAndDeduplicateSchemes({
    liveSchemes: [],
    dbSchemes: legacyTwoDbRows,
    baselineSchemes: ALL_INDIA_GOVERNMENT_SCHEMES,
  });

  // Must keep full All-India catalog AND preserve DB UUIDs without creating duplicate PM-KISAN/PMFBY entries
  assert.equal(merged.length, ALL_INDIA_GOVERNMENT_SCHEMES.length);
  const pmKisan = merged.find((s) => s.name.includes('PM-KISAN'));
  assert.equal(pmKisan.id, 'db-uuid-1');
  assert.equal(merged.filter((s) => /pm-kisan|kisan samman/i.test(s.name)).length, 1);
});

test('filterGovernmentSchemes returns All India Central schemes + matching State schemes cleanly', () => {
  const merged = mergeAndDeduplicateSchemes();
  const maharashtraAll = filterGovernmentSchemes(merged, { state: 'Maharashtra' });
  assert.ok(maharashtraAll.some((s) => s.state === 'All India'));
  assert.ok(maharashtraAll.some((s) => s.state === 'Maharashtra' && /Namo Shetkari/i.test(s.name)));
  assert.ok(!maharashtraAll.some((s) => s.state === 'West Bengal'));

  const odishaOnlyState = filterGovernmentSchemes(merged, { state: 'Odisha', schemeLevel: 'State' });
  assert.equal(odishaOnlyState.length, 1);
  assert.match(odishaOnlyState[0].name, /KALIA|CM-KISAN/);

  const solarSearch = filterGovernmentSchemes(merged, { search: 'solar pump' });
  assert.ok(solarSearch.some((s) => /PM-KUSUM/i.test(s.name)));
});

test('EN, HI, and MR locales define every new All-India scheme UI key and Edge Function stays secret-safe', () => {
  const schemeKeys = Object.keys(en).filter((k) => k.startsWith('scheme.'));
  assert.ok(schemeKeys.length >= 16);
  for (const key of schemeKeys) {
    assert.ok(hi[key], `Missing Hindi key: ${key}`);
    assert.ok(mr[key], `Missing Marathi key: ${key}`);
  }

  const edgeSrc = fs.readFileSync(new URL('../supabase/functions/get_government_schemes/index.ts', import.meta.url), 'utf8');
  assert.ok(edgeSrc.includes("Deno.env.get('MYSCHEME_API_KEY')"));
  assert.ok(edgeSrc.includes('api.myscheme.gov.in/search/v4/schemes'));
  assert.ok(edgeSrc.includes('data.gov.in/backend/dmspublic/v1/resources'));
  assert.ok(!edgeSrc.includes('VITE_'));
});
