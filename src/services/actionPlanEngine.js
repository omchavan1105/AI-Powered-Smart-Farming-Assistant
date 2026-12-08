/**
 * 7-Day Farm Action Plan Engine — KrishiSetu
 *
 * Generates an actionable, dynamic 7-day schedule for the farmer.
 * Factors:
 * - Active crop & season
 * - 7-day weather forecast (rain probabilities, temperatures)
 * - Current soil moisture & pH status
 * - Active disease or pest alerts
 */

export function generate7DayActionPlan({
  cropName = 'Tomato',
  weatherForecast = [],
  soilRecord = null,
  recentDisease = null
}) {
  const plan = [];
  const today = new Date();

  const hasLiveForecast = Array.isArray(weatherForecast) && weatherForecast.length > 0;

  for (let i = 0; i < 7; i++) {
    const targetDate = new Date(today.getTime() + i * 86400000);
    const dayName = targetDate.toLocaleDateString('en-US', { weekday: 'short' });
    const formattedDate = targetDate.toLocaleDateString('en-IN', { day: 'numeric', month: 'short' });
    const weather = hasLiveForecast ? (weatherForecast[i] || null) : null;
    const rainProb = weather?.rainProb ?? null;
    const temp = weather?.temp ?? null;

    let activity = '';
    let category = 'irrigation';
    let reason = '';
    let priority = 'Normal';

    if (i === 0) {
      // Day 1 (Today)
      if (recentDisease && !recentDisease.disease.toLowerCase().includes('healthy') && recentDisease.confidence >= 60) {
        if (rainProb !== null && rainProb > 50) {
          activity = `Inspect crop for ${recentDisease.disease} spread; hold spraying due to rain forecast.`;
          category = 'disease';
          priority = 'High';
          reason = `Active disease identified and ${rainProb}% rain chance may wash away foliar sprays.`;
        } else if (rainProb !== null) {
          activity = `Apply recommended protective spray for ${recentDisease.disease}.`;
          category = 'disease';
          priority = 'High';
          reason = `Dry forecast window (${temp}°C, ${rainProb}% rain) supports foliar spray absorption.`;
        } else {
          activity = `Apply recommended protective spray for ${recentDisease.disease} only if sky is clear.`;
          category = 'disease';
          priority = 'High';
          reason = `Active disease identified, but live weather forecast is currently unavailable — verify dry conditions locally before spraying.`;
        }
      } else if (soilRecord && parseFloat(soilRecord.moisture_level) < 35) {
        activity = `Morning irrigation for ${cropName} field.`;
        category = 'irrigation';
        priority = 'High';
        reason = `Logged soil moisture is below optimal range (${soilRecord.moisture_level}%).`;
      } else if (weather) {
        activity = `Scout field corners for early pests and monitor leaf color.`;
        category = 'scouting';
        reason = `Weather conditions (${temp}°C, ${weather.condition || 'Clear'}) allow normal field inspection.`;
      } else {
        activity = `Conduct routine morning field scouting for ${cropName}.`;
        category = 'scouting';
        reason = `Weather forecast unavailable — perform visual moisture and leaf check.`;
      }
    } else if (rainProb !== null && rainProb >= 60) {
      activity = `Check field drainage channels to prevent waterlogging; postpone pesticide sprays.`;
      category = 'weather';
      priority = 'High';
      reason = `${rainProb}% rain probability forecast for ${dayName}.`;
    } else if (temp !== null && temp >= 38) {
      activity = `Provide light evening irrigation to mitigate high thermal stress.`;
      category = 'irrigation';
      priority = 'Medium';
      reason = `High temperature (${temp}°C) expected.`;
    } else if (i === 2 || i === 5) {
      activity = `Monitor soil moisture and check nutrient uptake around root zone.`;
      category = 'nutrient';
      reason = hasLiveForecast
        ? `Mid-week crop nutrition and moisture check.`
        : `Mid-week check (weather forecast unavailable — check soil moisture manually).`;
    } else if (i === 3) {
      activity = `Weed removal and inspect lower canopy foliage for fungal spots.`;
      category = 'scouting';
      reason = `Regular preventive agronomic sanitation.`;
    } else {
      activity = `Routine morning field inspection and irrigation valve check.`;
      category = 'routine';
      reason = weather
        ? `Forecast conditions (${temp}°C, ${weather.condition || 'Clear'}) within normal range.`
        : `Weather forecast unavailable — adjust irrigation based on field moisture.`;
    }

    plan.push({
      dayIndex: i,
      dayName,
      dateFormatted: formattedDate,
      activity,
      category,
      priority,
      reason,
      weather: weather
        ? {
            temp,
            rainProb: rainProb ?? 0,
            condition: weather.condition || 'Clear',
            isDemo: Boolean(weather.isDemo)
          }
        : null,
      dataSource: weather
        ? (weather.isDemo ? 'Sample Weather Forecast' : 'Live Weather Forecast')
        : 'Crop & Soil Context (Weather Forecast Unavailable)'
    });
  }

  return plan;
}
