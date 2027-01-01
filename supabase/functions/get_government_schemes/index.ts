import { serve } from "https://deno.land/std@0.168.0/http/server.ts"
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS',
}

const MYSCHEME_SEARCH_URL = 'https://api.myscheme.gov.in/search/v4/schemes'
const OGD_PUBLIC_RESOURCES_URL = 'https://www.data.gov.in/backend/dmspublic/v1/resources'
const API_TIMEOUT_MS = 12000

function jsonResponse(payload: Record<string, unknown>, status = 200) {
  return new Response(JSON.stringify(payload), {
    headers: { ...corsHeaders, 'Content-Type': 'application/json' },
    status,
  })
}

async function fetchLiveMyScheme(params: {
  apiKey: string
  state: string
  search: string
  from: number
  size: number
}) {
  const filters: Array<Record<string, string>> = [
    { identifier: 'schemeCategory', value: 'Agriculture,Rural & Environment' },
  ]
  if (params.state && params.state !== 'All' && params.state !== 'All India') {
    filters.push({ identifier: 'beneficiaryState', value: params.state })
  }

  const url = new URL(MYSCHEME_SEARCH_URL)
  url.searchParams.set('lang', 'en')
  url.searchParams.set('q', JSON.stringify(filters))
  url.searchParams.set('keyword', params.search || '')
  url.searchParams.set('sort', '')
  url.searchParams.set('from', String(Math.max(0, params.from)))
  url.searchParams.set('size', String(Math.min(50, Math.max(10, params.size))))

  const controller = new AbortController()
  const timeoutHandle = setTimeout(() => controller.abort(), API_TIMEOUT_MS)
  try {
    const res = await fetch(url.toString(), {
      method: 'GET',
      headers: {
        'x-api-key': params.apiKey,
        'Accept': 'application/json',
        'Origin': 'https://www.myscheme.gov.in',
      },
      signal: controller.signal,
    })

    const parsed = await res.json().catch(() => null)
    if (!res.ok) {
      return {
        ok: false,
        status: res.status,
        error: parsed?.message || `myScheme API returned HTTP ${res.status}`,
        items: [],
      }
    }

    const rawHits =
      parsed?.data?.hits?.items ||
      parsed?.data?.hits ||
      parsed?.hits?.items ||
      parsed?.data ||
      []

    const normalized = (Array.isArray(rawHits) ? rawHits : []).map((hit: any, idx: number) => {
      const f = hit?.fields || hit?._source || hit || {}
      const slug = f.slug || hit?.slug || ''
      const name = f.schemeName || f.schemeShortTitle || f.title || 'Government Agriculture Scheme'
      const stateList = Array.isArray(f.beneficiaryState)
        ? f.beneficiaryState.filter(Boolean)
        : typeof f.beneficiaryState === 'string' && f.beneficiaryState
        ? [f.beneficiaryState]
        : []
      const level = f.level || (stateList.length > 0 && !stateList.includes('All') ? 'State' : 'Central')
      const stateLabel =
        stateList.length === 0 || stateList.includes('All')
          ? 'All India'
          : stateList.join(', ')

      return {
        id: hit?.id || slug || `myscheme-${idx}`,
        name,
        category: Array.isArray(f.schemeCategory)
          ? f.schemeCategory[0]
          : f.schemeCategory || 'Agriculture, Rural & Environment',
        state: stateLabel,
        schemeLevel: /state/i.test(String(level)) ? 'State' : 'Central',
        ministry: f.nodalMinistryName || f.nodalDepartmentName || 'Government of India',
        description: f.briefDescription || f.description || '',
        eligibility: Array.isArray(f.tags) ? `Target tags: ${f.tags.join(', ')}` : 'Check official portal eligibility criteria.',
        benefits: f.benefitTypes ? `Benefit type: ${f.benefitTypes}` : 'See official myScheme portal details.',
        link: slug ? `https://www.myscheme.gov.in/schemes/${encodeURIComponent(slug)}` : 'https://www.myscheme.gov.in/search?category=Agriculture%2CRural%20%26%20Environment',
        source: 'Live Official API (myScheme.gov.in)',
        isLiveApi: true,
      }
    })

    return {
      ok: true,
      status: 200,
      error: null,
      total: parsed?.data?.hits?.page?.total || normalized.length,
      items: normalized,
    }
  } catch (err: any) {
    return {
      ok: false,
      status: 502,
      error: err?.name === 'AbortError' ? 'myScheme API timed out' : (err?.message || 'Failed reaching myScheme API'),
      items: [],
    }
  } finally {
    clearTimeout(timeoutHandle)
  }
}

