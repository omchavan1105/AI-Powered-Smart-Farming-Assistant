import { serve } from "https://deno.land/std@0.168.0/http/server.ts"
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS',
}

const AGMARKNET_RESOURCE_ID = '9ef84268-d588-465a-a308-a864a43d0070'
const AGMARKNET_API_BASE = `https://api.data.gov.in/resource/${AGMARKNET_RESOURCE_ID}`
const SOURCE_LABEL = 'AGMARKNET / data.gov.in'
const SYNC_COOLDOWN_MS = 6 * 60 * 60 * 1000 // 6 hours
const PAGE_SIZE = 500
const MAX_PAGES = 4

function jsonResponse(payload: Record<string, unknown>, status = 200) {
  return new Response(JSON.stringify(payload), {
    headers: { ...corsHeaders, 'Content-Type': 'application/json' },
    status,
  })
}

export function parseArrivalDateToISO(rawDate: unknown): string | null {
  if (typeof rawDate !== 'string') return null
  const trimmed = rawDate.trim()
  if (!trimmed) return null

  // ISO YYYY-MM-DD
  let match = /^(\d{4})-(\d{2})-(\d{2})$/.exec(trimmed)
  if (match) {
    const [, yStr, mStr, dStr] = match
    const y = Number(yStr)
    const m = Number(mStr)
    const d = Number(dStr)
    const dt = new Date(Date.UTC(y, m - 1, d))
    if (dt.getUTCFullYear() === y && dt.getUTCMonth() === m - 1 && dt.getUTCDate() === d) {
      return `${yStr}-${mStr}-${dStr}`
    }
    return null
  }

  // AGMARKNET DD/MM/YYYY or DD-MM-YYYY
  match = /^(\d{1,2})[\/-](\d{1,2})[\/-](\d{4})$/.exec(trimmed)
  if (match) {
    const d = Number(match[1])
    const m = Number(match[2])
    const y = Number(match[3])
    const dt = new Date(Date.UTC(y, m - 1, d))
    if (dt.getUTCFullYear() === y && dt.getUTCMonth() === m - 1 && dt.getUTCDate() === d) {
      return `${String(y).padStart(4, '0')}-${String(m).padStart(2, '0')}-${String(d).padStart(2, '0')}`
    }
  }

  return null
}

function parseNonNegativeNumber(val: unknown): number | null {
  if (typeof val === 'number') {
    return Number.isFinite(val) && val >= 0 ? val : null
  }
  if (typeof val === 'string') {
    const cleaned = val.replace(/,/g, '').trim()
    if (!cleaned) return null
    const parsed = Number(cleaned)
    return Number.isFinite(parsed) && parsed >= 0 ? parsed : null
  }
  return null
}

function cleanText(val: unknown, fallback = ''): string {
  if (typeof val !== 'string') return fallback
  const trimmed = val.trim().replace(/\s+/g, ' ')
  return trimmed || fallback
}

interface NormalizedPriceRecord {
  state: string
  district: string
  market: string
  commodity: string
  variety: string
  grade: string
  arrival_date: string
  min_price: number
  max_price: number
  modal_price: number
  price_unit: string
  source: string
  resource_id: string
  fetched_at: string
}

export function normalizeAgmarknetRecord(
  raw: Record<string, unknown>,
  fetchedAtIso: string
): NormalizedPriceRecord | null {
  const state = cleanText(raw.state)
  const district = cleanText(raw.district)
  const market = cleanText(raw.market)
  const commodity = cleanText(raw.commodity)
  const variety = cleanText(raw.variety, 'FAQ')
  const grade = cleanText(raw.grade, 'FAQ')
  const arrivalDate = parseArrivalDateToISO(raw.arrival_date)

  const minPrice = parseNonNegativeNumber(raw.min_price)
  const maxPrice = parseNonNegativeNumber(raw.max_price)
  const modalPrice = parseNonNegativeNumber(raw.modal_price)

  if (!state || !district || !market || !commodity || !arrivalDate) {
    return null
  }
  if (minPrice === null || maxPrice === null || modalPrice === null) {
    return null
  }
  if (maxPrice < minPrice) {
    return null
  }

  return {
    state,
    district,
    market,
    commodity,
    variety,
    grade,
    arrival_date: arrivalDate,
    min_price: minPrice,
    max_price: maxPrice,
    modal_price: modalPrice,
    price_unit: '₹/Quintal',
    source: SOURCE_LABEL,
    resource_id: AGMARKNET_RESOURCE_ID,
    fetched_at: fetchedAtIso,
  }
}

