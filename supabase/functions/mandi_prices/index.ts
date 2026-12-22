import { serve } from "https://deno.land/std@0.168.0/http/server.ts"

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
}

// Official Government of India AGMARKNET Daily Mandi Prices Dataset on data.gov.in
const AGMARKNET_RESOURCE_ID = '9ef84268-d588-465a-a308-a864a43d0070';

function normalizeArrivalDate(rawDate: string | undefined): string | null {
  if (!rawDate) return null;
  const trimmed = rawDate.trim();
  // Convert DD/MM/YYYY (data.gov.in default) -> YYYY-MM-DD
  const ddmmyyyy = trimmed.match(/^(\d{2})\/(\d{2})\/(\d{4})$/);
  if (ddmmyyyy) {
    return `${ddmmyyyy[3]}-${ddmmyyyy[2]}-${ddmmyyyy[1]}`;
  }
  return trimmed;
}

function toFilterDate(isoDate: string | undefined): string | null {
  if (!isoDate) return null;
  const trimmed = isoDate.trim();
  const yyyymmdd = trimmed.match(/^(\d{4})-(\d{2})-(\d{2})$/);
  if (yyyymmdd) {
    return `${yyyymmdd[3]}/${yyyymmdd[2]}/${yyyymmdd[1]}`;
  }
  return trimmed;
}

serve(async (req) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  try {
    const body = req.method === 'POST' ? await req.json().catch(() => ({})) : {};
    const {
      crop = '',
      state = '',
      district = '',
      market = '',
      arrivalDate = '',
      limit = 50,
      offset = 0
    } = body || {};

    const apiKey = Deno.env.get('DATA_GOV_IN_API_KEY');
    if (!apiKey) {
      return new Response(
        JSON.stringify({
          success: false,
          code: 'API_KEY_NOT_CONFIGURED',
          error: 'DATA_GOV_IN_API_KEY is not configured in Supabase Edge Function Secrets.'
        }),
        { headers: { ...corsHeaders, 'Content-Type': 'application/json' }, status: 200 }
      );
    }

    const params = new URLSearchParams({
      'api-key': apiKey,
      format: 'json',
      limit: String(Math.min(100, Math.max(1, Number(limit) || 50))),
      offset: String(Math.max(0, Number(offset) || 0)),
    });

    if (String(crop).trim()) params.set('filters[commodity]', String(crop).trim());
    if (String(state).trim()) params.set('filters[state]', String(state).trim());
    if (String(district).trim()) params.set('filters[district]', String(district).trim());
    if (String(market).trim()) params.set('filters[market]', String(market).trim());
    const ogdDate = toFilterDate(arrivalDate);
    if (ogdDate) params.set('filters[arrival_date]', ogdDate);

    const apiUrl = `https://api.data.gov.in/resource/${AGMARKNET_RESOURCE_ID}?${params.toString()}`;
    const controller = new AbortController();
    const timeoutId = setTimeout(() => controller.abort(), 12000);

    try {
      const resp = await fetch(apiUrl, { signal: controller.signal });
      if (!resp.ok) {
        const errText = await resp.text().catch(() => '');
        return new Response(
          JSON.stringify({
            success: false,
            code: resp.status === 401 || resp.status === 403 ? 'INVALID_API_KEY' : 'UPSTREAM_ERROR',
            error: `AGMARKNET upstream error (${resp.status})${errText ? ': ' + errText.slice(0, 120) : ''}`
          }),
          { headers: { ...corsHeaders, 'Content-Type': 'application/json' }, status: 200 }
        );
      }

      const payload = await resp.json();
      const rawRecords = Array.isArray(payload?.records) ? payload.records : [];

      const records = rawRecords.map((rec: any, idx: number) => ({
        id: `agmarknet-${idx}-${rec.market || 'mkt'}-${rec.commodity || 'crop'}-${rec.arrival_date || ''}`,
        crop_name: rec.commodity || crop || 'Unknown Crop',
        variety: rec.variety || null,
        market_name: rec.market ? `${rec.market} APMC` : 'APMC Mandi',
        district: rec.district || null,
        state: rec.state || null,
        min_price: rec.min_price !== undefined ? Number(rec.min_price) : null,
        max_price: rec.max_price !== undefined ? Number(rec.max_price) : null,
        modal_price: rec.modal_price !== undefined ? Number(rec.modal_price) : null,
        recorded_date: normalizeArrivalDate(rec.arrival_date),
        unit: '₹/Quintal',
        source: 'AGMARKNET (data.gov.in Live API)',
        isLive: true
      }));

      return new Response(
        JSON.stringify({
          success: true,
          source: 'AGMARKNET (data.gov.in Live API)',
          total: Number(payload?.total ?? records.length),
          count: records.length,
          records
        }),
        { headers: { ...corsHeaders, 'Content-Type': 'application/json' }, status: 200 }
      );
    } catch (fetchErr: any) {
      return new Response(
        JSON.stringify({
          success: false,
          code: fetchErr?.name === 'AbortError' ? 'TIMEOUT' : 'NETWORK_ERROR',
          error: fetchErr?.name === 'AbortError' ? 'AGMARKNET request timed out (12s).' : (fetchErr?.message || 'AGMARKNET fetch failed.')
        }),
        { headers: { ...corsHeaders, 'Content-Type': 'application/json' }, status: 200 }
      );
    } finally {
      clearTimeout(timeoutId);
    }
  } catch (err: any) {
    return new Response(
      JSON.stringify({ success: false, code: 'INTERNAL_ERROR', error: err?.message || 'Internal error' }),
      { headers: { ...corsHeaders, 'Content-Type': 'application/json' }, status: 200 }
    );
  }
});
