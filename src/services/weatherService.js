import { supabase } from '../lib/supabase';

/**
 * Weather Service — KrishiSetu
 * Calls the Supabase Edge Function 'weather_api' which securely proxies OpenWeather API
 */

// ─── Error Categories ───────────────────────────────────────────────
const WEATHER_ERRORS = {
  MISSING_LOCATION: 'Please provide a valid location or allow location permissions.',
  API_UNAVAILABLE: 'Weather service is temporarily unavailable. Please try again later.',
  INVALID_LOCATION: 'Could not find weather data for this location. Please check the spelling.',
  RATE_LIMITED: 'Too many weather requests. Please try again in a few minutes.',
  NETWORK_ERROR: 'Network error. Please check your internet connection.',
  TIMEOUT: 'Weather request timed out. Please try again.',
  UNKNOWN: 'An unexpected error occurred while fetching weather data.'
};

// ─── Error Classification ────────────────────────────────────────────
function classifyWeatherError(err) {
  const msg = (err?.message || err?.toString() || '').toLowerCase();

  if (msg.includes('not found') || msg.includes('city not found') || msg.includes('no matching location')) {
    return { code: 'INVALID_LOCATION', message: WEATHER_ERRORS.INVALID_LOCATION };
  }
  if (msg.includes('rate') || msg.includes('limit') || msg.includes('429') || msg.includes('quota')) {
    return { code: 'RATE_LIMITED', message: WEATHER_ERRORS.RATE_LIMITED };
  }
  if (msg.includes('timeout') || msg.includes('abort') || msg.includes('timed out')) {
    return { code: 'TIMEOUT', message: WEATHER_ERRORS.TIMEOUT };
  }
  if (msg.includes('network') || msg.includes('fetch') || msg.includes('failed to fetch')) {
    return { code: 'NETWORK_ERROR', message: WEATHER_ERRORS.NETWORK_ERROR };
  }
  if (msg.includes('api_key') || msg.includes('not configured')) {
    return { code: 'API_UNAVAILABLE', message: WEATHER_ERRORS.API_UNAVAILABLE };
  }
  return { code: 'UNKNOWN', message: msg || WEATHER_ERRORS.UNKNOWN };
}

// ─── Farming Impact Generator ────────────────────────────────────────
export function generateFarmingImpact(weatherData) {
  if (!weatherData) return null;

  const { temp, humidity, windSpeed, rainProb, rainfall, condition } = weatherData;
  let sprayingAdvisory = '';
  let irrigationAdvisory = '';
  let generalAdvisory = '';

  // Spraying Advisory
  if (windSpeed > 20) {
    sprayingAdvisory = `Wind speed is high (${windSpeed} km/h). Avoid pesticide/fungicide spraying today — drift risk is significant.`;
  } else if (rainProb > 60 || (rainfall && rainfall > 5)) {
    sprayingAdvisory = `Rain probability is high or raining. Postpone spraying — chemicals will be washed away. Spray when a dry window of 4+ hours is expected.`;
  } else if (humidity > 85) {
    sprayingAdvisory = `High humidity (${humidity}%). Spraying is possible but monitor for fungal conditions. Early morning application recommended.`;
  } else {
    sprayingAdvisory = `Conditions are favorable for spraying. Wind: ${windSpeed} km/h, Humidity: ${humidity}%. Best time: early morning or late evening.`;
  }

  // Irrigation Advisory
  if (rainProb > 70 || (rainfall && rainfall > 10)) {
    irrigationAdvisory = `Significant rainfall expected. Skip irrigation today to avoid waterlogging.`;
  } else if (temp > 38) {
    irrigationAdvisory = `High temperature (${temp}°C). Increase irrigation frequency. Water crops during early morning or evening to reduce evaporation.`;
  } else if (temp > 32 && humidity < 40) {
    irrigationAdvisory = `Hot and dry conditions (${temp}°C, ${humidity}% humidity). Monitor soil moisture closely and irrigate if needed.`;
  } else {
    irrigationAdvisory = `Normal conditions for irrigation. Follow your regular schedule. Current temperature: ${temp}°C.`;
  }

  // General Advisory
  if (temp > 40) {
    generalAdvisory = `⚠️ Extreme heat alert: ${temp}°C. Provide shade to nursery plants. Ensure livestock have access to water.`;
  } else if (temp < 8) {
    generalAdvisory = `⚠️ Cold wave risk: ${temp}°C. Protect crops from frost. Use mulching or cover sheets for sensitive crops.`;
  } else if (rainProb > 80) {
    generalAdvisory = `Heavy rainfall likely. Ensure proper field drainage. Secure harvested produce under cover.`;
  } else if (condition && condition.toLowerCase().includes('storm')) {
    generalAdvisory = `Storm warning. Secure structures and avoid field work. Move equipment to safe locations.`;
  } else {
    generalAdvisory = `Weather conditions are normal for farming activities. Current: ${condition || 'Clear'}, ${temp}°C.`;
  }

  return { sprayingAdvisory, irrigationAdvisory, generalAdvisory };
}

// ─── Main Service ────────────────────────────────────────────────────
export const weatherService = {
  /**
   * Fetches current weather by location string or coordinates {lat, lon}
   */
  getCurrentWeather: async (query) => {
    if (!query || (typeof query === 'string' && !query.trim()) || (typeof query === 'object' && !query.lat && !query.lon && !query.location)) {
      throw new Error(WEATHER_ERRORS.MISSING_LOCATION);
    }

    try {
      const payload = typeof query === 'string' ? { location: query.trim() } : query;
      payload.action = 'current';

      const { data, error } = await supabase.functions.invoke('weather_api', {
        body: payload
      });

      if (error) {
        if (error.context && typeof error.context.json === 'function') {
          const errBody = await error.context.json().catch(() => null);
          if (errBody?.error) throw new Error(errBody.error);
        }
        throw error;
      }

      if (data?.error) {
        throw new Error(data.error);
      }

      return data;
    } catch (err) {
      const classified = classifyWeatherError(err);
      console.error(`Weather Service Exception (Current) [${classified.code}]:`, err);
      throw new Error(classified.message); // throw real error so UI handles it
    }
  },

  /**
   * Fetches forecast by location string or coordinates {lat, lon}
   */
  getForecast: async (query) => {
    if (!query || (typeof query === 'string' && !query.trim()) || (typeof query === 'object' && !query.lat && !query.lon && !query.location)) {
      throw new Error(WEATHER_ERRORS.MISSING_LOCATION);
    }

    try {
      const payload = typeof query === 'string' ? { location: query.trim() } : query;
      payload.action = 'forecast';

      const { data, error } = await supabase.functions.invoke('weather_api', {
        body: payload
      });

      if (error) {
        if (error.context && typeof error.context.json === 'function') {
          const errBody = await error.context.json().catch(() => null);
          if (errBody?.error) throw new Error(errBody.error);
        }
        throw error;
      }

      if (data?.error) {
        throw new Error(data.error);
      }

      return Array.isArray(data) ? data : [];
    } catch (err) {
      console.error("Weather Service Exception (Forecast):", err);
      throw new Error(classifyWeatherError(err).message);
    }
  },

  getFarmingImpact: (weatherData) => {
    return generateFarmingImpact(weatherData);
  }
};