function deduplicateBatch(rows: NormalizedPriceRecord[]): NormalizedPriceRecord[] {
  const seen = new Map<string, NormalizedPriceRecord>()
  for (const row of rows) {
    const key = [
      row.state,
      row.district,
      row.market,
      row.commodity,
      row.variety,
      row.grade,
      row.arrival_date,
      row.price_unit,
    ].join('|')
    seen.set(key, row)
  }
  return Array.from(seen.values())
}

async function fetchAgmarknetPage(
  apiKey: string,
  offset: number,
  limit: number,
  filters: { state?: string; district?: string; market?: string; commodity?: string }
) {
  const url = new URL(AGMARKNET_API_BASE)
  url.searchParams.set('api-key', apiKey)
  url.searchParams.set('format', 'json')
  url.searchParams.set('limit', String(limit))
  url.searchParams.set('offset', String(offset))

  if (filters.state) url.searchParams.set('filters[state]', filters.state)
  if (filters.district) url.searchParams.set('filters[district]', filters.district)
  if (filters.market) url.searchParams.set('filters[market]', filters.market)
  if (filters.commodity) url.searchParams.set('filters[commodity]', filters.commodity)

  const controller = new AbortController()
  const timeoutId = setTimeout(() => controller.abort(), 15000)

  try {
    const res = await fetch(url.toString(), {
      method: 'GET',
      headers: { Accept: 'application/json' },
      signal: controller.signal,
    })

    if (res.status === 429) {
      return { ok: false as const, status: 429, error: 'data.gov.in API rate limit exceeded (HTTP 429).' }
    }
    if (res.status === 401 || res.status === 403) {
      return { ok: false as const, status: res.status, error: `data.gov.in API authentication failed (HTTP ${res.status}). Verify DATA_GOV_IN_API_KEY.` }
    }
    if (!res.ok) {
      const txt = await res.text()
      return { ok: false as const, status: res.status, error: `data.gov.in returned HTTP ${res.status}: ${txt.slice(0, 180)}` }
    }

    const payload = await res.json()
    if (!payload || !Array.isArray(payload.records)) {
      return { ok: false as const, status: 502, error: 'Unexpected response format from data.gov.in (missing records array).' }
    }

    return {
      ok: true as const,
      records: payload.records as Record<string, unknown>[],
      total: typeof payload.total === 'number' ? payload.total : Number(payload.total || 0),
    }
  } catch (err: any) {
    const msg = err?.name === 'AbortError'
      ? 'data.gov.in API request timed out after 15 seconds.'
      : (err?.message || 'Network error while reaching data.gov.in.')
    return { ok: false as const, status: 504, error: msg }
  } finally {
    clearTimeout(timeoutId)
  }
}

