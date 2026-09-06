import { serve } from "https://deno.land/std@0.168.0/http/server.ts"

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
}

serve(async (req) => {
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  try {
    const { location, lat, lon, action } = await req.json()
    const apiKey = Deno.env.get('OPENWEATHER_API_KEY');
    
    if (!apiKey) {
      throw new Error("OPENWEATHER_API_KEY is not configured in Supabase Edge Function Secrets.");
    }

    if (!location && (!lat || !lon)) {
      throw new Error("Location or coordinates (lat, lon) are required");
    }

    let currentUrl = '';
    let forecastUrl = '';
    
    if (lat && lon) {
      currentUrl = `https://api.openweathermap.org/data/2.5/weather?lat=${lat}&lon=${lon}&appid=${apiKey}&units=metric`;
      forecastUrl = `https://api.openweathermap.org/data/2.5/forecast?lat=${lat}&lon=${lon}&appid=${apiKey}&units=metric`;
    } else {
      currentUrl = `https://api.openweathermap.org/data/2.5/weather?q=${encodeURIComponent(location)}&appid=${apiKey}&units=metric`;
      forecastUrl = `https://api.openweathermap.org/data/2.5/forecast?q=${encodeURIComponent(location)}&appid=${apiKey}&units=metric`;
    }

    if (action === 'current') {
      const response = await fetch(currentUrl);
      const data = await response.json();

      if (!response.ok) {
        throw new Error(data.message || "Failed to fetch weather data from OpenWeather");
      }

      // Convert m/s to km/h
      const windSpeedKmh = Math.round(data.wind.speed * 3.6);
      
      const result = {
        temp: Math.round(data.main.temp),
        feelsLike: Math.round(data.main.feels_like),
        humidity: data.main.humidity,
        windSpeed: windSpeedKmh,
        pressure: data.main.pressure,
        clouds: data.clouds?.all || 0,
        visibility: data.visibility || 0,
        sunrise: data.sys.sunrise,
        sunset: data.sys.sunset,
        rainfall: data.rain ? (data.rain['1h'] || data.rain['3h'] || 0) : 0,
        rainProb: 0, // OpenWeather current endpoint doesn't return PoP, we will default to 0 and rely on forecast for probabilty if needed
        condition: data.weather[0]?.main || 'Clear',
        description: data.weather[0]?.description || '',
        location: `${data.name}${data.sys.country ? ', ' + data.sys.country : ''}`,
        icon: data.weather[0]?.icon
      };

      return new Response(JSON.stringify(result), { headers: { ...corsHeaders, 'Content-Type': 'application/json' } });
    } 
    else if (action === 'forecast') {
      const response = await fetch(forecastUrl);
      const data = await response.json();

      if (!response.ok) {
        throw new Error(data.message || "Failed to fetch forecast from OpenWeather");
      }

      // Group 3-hour forecasts by day
      const dailyForecasts = {};
      data.list.forEach((item: any) => {
        const date = new Date(item.dt * 1000).toLocaleDateString('en-US', { weekday: 'short' });
        if (!dailyForecasts[date]) {
          dailyForecasts[date] = {
            day: date,
            temps: [],
            conditions: [],
            rainProbs: []
          };
        }
        dailyForecasts[date].temps.push(item.main.temp);
        dailyForecasts[date].conditions.push(item.weather[0].main);
        dailyForecasts[date].rainProbs.push(item.pop * 100); // pop is 0-1
      });

      const result = Object.values(dailyForecasts).map((day: any) => {
        const maxTemp = Math.round(Math.max(...day.temps));
        // Simple mode for condition
        const condition = day.conditions.sort((a,b) =>
            day.conditions.filter(v => v===a).length - day.conditions.filter(v => v===b).length
        ).pop();
        const maxRainProb = Math.round(Math.max(...day.rainProbs));

        return {
          day: day.day,
          temp: maxTemp,
          condition: condition,
          rainProb: maxRainProb
        };
      }).slice(0, 7); // take up to 7 days if available

      return new Response(JSON.stringify(result), { headers: { ...corsHeaders, 'Content-Type': 'application/json' } });
    } 
    else {
      throw new Error("Invalid action");
    }
  } catch (error) {
    console.error("weather_api error:", error);
    return new Response(JSON.stringify({ error: error.message || "Internal Server Error" }), {
      headers: { ...corsHeaders, 'Content-Type': 'application/json' },
      status: 400,
    })
  }
})
