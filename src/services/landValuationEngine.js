/**
 * Deterministic 7/12 (Satbara) Land Area & Agricultural Valuation Engine — KrishiSetu
 *
 * Strictly follows Real-Data Policy:
 * - Unit conversions use exact standard revenue equivalents (1 Ha = 2.47105 Acres = 100 Aar).
 * - Never presents benchmark estimates as live government Ready Reckoner (ASR) rates.
 * - Uses farmer-entered ₹/Acre rate when supplied; otherwise computes an approximate
 *   reference range clearly flagged `isBenchmarkEstimate: true`.
 */

export const HECTARE_TO_ACRE = 2.47105;
export const ACRE_TO_GUNTHA = 40;

// Benchmark reference per-acre agricultural rates (₹ INR) for rough estimation only
const BENCHMARK_PER_ACRE_INR = {
  'Irrigated (Bagayat)': { low: 1400000, mid: 1850000, high: 2400000 },
  'Horticultural / Orchard': { low: 1800000, mid: 2300000, high: 3000000 },
  'Dryland (Jirayat)': { low: 650000, mid: 950000, high: 1350000 }
};

const SOIL_MULTIPLIERS = {
  'Black Soil': 1.08,
  'Alluvial Soil': 1.10,
  'Red Soil': 1.00,
  'Laterite Soil': 0.94,
  'Clay Soil': 0.96,
  'Sandy Soil': 0.90
};

const ACCESS_MULTIPLIERS = {
  highway: 1.20,
  paved_road: 1.08,
  village_track: 1.00,
  interior: 0.90
};

/**
 * Converts Hectares (with optional Pot-Kharab uncultivable area) into Acres and Gunthas.
 */
export function convertLandArea(cultivableHa = 0, potKharabHa = 0) {
  const cultivable = Math.max(0, Number(cultivableHa) || 0);
  const potKharab = Math.max(0, Number(potKharabHa) || 0);
  const totalHa = +(cultivable + potKharab).toFixed(4);
  const cultivableAcres = +(cultivable * HECTARE_TO_ACRE).toFixed(3);
  const totalAcres = +(totalHa * HECTARE_TO_ACRE).toFixed(3);
  const cultivableGuntha = +(cultivableAcres * ACRE_TO_GUNTHA).toFixed(1);

  return {
    cultivableHa: cultivable,
    potKharabHa: potKharab,
    totalHa,
    cultivableAcres,
    totalAcres,
    cultivableGuntha
  };
}

/**
 * Calculates deterministic land valuation from verified area & agronomic/location attributes.
 */
export function calculateLandValuation({
  cultivableAreaHa = 0,
  potKharabHa = 0,
  landType = 'Dryland (Jirayat)',
  soilType = 'Black Soil',
  roadAccess = 'village_track',
  customRatePerAcreInr = null
}) {
  const area = convertLandArea(cultivableAreaHa, potKharabHa);

  if (area.cultivableAcres <= 0) {
    return {
      hasValidArea: false,
      area,
      estimatedValueInr: null,
      rangeMinInr: null,
      rangeMaxInr: null,
      ratePerAcreInr: null,
      isBenchmarkEstimate: true,
      valuationBasis: 'Enter a cultivable area greater than 0 Ha to compute valuation.',
      factors: []
    };
  }

  const customRate = customRatePerAcreInr ? Number(customRatePerAcreInr) : 0;
  const soilFactor = SOIL_MULTIPLIERS[soilType] || 1.0;
  const accessFactor = ACCESS_MULTIPLIERS[roadAccess] || 1.0;
  const combinedMultiplier = +(soilFactor * accessFactor).toFixed(3);

  if (customRate > 0) {
    const adjustedRate = Math.round(customRate * combinedMultiplier);
    const estimatedValueInr = Math.round(area.cultivableAcres * adjustedRate);
    return {
      hasValidArea: true,
      area,
      estimatedValueInr,
      rangeMinInr: Math.round(estimatedValueInr * 0.95),
      rangeMaxInr: Math.round(estimatedValueInr * 1.05),
      ratePerAcreInr: adjustedRate,
      isBenchmarkEstimate: false,
      valuationBasis: 'Farmer-Entered Ready Reckoner / Local Rate',
      factors: [
        `Net cultivable area: ${area.cultivableAcres} Acres (${area.cultivableHa} Ha, excluding ${area.potKharabHa} Ha Pot-Kharab)`,
        `Base local rate entered: ₹${customRate.toLocaleString('en-IN')}/Acre`,
        `Soil (${soilType}) & road access factor: ${combinedMultiplier}x`
      ]
    };
  }

  const bench = BENCHMARK_PER_ACRE_INR[landType] || BENCHMARK_PER_ACRE_INR['Dryland (Jirayat)'];
  const rateMid = Math.round(bench.mid * combinedMultiplier);
  const rateLow = Math.round(bench.low * combinedMultiplier);
  const rateHigh = Math.round(bench.high * combinedMultiplier);

  return {
    hasValidArea: true,
    area,
    estimatedValueInr: Math.round(area.cultivableAcres * rateMid),
    rangeMinInr: Math.round(area.cultivableAcres * rateLow),
    rangeMaxInr: Math.round(area.cultivableAcres * rateHigh),
    ratePerAcreInr: rateMid,
    isBenchmarkEstimate: true,
    valuationBasis: 'Approximate Regional Agricultural Benchmark (Not Official IGR Ready Reckoner)',
    factors: [
      `Net cultivable area: ${area.cultivableAcres} Acres (${area.cultivableGuntha} Guntha)`,
      `Category benchmark (${landType}): ₹${rateMid.toLocaleString('en-IN')}/Acre mid-range`,
      `Soil (${soilType}) & road access adjustment: ${combinedMultiplier}x`
    ]
  };
}
