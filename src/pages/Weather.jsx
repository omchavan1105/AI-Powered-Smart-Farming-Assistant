import React, { useState, useEffect } from 'react';
import { useLanguage } from '../context/LanguageContext';
import { useAuth } from '../context/AuthContext';
import { weatherService } from '../services/weatherService';
import { CloudSun, Sun, Cloud, Wind, Droplets, CloudRain, AlertTriangle, RefreshCw, Loader2, Sprout, MapPin, Sunrise, Sunset, Eye, Gauge, CloudSnow, Zap, CheckCircle2, Search } from 'lucide-react';

const getWeatherIcon = (condition, size = 64) => {
  const c = condition.toLowerCase();
  if (c.includes('rain') || c.includes('drizzle')) return <CloudRain size={size} />;
  if (c.includes('clear') || c.includes('sun')) return <Sun size={size} />;
  if (c.includes('cloud')) return <Cloud size={size} />;
  if (c.includes('snow')) return <CloudSnow size={size} />;
  if (c.includes('thunder') || c.includes('storm')) return <Zap size={size} />;
  return <CloudSun size={size} />;
};

const formatTime = (unixTimestamp) => {
  if (!unixTimestamp) return '--:--';
  return new Date(unixTimestamp * 1000).toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
};

const Weather = () => {
  const { t } = useLanguage();
  const { profile } = useAuth();
  const [current, setCurrent] = useState(null);
  const [forecast, setForecast] = useState([]);
  const [farmingImpact, setFarmingImpact] = useState(null);
  const [loading, setLoading] = useState(true);
  const [errorMsg, setErrorMsg] = useState(null);
  const [searchCity, setSearchCity] = useState('');
  
  const fetchByCoords = async (lat, lon) => {
    try {
      const cur = await weatherService.getCurrentWeather({ lat, lon });
      const forc = await weatherService.getForecast({ lat, lon });
      const impact = weatherService.getFarmingImpact(cur);
      setCurrent(cur);
      setForecast(forc);
      setFarmingImpact(impact);
    } catch (err) {
      throw err;
    }
  };

  const fetchByLocation = async (location) => {
    try {
      const cur = await weatherService.getCurrentWeather(location);
      const forc = await weatherService.getForecast(location);
      const impact = weatherService.getFarmingImpact(cur);
      setCurrent(cur);
      setForecast(forc);
      setFarmingImpact(impact);
    } catch (err) {
      throw err;
    }
  };

  const loadWeather = async (forceCity = null) => {
    setLoading(true);
    setErrorMsg(null);
    try {
      if (forceCity) {
        await fetchByLocation(forceCity);
      } else if (navigator.geolocation) {
        // Try Geolocation with a timeout
        await new Promise((resolve, reject) => {
          navigator.geolocation.getCurrentPosition(
            async (position) => {
              try {
                await fetchByCoords(position.coords.latitude, position.coords.longitude);
                resolve();
              } catch (err) {
                reject(err);
              }
            },
            async (geoErr) => {
              console.warn("Geolocation failed or denied. Falling back to profile location.", geoErr);
              const fallbackLocation = profile?.village || profile?.district || 'Pune';
              try {
                await fetchByLocation(fallbackLocation);
                resolve();
              } catch (err) {
                reject(err);
              }
            },
            { timeout: 5000 }
          );
        });
      } else {
        // No Geolocation support
        const fallbackLocation = profile?.village || profile?.district || 'Pune';
        await fetchByLocation(fallbackLocation);
      }
    } catch (err) {
      console.error('Weather fetch error:', err);
      setErrorMsg(err.message || 'Failed to fetch weather data.');
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    loadWeather();
  }, [profile]); // re-run if profile loads/changes

  const handleSearch = (e) => {
    e.preventDefault();
    if (searchCity.trim()) {
      loadWeather(searchCity.trim());
    }
  };

  if (loading) {
    return (
      <div style={{ display: 'flex', flexDirection: 'column', justifyContent: 'center', alignItems: 'center', minHeight: '300px', gap: '15px', color: '#166534' }}>
        <Loader2 size={36} style={{ animation: 'spin 1s linear infinite' }} />
        <span style={{ fontWeight: 600 }}>Fetching Live Weather Data...</span>
      </div>
    );
  }

  if (errorMsg || !current) {
    return (
      <div style={{ maxWidth: '600px', margin: '60px auto', textAlign: 'center' }}>
        <div style={{ background: '#fef2f2', padding: '40px', borderRadius: '16px', border: '1px solid #fecaca' }}>
          <AlertTriangle size={48} style={{ color: '#b91c1c', marginBottom: '15px' }} />
          <h2 style={{ color: '#991b1b', margin: '0 0 10px 0' }}>{t('weather.errorLoading')}</h2>
          <p style={{ color: '#b91c1c', margin: '0 0 20px 0', fontSize: '15px' }}>{errorMsg || t('common.error')}</p>
          
          <form onSubmit={handleSearch} style={{ display: 'flex', gap: '10px', justifyContent: 'center', marginBottom: '20px' }}>
            <input 
              type="text" 
              placeholder="Enter city name..." 
              value={searchCity}
              onChange={(e) => setSearchCity(e.target.value)}
              style={{ padding: '8px 12px', borderRadius: '8px', border: '1px solid #fca5a5', outline: 'none' }}
            />
            <button type="submit" className="primary-btn" style={{ padding: '8px 16px' }}>Search</button>
          </form>

          <button onClick={() => loadWeather()} className="primary-btn" style={{ display: 'inline-flex', alignItems: 'center', gap: '8px', background: '#991b1b' }}>
            <RefreshCw size={16} /> {t('common.retry')} Location
          </button>
        </div>
      </div>
    );
  }

  return (
    <div style={{ maxWidth: '1000px', margin: '0 auto' }}>
      <header style={{ marginBottom: '24px', display: 'flex', alignItems: 'center', gap: '12px', flexWrap: 'wrap', justifyContent: 'space-between' }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: '10px', flexWrap: 'wrap' }}>
          <h1 style={{ color: '#166534', margin: '0', fontFamily: 'Manrope, sans-serif' }}>{t('weather.title')}</h1>
          <span style={{ background: '#dcfce7', color: '#166534', padding: '4px 10px', borderRadius: '20px', fontSize: '12px', fontWeight: 700, display: 'inline-flex', alignItems: 'center', gap: '5px' }}>
            <CheckCircle2 size={13} /> Live Weather (OpenWeather)
          </span>
        </div>
        <div style={{ display: 'flex', alignItems: 'center', gap: '10px', flexWrap: 'wrap' }}>
          <form onSubmit={handleSearch} style={{ display: 'flex', alignItems: 'center', gap: '6px' }}>
            <div style={{ position: 'relative' }}>
              <Search size={14} style={{ position: 'absolute', left: '10px', top: '50%', transform: 'translateY(-50%)', color: '#627168' }} />
              <input
                type="text"
                placeholder="Search village / city..."
                value={searchCity}
                onChange={(e) => setSearchCity(e.target.value)}
                aria-label="Search weather location"
                style={{ padding: '7px 10px 7px 30px', borderRadius: '8px', border: '1px solid #d8e5da', fontSize: '13px', outline: 'none', background: 'white', width: '175px' }}
              />
            </div>
            <button type="submit" className="secondary-btn" style={{ padding: '7px 12px', fontSize: '13px' }}>Search</button>
          </form>
          <button onClick={() => loadWeather()} style={{ background: 'white', border: '1px solid #d8e5da', borderRadius: '8px', padding: '7px 12px', cursor: 'pointer', display: 'flex', alignItems: 'center', gap: '6px', color: '#166534', fontSize: '13px', fontWeight: 'bold' }}>
            <RefreshCw size={14} /> Refresh
          </button>
        </div>
      </header>

      {/* Main Weather Card */}
      <div style={{ background: 'linear-gradient(135deg, #0ea5e9, #0369a1)', borderRadius: '24px', padding: '40px', color: 'white', display: 'flex', justifyContent: 'space-between', alignItems: 'center', boxShadow: '0 10px 30px rgba(3,105,161,0.2)', marginBottom: '30px', flexWrap: 'wrap', gap: '20px' }}>
        <div>
          <h2 style={{ margin: '0 0 5px 0', fontSize: '24px', fontWeight: 'bold', display: 'flex', alignItems: 'center', gap: '8px' }}>
            <MapPin size={24} /> {current.location}
          </h2>
          <div style={{ display: 'flex', alignItems: 'center', gap: '20px', marginTop: '15px' }}>
            {getWeatherIcon(current.condition, 72)}
            <h1 style={{ fontSize: '72px', margin: 0, fontFamily: 'Manrope', lineHeight: '1' }}>{current.temp}°C</h1>
          </div>
          <p style={{ margin: '10px 0 0 0', fontSize: '18px', textTransform: 'capitalize' }}>
            {current.description || current.condition} • {t('weather.feelsLike')} {current.feelsLike}°C
          </p>
        </div>
        
        <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '15px', background: 'rgba(255,255,255,0.1)', padding: '20px', borderRadius: '16px', minWidth: '320px' }}>
          <div style={{ display: 'flex', flexDirection: 'column', gap: '5px' }}>
            <span style={{ display: 'flex', alignItems: 'center', gap: '6px', fontSize: '13px', color: '#e0f2fe' }}><Droplets size={16}/> {t('weather.humidity')}</span>
            <strong style={{ fontSize: '16px' }}>{current.humidity}%</strong>
          </div>
          <div style={{ display: 'flex', flexDirection: 'column', gap: '5px' }}>
            <span style={{ display: 'flex', alignItems: 'center', gap: '6px', fontSize: '13px', color: '#e0f2fe' }}><Wind size={16}/> {t('weather.wind')}</span>
            <strong style={{ fontSize: '16px' }}>{current.windSpeed} km/h</strong>
          </div>
          <div style={{ display: 'flex', flexDirection: 'column', gap: '5px' }}>
            <span style={{ display: 'flex', alignItems: 'center', gap: '6px', fontSize: '13px', color: '#e0f2fe' }}><Cloud size={16}/> Clouds</span>
            <strong style={{ fontSize: '16px' }}>{current.clouds}%</strong>
          </div>
          <div style={{ display: 'flex', flexDirection: 'column', gap: '5px' }}>
            <span style={{ display: 'flex', alignItems: 'center', gap: '6px', fontSize: '13px', color: '#e0f2fe' }}><Gauge size={16}/> Pressure</span>
            <strong style={{ fontSize: '16px' }}>{current.pressure} hPa</strong>
          </div>
          <div style={{ display: 'flex', flexDirection: 'column', gap: '5px' }}>
            <span style={{ display: 'flex', alignItems: 'center', gap: '6px', fontSize: '13px', color: '#e0f2fe' }}><Sunrise size={16}/> Sunrise</span>
            <strong style={{ fontSize: '16px' }}>{formatTime(current.sunrise)}</strong>
          </div>
          <div style={{ display: 'flex', flexDirection: 'column', gap: '5px' }}>
            <span style={{ display: 'flex', alignItems: 'center', gap: '6px', fontSize: '13px', color: '#e0f2fe' }}><Sunset size={16}/> Sunset</span>
            <strong style={{ fontSize: '16px' }}>{formatTime(current.sunset)}</strong>
          </div>
        </div>
      </div>

      {/* 7 Day Forecast */}
      {forecast.length > 0 && (
        <>
          <h2 style={{ color: '#166534', margin: '0 0 20px 0', fontFamily: 'Manrope' }}>{t('weather.forecast')}</h2>
          <div style={{ display: 'flex', gap: '15px', overflowX: 'auto', paddingBottom: '20px' }}>
            {forecast.map((day, idx) => (
              <div key={idx} style={{ minWidth: '130px', background: 'white', padding: '20px', borderRadius: '16px', textAlign: 'center', border: '1px solid #e5eee7', flex: '0 0 auto', boxShadow: '0 2px 10px rgba(0,0,0,0.02)' }}>
                <p style={{ margin: '0 0 15px 0', color: '#166534', fontWeight: 'bold', fontSize: '16px' }}>{day.day}</p>
                <div style={{ color: '#0369a1', margin: '15px 0' }}>
                  {getWeatherIcon(day.condition, 40)}
                </div>
                <h3 style={{ margin: '10px 0 5px 0', fontSize: '24px' }}>{day.temp}°</h3>
                <span style={{ color: '#627168', fontSize: '13px', display: 'block', fontWeight: '500' }}>{day.condition}</span>
                {day.rainProb > 0 && (
                  <span style={{ color: '#0ea5e9', fontSize: '12px', display: 'flex', alignItems: 'center', justifyContent: 'center', gap: '4px', marginTop: '8px' }}>
                    <CloudRain size={12} /> {day.rainProb}%
                  </span>
                )}
              </div>
            ))}
          </div>
        </>
      )}

      {/* Farming Impact Alerts */}
      {farmingImpact && (
        <>
          <h2 style={{ color: '#166534', margin: '20px 0', fontFamily: 'Manrope' }}>{t('weather.farmingImpact')}</h2>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(280px, 1fr))', gap: '20px' }}>
            
            <div style={{ background: '#fffbeb', border: '1px solid #fef3c7', padding: '20px', borderRadius: '12px', display: 'flex', gap: '15px' }}>
              <div style={{ color: '#b45309', flexShrink: 0 }}><AlertTriangle size={24} /></div>
              <div>
                <h4 style={{ margin: '0 0 5px 0', color: '#92400e', fontSize: '16px' }}>{t('weather.sprayingTitle')}</h4>
                <p style={{ margin: 0, color: '#b45309', fontSize: '14px', lineHeight: 1.5 }}>
                  {farmingImpact.sprayingAdvisory}
                </p>
              </div>
            </div>
            
            <div style={{ background: '#eff6ff', border: '1px solid #dbeafe', padding: '20px', borderRadius: '12px', display: 'flex', gap: '15px' }}>
              <div style={{ color: '#1d4ed8', flexShrink: 0 }}><Droplets size={24} /></div>
              <div>
                <h4 style={{ margin: '0 0 5px 0', color: '#1e40af', fontSize: '16px' }}>{t('weather.irrigationTitle')}</h4>
                <p style={{ margin: 0, color: '#2563eb', fontSize: '14px', lineHeight: 1.5 }}>
                  {farmingImpact.irrigationAdvisory}
                </p>
              </div>
            </div>

            {farmingImpact.generalAdvisory && (
              <div style={{ background: '#f0fdf4', border: '1px solid #bbf7d0', padding: '20px', borderRadius: '12px', display: 'flex', gap: '15px', gridColumn: '1 / -1' }}>
                <div style={{ color: '#166534', flexShrink: 0 }}><Sprout size={24} /></div>
                <div>
                  <h4 style={{ margin: '0 0 5px 0', color: '#166534', fontSize: '16px' }}>General Farming Advisory</h4>
                  <p style={{ margin: 0, color: '#15803d', fontSize: '14px', lineHeight: 1.5 }}>
                    {farmingImpact.generalAdvisory}
                  </p>
                </div>
              </div>
            )}
          </div>
        </>
      )}

      <div style={{ marginTop: '30px', textAlign: 'center', fontSize: '12px', color: '#9ca3af' }}>
        Data provided by OpenWeather
      </div>
    </div>
  );
};

export default Weather;