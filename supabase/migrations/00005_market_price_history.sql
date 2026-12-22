-- Real-Time Government AGMARKNET Mandi Price History & Sync Metadata
-- Source: Government of India Open Government Data (data.gov.in)
-- Resource ID: 9ef84268-d588-465a-a308-a864a43d0070

CREATE TABLE IF NOT EXISTS public.market_price_history (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  state TEXT NOT NULL,
  district TEXT NOT NULL,
  market TEXT NOT NULL,
  commodity TEXT NOT NULL,
  variety TEXT NOT NULL DEFAULT 'FAQ',
  grade TEXT NOT NULL DEFAULT 'FAQ',
  arrival_date DATE NOT NULL,
  min_price NUMERIC NOT NULL CHECK (min_price >= 0),
  max_price NUMERIC NOT NULL CHECK (max_price >= 0),
  modal_price NUMERIC NOT NULL CHECK (modal_price >= 0),
  price_unit TEXT NOT NULL DEFAULT '₹/Quintal',
  source TEXT NOT NULL DEFAULT 'AGMARKNET / data.gov.in',
  resource_id TEXT NOT NULL DEFAULT '9ef84268-d588-465a-a308-a864a43d0070',
  fetched_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  CONSTRAINT uq_market_price_history_record UNIQUE (
    state,
    district,
    market,
    commodity,
    variety,
    grade,
    arrival_date,
    price_unit
  )
);

CREATE INDEX IF NOT EXISTS idx_mph_arrival_date
  ON public.market_price_history (arrival_date DESC);

CREATE INDEX IF NOT EXISTS idx_mph_state_district_market
  ON public.market_price_history (state, district, market);

CREATE INDEX IF NOT EXISTS idx_mph_commodity_arrival
  ON public.market_price_history (commodity, arrival_date DESC);

CREATE INDEX IF NOT EXISTS idx_mph_series_lookup
  ON public.market_price_history (commodity, variety, market, price_unit, arrival_date DESC);

CREATE TABLE IF NOT EXISTS public.market_sync_status (
  id TEXT PRIMARY KEY DEFAULT 'agmarknet_daily',
  resource_id TEXT NOT NULL DEFAULT '9ef84268-d588-465a-a308-a864a43d0070',
  source TEXT NOT NULL DEFAULT 'AGMARKNET / data.gov.in',
  last_attempted_at TIMESTAMPTZ,
  last_successful_at TIMESTAMPTZ,
  latest_arrival_date DATE,
  status TEXT NOT NULL DEFAULT 'never_synced',
  records_fetched INTEGER NOT NULL DEFAULT 0,
  records_upserted INTEGER NOT NULL DEFAULT 0,
  error_message TEXT,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

INSERT INTO public.market_sync_status (id, status)
VALUES ('agmarknet_daily', 'never_synced')
ON CONFLICT (id) DO NOTHING;

ALTER TABLE public.market_price_history ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.market_sync_status ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Market price history is viewable by everyone" ON public.market_price_history;
CREATE POLICY "Market price history is viewable by everyone"
  ON public.market_price_history
  FOR SELECT
  USING (true);

DROP POLICY IF EXISTS "Market sync status is viewable by everyone" ON public.market_sync_status;
CREATE POLICY "Market sync status is viewable by everyone"
  ON public.market_sync_status
  FOR SELECT
  USING (true);

-- Enable pg_cron and pg_net if permitted, and schedule 6-hour sync helper
CREATE EXTENSION IF NOT EXISTS pg_cron WITH SCHEMA extensions;
CREATE EXTENSION IF NOT EXISTS pg_net WITH SCHEMA extensions;

CREATE OR REPLACE FUNCTION public.trigger_agmarknet_sync()
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_url TEXT := 'https://rbuunemjpktcggobyyit.supabase.co/functions/v1/get_market_prices';
  v_token TEXT;
BEGIN
  -- Read token safely from Supabase Vault when configured
  SELECT decrypted_secret INTO v_token
  FROM vault.decrypted_secrets
  WHERE name = 'agmarknet_sync_jwt'
  LIMIT 1;

  IF v_token IS NULL OR length(trim(v_token)) = 0 THEN
    -- Fallback to anon key if stored in Vault
    SELECT decrypted_secret INTO v_token
    FROM vault.decrypted_secrets
    WHERE name = 'supabase_anon_key'
    LIMIT 1;
  END IF;

  IF v_token IS NULL OR length(trim(v_token)) = 0 THEN
    RAISE NOTICE 'Skipping scheduled AGMARKNET sync: set agmarknet_sync_jwt or supabase_anon_key in Supabase Vault.';
    RETURN;
  END IF;

  PERFORM net.http_post(
    url := v_url,
    headers := jsonb_build_object(
      'Content-Type', 'application/json',
      'Authorization', 'Bearer ' || v_token,
      'apikey', v_token
    ),
    body := jsonb_build_object('action', 'sync', 'source', 'pg_cron_6h')
  );
END;
$$;

-- Schedule 6-hour automatic synchronization via pg_cron (idempotent)
DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM cron.job WHERE jobname = 'agmarknet-sync-6h') THEN
    PERFORM cron.unschedule('agmarknet-sync-6h');
  END IF;
  PERFORM cron.schedule('agmarknet-sync-6h', '0 */6 * * *', 'SELECT public.trigger_agmarknet_sync();');
END $$;
