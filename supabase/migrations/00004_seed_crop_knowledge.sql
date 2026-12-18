-- Migration: 00004_seed_crop_knowledge.sql
-- Description: Add structured crop_knowledge, crop_varieties, and crop_growing_stages tables,
-- plus district/source metadata columns on market_prices for Seed & Crop Guide.

-- 1. Extend market_prices with optional district and source metadata (non-breaking)
ALTER TABLE public.market_prices
  ADD COLUMN IF NOT EXISTS district TEXT,
  ADD COLUMN IF NOT EXISTS source TEXT;

-- 2. Crop Knowledge Encyclopedia Table
CREATE TABLE IF NOT EXISTS public.crop_knowledge (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  slug TEXT UNIQUE NOT NULL,
  name_en TEXT NOT NULL,
  name_mr TEXT NOT NULL,
  name_hi TEXT NOT NULL,
  scientific_name TEXT NOT NULL,
  category TEXT NOT NULL,
  botanical_family TEXT,
  image_url TEXT,
  seasons TEXT[] NOT NULL DEFAULT '{}',
  suitable_soil_types TEXT[] NOT NULL DEFAULT '{}',
  ph_min NUMERIC(3,1),
  ph_max NUMERIC(3,1),
  water_level TEXT,
  duration_days_min INTEGER,
  duration_days_max INTEGER,
  aliases TEXT[] NOT NULL DEFAULT '{}',
  details JSONB NOT NULL DEFAULT '{}'::jsonb,
  source_reference TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. Crop Varieties Table
CREATE TABLE IF NOT EXISTS public.crop_varieties (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  crop_id UUID REFERENCES public.crop_knowledge(id) ON DELETE CASCADE NOT NULL,
  variety_name TEXT NOT NULL,
  variety_type TEXT,
  duration_days TEXT,
  recommended_regions TEXT,
  seed_rate_note TEXT,
  indicative_seed_price_inr NUMERIC,
  pack_size TEXT,
  price_unit TEXT,
  price_source TEXT,
  traits JSONB NOT NULL DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE (crop_id, variety_name)
);

-- 4. Structured 12-Step Crop Growing Stages Table
CREATE TABLE IF NOT EXISTS public.crop_growing_stages (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  crop_id UUID REFERENCES public.crop_knowledge(id) ON DELETE CASCADE NOT NULL,
  stage_number INTEGER NOT NULL CHECK (stage_number >= 1 AND stage_number <= 12),
  stage_key TEXT NOT NULL,
  timing_label TEXT NOT NULL,
  title_en TEXT NOT NULL,
  title_mr TEXT NOT NULL,
  title_hi TEXT NOT NULL,
  description_en TEXT NOT NULL,
  description_mr TEXT NOT NULL,
  description_hi TEXT NOT NULL,
  UNIQUE (crop_id, stage_number)
);

-- 5. Indexes for fast search and filtering
CREATE INDEX IF NOT EXISTS idx_crop_knowledge_slug ON public.crop_knowledge(slug);
CREATE INDEX IF NOT EXISTS idx_crop_knowledge_category ON public.crop_knowledge(category);
CREATE INDEX IF NOT EXISTS idx_crop_knowledge_name_en ON public.crop_knowledge(LOWER(name_en));
CREATE INDEX IF NOT EXISTS idx_crop_varieties_crop_id ON public.crop_varieties(crop_id);
CREATE INDEX IF NOT EXISTS idx_crop_growing_stages_crop_id ON public.crop_growing_stages(crop_id, stage_number);

-- 6. Updated_at trigger on crop_knowledge (reuses public.handle_updated_at from 00002)
DROP TRIGGER IF EXISTS set_crop_knowledge_updated_at ON public.crop_knowledge;
CREATE TRIGGER set_crop_knowledge_updated_at
BEFORE UPDATE ON public.crop_knowledge
FOR EACH ROW
EXECUTE FUNCTION public.handle_updated_at();

-- 7. Enable Row Level Security (public read-only knowledge base)
ALTER TABLE public.crop_knowledge ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.crop_varieties ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.crop_growing_stages ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Public can read crop knowledge" ON public.crop_knowledge;
CREATE POLICY "Public can read crop knowledge"
ON public.crop_knowledge FOR SELECT USING (true);

DROP POLICY IF EXISTS "Public can read crop varieties" ON public.crop_varieties;
CREATE POLICY "Public can read crop varieties"
ON public.crop_varieties FOR SELECT USING (true);

DROP POLICY IF EXISTS "Public can read crop growing stages" ON public.crop_growing_stages;
CREATE POLICY "Public can read crop growing stages"
ON public.crop_growing_stages FOR SELECT USING (true);
