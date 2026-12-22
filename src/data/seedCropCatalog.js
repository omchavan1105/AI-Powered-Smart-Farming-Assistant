import { CROPS_PART_A } from './crops/cropsA.js';
import { CROPS_PART_B } from './crops/cropsB.js';
import { buildGrowingStages } from './cropStagesBuilder.js';

export const CROP_CATEGORIES = [
  { id: 'all', labels: { en: 'All Crops', mr: 'सर्व पिके', hi: 'सभी फसलें' } },
  { id: 'cereals', labels: { en: 'Cereals & Millets', mr: 'तृणधान्य व भरडधान्य', hi: 'अनाज एवं मोटे अनाज' } },
  { id: 'pulses', labels: { en: 'Pulses', mr: 'कडधान्य', hi: 'दलहन' } },
  { id: 'oilseeds', labels: { en: 'Oilseeds', mr: 'तेलबिया', hi: 'तिलहन' } },
  { id: 'cash_crops', labels: { en: 'Cash Crops', mr: 'नगदी पिके', hi: 'नकदी फसलें' } },
  { id: 'vegetables', labels: { en: 'Vegetables', mr: 'भाजीपाला', hi: 'सब्जियां' } },
  { id: 'spices', labels: { en: 'Spices & Herbs', mr: 'मसाला पिके', hi: 'मसाले एवं जड़ी-बूटियां' } },
  { id: 'fruits', labels: { en: 'Fruits', mr: 'फळपिके', hi: 'फल फसलें' } }
];

const RAW_CROPS = [...CROPS_PART_A, ...CROPS_PART_B];

export const SEED_CROP_CATALOG = RAW_CROPS.map((crop) => ({
  ...crop,
  growingStages: crop.growingStages || buildGrowingStages(crop),
  dataSource: 'ICAR / State Agricultural University Reference Catalog',
  isReferenceCatalog: true
}));

export function getCropBySlug(slug) {
  if (!slug) return null;
  const normalized = String(slug).trim().toLowerCase();
  return SEED_CROP_CATALOG.find((c) => c.slug === normalized) || null;
}

/**
 * Maps canonical crop slugs to known market_prices crop_name labels in Supabase.
 */
export const CROP_TO_MARKET_NAMES = {
  tomato: ['Tomato'],
  onion: ['Onion'],
  soybean: ['Soybean'],
  cotton: ['Cotton'],
  wheat: ['Wheat'],
  gram: ['Gram (Chana)', 'Gram', 'Chickpea'],
  rice: ['Rice (Paddy)', 'Rice', 'Paddy'],
  maize: ['Maize', 'Corn'],
  potato: ['Potato'],
  groundnut: ['Groundnut'],
  chilli: ['Chilli'],
  brinjal: ['Brinjal'],
  turmeric: ['Turmeric'],
  'pigeon-pea': ['Pigeon Pea', 'Tur', 'Arhar'],
  'green-gram': ['Green Gram', 'Moong'],
  'black-gram': ['Black Gram', 'Urad'],
  sunflower: ['Sunflower'],
  mustard: ['Mustard'],
  cabbage: ['Cabbage'],
  cauliflower: ['Cauliflower'],
  sorghum: ['Jowar', 'Sorghum'],
  'pearl-millet': ['Bajra', 'Pearl Millet'],
  sesame: ['Sesame', 'Til'],
  okra: ['Okra', 'Bhindi'],
  garlic: ['Garlic'],
  ginger: ['Ginger'],
  watermelon: ['Watermelon'],
  banana: ['Banana'],
  pomegranate: ['Pomegranate'],
  mango: ['Mango'],
  coriander: ['Coriander'],
  sugarcane: ['Sugarcane']
};
