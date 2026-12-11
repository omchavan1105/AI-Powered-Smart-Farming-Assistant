-- Migration: 00003_land_records.sql
-- Description: Add land_records table for 7/12 (Satbara) OCR extraction, valuation, and AES-256-GCM encrypted PII

CREATE TABLE IF NOT EXISTS public.land_records (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  farmer_id UUID REFERENCES public.farmer_profiles(id) ON DELETE CASCADE NOT NULL,
  district TEXT,
  taluka TEXT,
  village TEXT,
  land_type TEXT NOT NULL DEFAULT 'Dryland (Jirayat)',
  cultivable_area_ha NUMERIC DEFAULT 0,
  pot_kharab_ha NUMERIC DEFAULT 0,
  area_acres NUMERIC DEFAULT 0,
  crops_listed TEXT,
  estimated_value_inr NUMERIC,
  valuation_basis TEXT,
  encrypted_sensitive_payload JSONB,
  ocr_source TEXT DEFAULT 'manual-entry',
  ocr_confidence NUMERIC,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE public.land_records ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Users can manage own land records" ON public.land_records;
CREATE POLICY "Users can manage own land records"
ON public.land_records
FOR ALL
USING (auth.uid() = farmer_id)
WITH CHECK (auth.uid() = farmer_id);