async function fetchLiveOgdAgriBulletins(search: string, state: string) {
  const url = new URL(OGD_PUBLIC_RESOURCES_URL)
  url.searchParams.set('filters[sector]', 'Agriculture')
  const keywordParts = [
    search && search.trim() ? search.trim() : 'scheme',
    state && state !== 'All' && state !== 'All India' ? state.trim() : '',
  ].filter(Boolean)
  if (keywordParts.length > 0) {
    url.searchParams.set('filters[title]', keywordParts.join(' '))
  }
  url.searchParams.set('limit', '6')

  const controller = new AbortController()
  const timeoutHandle = setTimeout(() => controller.abort(), 9000)
  try {
    const res = await fetch(url.toString(), {
      headers: { 'Accept': 'application/json', 'User-Agent': 'KrishiSetu/1.0' },
      signal: controller.signal,
    })
    if (!res.ok) {
      return { ok: false, error: `OGD catalog returned HTTP ${res.status}`, items: [] }
    }
    const parsed = await res.json().catch(() => null)
    const rows = Array.isArray(parsed?.data?.rows) ? parsed.data.rows : []
    const items = rows.slice(0, 6).map((row: any, idx: number) => {
      const alias = row?.node_alias?.[0] || ''
      return {
        id: row?.uuid?.[0] || `ogd-${idx}`,
        title: row?.title?.[0] || 'Agricultural Open Dataset',
        ministry: row?.cdos_state_ministry?.[0] || 'Open Government Data India',
        link: alias ? `https://www.data.gov.in${alias}` : 'https://www.data.gov.in/sector/Agriculture',
        source: 'data.gov.in (Live OGD Catalog API)',
      }
    })
    return { ok: true, total: parsed?.total || items.length, error: null, items }
  } catch (err: any) {
    return {
      ok: false,
      error: err?.name === 'AbortError' ? 'OGD catalog request timed out' : (err?.message || 'OGD request failed'),
      items: [],
    }
  } finally {
    clearTimeout(timeoutHandle)
  }
}

serve(async (req) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  try {
    let body: Record<string, unknown> = {}
    try {
      body = (await req.json()) || {}
    } catch {
      body = {}
    }

    const state = typeof body.state === 'string' ? body.state.trim() : 'All'
    const search = typeof body.search === 'string' ? body.search.trim() : ''
    const from = typeof body.from === 'number' ? body.from : 0
    const size = typeof body.size === 'number' ? body.size : 40
    const includeOgd = body.includeOgd !== false

    const supabaseClient = createClient(
      Deno.env.get('SUPABASE_URL') ?? '',
      Deno.env.get('SUPABASE_ANON_KEY') ?? ''
    )

    const mySchemeKey = Deno.env.get('MYSCHEME_API_KEY')?.trim() || ''

    const [mySchemeResult, dbResult, ogdResult] = await Promise.all([
      mySchemeKey
        ? fetchLiveMyScheme({ apiKey: mySchemeKey, state, search, from, size })
        : Promise.resolve({
            ok: false,
            status: 0,
            error: 'MYSCHEME_API_KEY not configured in Supabase Secrets',
            items: [],
          }),
      supabaseClient.from('government_schemes').select('*').order('created_at', { ascending: true }),
      includeOgd ? fetchLiveOgdAgriBulletins(search, state) : Promise.resolve({ ok: false, error: null, items: [] }),
    ])

    const dbRows = (!dbResult.error && Array.isArray(dbResult.data))
      ? dbResult.data.map((s: any) => ({
          id: s.id,
          name: s.scheme_name,
          category: s.category || 'General Agriculture',
          state: s.state || 'All India',
          schemeLevel: s.scheme_level || (s.state && s.state !== 'All India' ? 'State' : 'Central'),
          ministry: s.ministry || 'Government of India',
          description: s.description || '',
          eligibility: s.eligibility || '',
          benefits: s.benefits || '',
          link: s.application_link || 'https://www.myscheme.gov.in/',
          source: s.verified_source || 'Supabase Official DB',
          isLiveApi: false,
        }))
      : []

    return jsonResponse({
      success: true,
      isLiveMySchemeApi: Boolean(mySchemeResult.ok && mySchemeResult.items.length > 0),
      mySchemeApiStatus: mySchemeResult.ok ? 'live' : mySchemeKey ? 'error' : 'key_not_configured',
      mySchemeApiMessage: mySchemeResult.error,
      liveSchemes: mySchemeResult.items,
      dbSchemes: dbRows,
      ogdStatus: ogdResult.ok ? 'live' : 'unavailable',
      ogdTotalResources: (ogdResult as any)?.total || 0,
      ogdDatasets: ogdResult.items || [],
    })
  } catch (error: any) {
    console.error('Error in get_government_schemes:', error)
    return jsonResponse(
      {
        success: false,
        error: error?.message || 'Internal error loading All-India schemes.',
      },
      500
    )
  }
})