serve(async (req) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  try {
    const supabaseUrl = Deno.env.get('SUPABASE_URL') ?? ''
    const supabaseAnonKey = Deno.env.get('SUPABASE_ANON_KEY') ?? ''
    const supabaseServiceRoleKey = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY') ?? ''

    if (!supabaseUrl || !supabaseAnonKey || !supabaseServiceRoleKey) {
      return jsonResponse({ error: 'Supabase environment variables are incomplete.' }, 500)
    }

    const authHeader = req.headers.get('Authorization')
    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      return jsonResponse({ error: 'Missing Authorization header.' }, 401)
    }

    const token = authHeader.slice('Bearer '.length).trim()
    let isAuthorized = false

    if (token && token === supabaseServiceRoleKey) {
      isAuthorized = true
    } else {
      const userClient = createClient(supabaseUrl, supabaseAnonKey, {
        global: { headers: { Authorization: authHeader } },
      })
      const { data: userData, error: authError } = await userClient.auth.getUser()
      if (!authError && userData?.user) {
        isAuthorized = true
      }
    }

    if (!isAuthorized) {
      return jsonResponse({ error: 'Unauthorized: invalid or expired session token.' }, 401)
    }

    const body = await req.json().catch(() => ({}))
    const action = body?.action === 'sync' ? 'sync' : 'query'
    const forceRefresh = Boolean(body?.forceRefresh)
    const syncIfStale = Boolean(body?.syncIfStale)
    const filters = {
      state: cleanText(body?.state),
      district: cleanText(body?.district),
      market: cleanText(body?.market),
      commodity: cleanText(body?.commodity),
    }

    const adminClient = createClient(supabaseUrl, supabaseServiceRoleKey)

    // Read current sync status
    const { data: currentSyncRow } = await adminClient
      .from('market_sync_status')
      .select('*')
      .eq('id', 'agmarknet_daily')
      .maybeSingle()

    const nowMs = Date.now()
    const lastSuccessMs = currentSyncRow?.last_successful_at
      ? new Date(currentSyncRow.last_successful_at).getTime()
      : 0
    const isWithinCooldown = lastSuccessMs > 0 && (nowMs - lastSuccessMs) < SYNC_COOLDOWN_MS

    const shouldAttemptSync =
      action === 'sync'
        ? (forceRefresh || !isWithinCooldown)
        : (syncIfStale && !isWithinCooldown)

    let syncResult: Record<string, unknown> = {
      attempted: false,
      synced: false,
      reason: isWithinCooldown && action === 'sync' && !forceRefresh ? 'cooldown_active' : 'not_requested',
    }

    if (shouldAttemptSync) {
      const dataGovApiKey = Deno.env.get('DATA_GOV_IN_API_KEY')?.trim()
      const attemptedAtIso = new Date().toISOString()

      if (!dataGovApiKey) {
        const missingMsg = 'DATA_GOV_IN_API_KEY is not configured in Supabase Edge Function Secrets. Existing verified records were preserved.'
        await adminClient.from('market_sync_status').upsert({
          id: 'agmarknet_daily',
          resource_id: AGMARKNET_RESOURCE_ID,
          source: SOURCE_LABEL,
          last_attempted_at: attemptedAtIso,
          last_successful_at: currentSyncRow?.last_successful_at || null,
          latest_arrival_date: currentSyncRow?.latest_arrival_date || null,
          status: 'missing_api_key',
          records_fetched: 0,
          records_upserted: 0,
          error_message: missingMsg,
          updated_at: attemptedAtIso,
        })

        if (action === 'sync') {
          return jsonResponse({
            error: missingMsg,
            code: 'MISSING_DATA_GOV_IN_API_KEY',
            syncStatus: {
              ...(currentSyncRow || {}),
              status: 'missing_api_key',
              last_attempted_at: attemptedAtIso,
              error_message: missingMsg,
            },
          }, 503)
        }

        syncResult = { attempted: true, synced: false, reason: 'missing_api_key', error: missingMsg }
      } else {
        const collectedRaw: Record<string, unknown>[] = []
        let fetchError: { status: number; message: string } | null = null

        for (let page = 0; page < MAX_PAGES; page++) {
          const offset = page * PAGE_SIZE
          const pageRes = await fetchAgmarknetPage(dataGovApiKey, offset, PAGE_SIZE, filters)
          if (!pageRes.ok) {
            fetchError = { status: pageRes.status, message: pageRes.error }
            break
          }
          collectedRaw.push(...pageRes.records)
          if (pageRes.records.length < PAGE_SIZE) {
            break
          }
        }

        if (fetchError && collectedRaw.length === 0) {
          const failStatus = fetchError.status === 429 ? 'rate_limited' : 'error'
          await adminClient.from('market_sync_status').upsert({
            id: 'agmarknet_daily',
            resource_id: AGMARKNET_RESOURCE_ID,
            source: SOURCE_LABEL,
            last_attempted_at: attemptedAtIso,
            last_successful_at: currentSyncRow?.last_successful_at || null,
            latest_arrival_date: currentSyncRow?.latest_arrival_date || null,
            status: failStatus,
            records_fetched: 0,
            records_upserted: 0,
            error_message: fetchError.message,
            updated_at: attemptedAtIso,
          })

          if (action === 'sync') {
            return jsonResponse({
              error: fetchError.message,
              code: failStatus.toUpperCase(),
              syncStatus: {
                ...(currentSyncRow || {}),
                status: failStatus,
                last_attempted_at: attemptedAtIso,
                error_message: fetchError.message,
              },
            }, fetchError.status >= 400 ? fetchError.status : 502)
          }

          syncResult = { attempted: true, synced: false, reason: failStatus, error: fetchError.message }
        } else {
          const normalized = collectedRaw
            .map((r) => normalizeAgmarknetRecord(r, attemptedAtIso))
            .filter((r): r is NormalizedPriceRecord => r !== null)

          const deduped = deduplicateBatch(normalized)

          if (deduped.length === 0) {
            // Do NOT overwrite or delete existing valid records on empty feed
            const emptyMsg = 'data.gov.in returned zero valid market records for this request. Existing stored records were preserved.'
            await adminClient.from('market_sync_status').upsert({
              id: 'agmarknet_daily',
              resource_id: AGMARKNET_RESOURCE_ID,
              source: SOURCE_LABEL,
              last_attempted_at: attemptedAtIso,
              last_successful_at: currentSyncRow?.last_successful_at || null,
              latest_arrival_date: currentSyncRow?.latest_arrival_date || null,
              status: 'empty_response',
              records_fetched: collectedRaw.length,
              records_upserted: 0,
              error_message: emptyMsg,
              updated_at: attemptedAtIso,
            })

            syncResult = {
              attempted: true,
              synced: false,
              reason: 'empty_response',
              recordsFetched: collectedRaw.length,
              recordsUpserted: 0,
              message: emptyMsg,
            }
          } else {
            // Upsert in chunks of 250
            let upsertedCount = 0
            for (let i = 0; i < deduped.length; i += 250) {
              const chunk = deduped.slice(i, i + 250)
              const { error: upsertErr } = await adminClient
                .from('market_price_history')
                .upsert(chunk, {
                  onConflict: 'state,district,market,commodity,variety,grade,arrival_date,price_unit',
                })
              if (upsertErr) {
                throw new Error(`Database upsert failed: ${upsertErr.message}`)
              }
              upsertedCount += chunk.length
            }

            const { data: latestRow } = await adminClient
              .from('market_price_history')
              .select('arrival_date')
              .order('arrival_date', { ascending: false })
              .limit(1)
              .maybeSingle()

            const latestArrivalDate = latestRow?.arrival_date || deduped[0].arrival_date

            await adminClient.from('market_sync_status').upsert({
              id: 'agmarknet_daily',
              resource_id: AGMARKNET_RESOURCE_ID,
              source: SOURCE_LABEL,
              last_attempted_at: attemptedAtIso,
              last_successful_at: attemptedAtIso,
              latest_arrival_date: latestArrivalDate,
              status: fetchError ? 'partial_success' : 'success',
              records_fetched: collectedRaw.length,
              records_upserted: upsertedCount,
              error_message: fetchError ? fetchError.message : null,
              updated_at: attemptedAtIso,
            })

            syncResult = {
              attempted: true,
              synced: true,
              recordsFetched: collectedRaw.length,
              recordsUpserted: upsertedCount,
              latestArrivalDate,
              warning: fetchError ? fetchError.message : null,
            }
          }
        }
      }
    }

    // Query normalized market history
    const limit = Math.min(Math.max(Number(body?.limit) || 250, 1), 1000)
    let dbQuery = adminClient
      .from('market_price_history')
      .select('*')
      .order('arrival_date', { ascending: false })
      .order('commodity', { ascending: true })
      .limit(limit)

    if (filters.state) dbQuery = dbQuery.ilike('state', filters.state)
    if (filters.district) dbQuery = dbQuery.ilike('district', filters.district)
    if (filters.market) dbQuery = dbQuery.ilike('market', filters.market)
    if (filters.commodity) dbQuery = dbQuery.ilike('commodity', `%${filters.commodity}%`)

    const [{ data: records, error: queryErr }, { data: latestSyncStatus }] = await Promise.all([
      dbQuery,
      adminClient.from('market_sync_status').select('*').eq('id', 'agmarknet_daily').maybeSingle(),
    ])

    if (queryErr) {
      throw new Error(`Failed to query market_price_history: ${queryErr.message}`)
    }

    return jsonResponse({
      records: records || [],
      syncStatus: latestSyncStatus || currentSyncRow || null,
      syncResult,
      source: SOURCE_LABEL,
      resourceId: AGMARKNET_RESOURCE_ID,
    })
  } catch (error: any) {
    console.error('get_market_prices error:', error)
    return jsonResponse({ error: error?.message || 'Internal error in get_market_prices' }, 500)
  }
})
