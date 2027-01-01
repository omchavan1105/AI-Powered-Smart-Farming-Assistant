import { ALL_INDIA_GOVERNMENT_SCHEMES } from '../data/allIndiaSchemesCatalog.js';

export function normalizeSchemeCanonicalKey(scheme) {
  const name = String(scheme?.name || scheme?.scheme_name || '').toLowerCase().trim();
  if (!name) return '';
  if (name.includes('pm-kisan') || name.includes('kisan samman nidhi')) return 'pm-kisan';
  if (name.includes('fasal bima') || name.includes('pmfby')) return 'pmfby';
  if (name.includes('kisan credit card') || name.includes('(kcc)')) return 'kcc';
  if (name.includes('soil health card')) return 'soil-health-card';
  if (name.includes('pmksy') || name.includes('per drop more crop')) return 'pmksy-pdmc';
  if (name.includes('pm-kusum') || name.includes('solar agricultural pump')) return 'pm-kusum';
  if (name.includes('smam') || name.includes('agricultural mechanization')) return 'smam';
  if (name.includes('pkvy') || name.includes('paramparagat krishi')) return 'pkvy';
  if (name.includes('agriculture infrastructure fund') || name.includes('(aif)')) return 'aif';
  if (name.includes('e-nam') || name.includes('national agriculture market')) return 'enam';
  if (name.includes('maandhan') || name.includes('pm-kmy')) return 'pm-kmy';
  if (name.includes('namo shetkari')) return 'mh-namo-shetkari';
  if (name.includes('mahadbt')) return 'mh-mahadbt';
  if (name.includes('i-khedut') || name.includes('ikhedut')) return 'gj-ikhedut';
  if (name.includes('rajkisan')) return 'rj-rajkisan';
  if (name.includes('meri fasal') || name.includes('bhavantar')) return 'hr-mfmb-bhavantar';
  if (name.includes('kalia') || name.includes('krushak')) return 'od-krushak-kalia';
  if (name.includes('krishak bandhu')) return 'wb-krishak-bandhu';
  return name.replace(/[^a-z0-9]+/g, '-').replace(/^-|-$/g, '');
}

/**
 * Merges live API schemes, verified catalog baseline, and Supabase DB rows cleanly
 * so legacy sparse DB rows never hide the full All-India & State schemes list.
 */
export function mergeAndDeduplicateSchemes({
  liveSchemes = [],
  dbSchemes = [],
  baselineSchemes = ALL_INDIA_GOVERNMENT_SCHEMES,
} = {}) {
  const map = new Map();

  for (const item of baselineSchemes || []) {
    const key = normalizeSchemeCanonicalKey(item) || item.id;
    map.set(key, {
      ...item,
      source: item.source || 'Verified Official Govt Portal',
      isLiveApi: false,
    });
  }

  for (const dbItem of dbSchemes || []) {
    const normalizedDb = {
      id: dbItem.id,
      name: dbItem.name || dbItem.scheme_name,
      category: dbItem.category && dbItem.category !== 'General Agriculture' ? dbItem.category : null,
      state: dbItem.state || 'All India',
      schemeLevel:
        dbItem.schemeLevel ||
        dbItem.scheme_level ||
        (dbItem.state && dbItem.state !== 'All India' ? 'State' : 'Central'),
      ministry: dbItem.ministry || null,
      description: dbItem.description || '',
      eligibility: dbItem.eligibility || '',
      benefits: dbItem.benefits || '',
      link: dbItem.link || dbItem.application_link || 'https://www.myscheme.gov.in/',
      source: dbItem.source || 'Supabase Official DB',
      isLiveApi: false,
    };

    const key = normalizeSchemeCanonicalKey(normalizedDb) || normalizedDb.id;
    const existing = map.get(key);
    if (existing) {
      map.set(key, {
        ...existing,
        id: normalizedDb.id || existing.id,
        category: normalizedDb.category || existing.category || 'Direct Income Support',
        ministry: normalizedDb.ministry || existing.ministry,
        description:
          normalizedDb.description && normalizedDb.description.length > (existing.description || '').length
            ? normalizedDb.description
            : existing.description,
        eligibility:
          normalizedDb.eligibility && normalizedDb.eligibility.length > (existing.eligibility || '').length
            ? normalizedDb.eligibility
            : existing.eligibility,
        benefits:
          normalizedDb.benefits && normalizedDb.benefits.length > (existing.benefits || '').length
            ? normalizedDb.benefits
            : existing.benefits,
        link: existing.link || normalizedDb.link,
        source: existing.source,
      });
    } else if (normalizedDb.name) {
      map.set(key, {
        ...normalizedDb,
        category: normalizedDb.category || 'Direct Income Support',
        ministry: normalizedDb.ministry || 'Government of India',
      });
    }
  }

  for (const liveItem of liveSchemes || []) {
    const key = normalizeSchemeCanonicalKey(liveItem) || liveItem.id;
    const existing = map.get(key);
    if (existing) {
      map.set(key, {
        ...existing,
        ...liveItem,
        category: existing.category || liveItem.category,
        eligibility:
          liveItem.eligibility && !liveItem.eligibility.startsWith('Check official')
            ? liveItem.eligibility
            : existing.eligibility,
        benefits:
          liveItem.benefits && !liveItem.benefits.startsWith('See official')
            ? liveItem.benefits
            : existing.benefits,
        isLiveApi: true,
        source: liveItem.source || 'Live Official API (myScheme.gov.in)',
      });
    } else {
      map.set(key, { ...liveItem, isLiveApi: true });
    }
  }

  return Array.from(map.values());
}

export function filterGovernmentSchemes(
  schemes = [],
  { state = 'All', category = 'All', schemeLevel = 'All', search = '' } = {}
) {
  let list = [...(schemes || [])];

  if (state && state !== 'All') {
    const stLower = state.trim().toLowerCase();
    if (stLower === 'all india') {
      list = list.filter((s) => String(s.state || '').toLowerCase() === 'all india');
    } else {
      list = list.filter((s) => {
        const sState = String(s.state || '').toLowerCase();
        return sState === 'all india' || sState.includes(stLower);
      });
    }
  }

  if (category && category !== 'All') {
    const catLower = category.trim().toLowerCase();
    list = list.filter((s) => String(s.category || '').toLowerCase().includes(catLower));
  }

  if (schemeLevel && schemeLevel !== 'All') {
    const lvlLower = schemeLevel.trim().toLowerCase();
    list = list.filter((s) => String(s.schemeLevel || '').toLowerCase() === lvlLower);
  }

  if (search && search.trim()) {
    const tokens = search
      .trim()
      .toLowerCase()
      .split(/\s+/)
      .filter(Boolean);
    if (tokens.length > 0) {
      list = list.filter((s) => {
        const haystack = `${s.name} ${s.category} ${s.state} ${s.ministry || ''} ${s.description} ${s.eligibility} ${s.benefits}`.toLowerCase();
        return tokens.every((tok) => haystack.includes(tok));
      });
    }
  }

  return list;
}
