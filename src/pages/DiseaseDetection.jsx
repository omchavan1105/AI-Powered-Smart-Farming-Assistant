import React, { useState, useRef, useEffect } from 'react';
import { useLanguage } from '../context/LanguageContext';
import { useAuth } from '../context/AuthContext';
import { diseaseService } from '../services/diseaseService';
import { whatsappService } from '../services/whatsappService';
import { weatherService } from '../services/weatherService';
import { marketService } from '../services/marketService';
import { enrichMarketItem } from '../services/marketAnalytics';
import { generateFusionAdvisory } from '../services/fusionAdvisoryEngine';
import FusionAdvisoryCard from '../components/FusionAdvisoryCard';
import DiseaseProgressTracker from '../components/DiseaseProgressTracker';
import CropDetectivePanel from '../components/CropDetectivePanel';
import { Card, Badge, SectionHeading, DataBadge } from '../components/ui';
import { UploadCloud, CheckCircle, AlertTriangle, Info, Trash2, RefreshCw, Shield, Loader2, History, AlertCircle, Share2, Eye } from 'lucide-react';

const ACCEPTED_TYPES = ['image/jpeg', 'image/png', 'image/webp', 'image/jpg'];
const ACCEPTED_EXTENSIONS = ['.jpg', '.jpeg', '.png', '.webp'];
const MAX_SIZE_MB = 10;

const DiseaseDetection = () => {
  const { t, language } = useLanguage();
  const { user, profile, logout } = useAuth();
  const isDemoMode = user?.id === 'demo-farmer-001';
  const fileInputRef = useRef(null);
  const [image, setImage] = useState(null);
  const [imageFile, setImageFile] = useState(null);
  const [result, setResult] = useState(null);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState('');
  const [history, setHistory] = useState([]);
  const [showHistory, setShowHistory] = useState(false);
  const [healthStatus, setHealthStatus] = useState(null);
  const [fusionAdvisory, setFusionAdvisory] = useState(null);
  const [detectiveWeather, setDetectiveWeather] = useState(null);

  const checkAiHealth = () => {
    setHealthStatus(null);
    diseaseService.checkHealth().then(status => {
      setHealthStatus(status);
    }).catch(() => setHealthStatus({ isOnline: false, classifierOnline: false, visionAvailable: false }));
  };

  useEffect(() => {
    checkAiHealth();
  }, [user]);

  useEffect(() => {
    if (user) {
      diseaseService.getDiseaseHistory(user.id).then(data => setHistory(data || [])).catch(() => {});
    }
  }, [user, result]);

  const validateFile = (file) => {
    const mimeOk = ACCEPTED_TYPES.includes(String(file.type || '').toLowerCase());
    const extOk = ACCEPTED_EXTENSIONS.some(ext => String(file.name || '').toLowerCase().endsWith(ext));
    if (!mimeOk && !extOk) {
      setError(t('disease.errorFileType'));
      return false;
    }
    if (file.size > MAX_SIZE_MB * 1024 * 1024) {
      setError(t('disease.errorFileSize'));
      return false;
    }
    return true;
  };

  const handleFileSelect = (e) => {
    setError('');
    if (e.target.files && e.target.files[0]) {
      const file = e.target.files[0];
      if (!validateFile(file)) return;
      setImage(URL.createObjectURL(file));
      setImageFile(file);
      setResult(null);
      setFusionAdvisory(null);
    }
  };

  const handleAnalyze = async () => {
    if (!imageFile) return;
    setLoading(true);
    setError('');
    try {
      const res = await diseaseService.detectDisease(imageFile, user?.id, language);
      setResult(res);

      // Generate Fusion Advisory when MobileNetV2 or clear crop observation succeeded
      if (res && res.isRealAI) {
        try {
          const location = profile?.village || profile?.district || 'Pune';
          const [forecastRes, currentWeatherRes] = await Promise.allSettled([
            weatherService.getForecast(location),
            weatherService.getCurrentWeather(location)
          ]);
          const forecast = forecastRes.status === 'fulfilled' ? forecastRes.value : null;
          const currentWeather = currentWeatherRes.status === 'fulfilled' ? currentWeatherRes.value : null;

          let marketTrend = null;
          try {
            const prices = await marketService.getMarketPrices(res.crop || 'Tomato');
            if (prices && prices.length > 0) {
              marketTrend = enrichMarketItem(prices[0]);
            }
          } catch { /* market data optional — skip silently */ }

          const weatherData = forecast && forecast.length > 0 ? forecast : currentWeather;
          setDetectiveWeather(currentWeather || weatherData || null);
          const advisory = generateFusionAdvisory(res, weatherData, marketTrend);
          setFusionAdvisory(advisory);
        } catch {
          setFusionAdvisory(null);
        }
      } else {
        setFusionAdvisory(null);
      }
    } catch (err) {
      setError(err?.message || t('disease.errorAnalysis'));
    } finally {
      setLoading(false);
    }
  };

  const handleRemoveImage = () => {
    setImage(null);
    setImageFile(null);
    setResult(null);
    setFusionAdvisory(null);
    setError('');
    if (fileInputRef.current) fileInputRef.current.value = '';
  };

  const handleUploadAnother = () => {
    handleRemoveImage();
    setTimeout(() => fileInputRef.current?.click(), 100);
  };

  const isHealthyOutcome = Boolean(
    result && /\bhealthy\b|निरोगी|स्वस्थ/i.test(String(result.disease || ''))
  );

  return (
    <div style={{ maxWidth: '850px', margin: '0 auto' }}>
      <header style={{ marginBottom: '24px', display: 'flex', justifyContent: 'space-between', alignItems: 'center', flexWrap: 'wrap', gap: '15px' }}>
        <SectionHeading
          title={t('disease.title')}
          subtitle={t('disease.subtitle')}
          style={{ marginBottom: 0 }}
        />
        <div style={{ display: 'flex', alignItems: 'center', gap: '10px', flexWrap: 'wrap' }}>
          {healthStatus === null ? (
            <Badge variant="info" small icon={<Loader2 size={12} style={{ animation: 'spin 1s linear infinite' }} />}>
              Checking AI Service...
            </Badge>
          ) : healthStatus.classifierOnline ? (
            <Badge variant="success" small icon={<CheckCircle size={12} />}>
              MobileNetV2 + Gemini Vision
            </Badge>
          ) : healthStatus.visionAvailable ? (
            <Badge variant="success" small icon={<Eye size={12} />}>
              Gemini Vision Ready
            </Badge>
          ) : (
            <button
              type="button"
              onClick={checkAiHealth}
              style={{ background: 'none', border: 'none', padding: 0, cursor: 'pointer' }}
              title="Click to retry AI connection"
            >
              <Badge variant="warning" small icon={<RefreshCw size={12} />}>
                {isDemoMode ? 'Sign in for Cloud Vision' : 'AI Offline (Tap to Retry)'}
              </Badge>
            </button>
          )}
          {history.length > 0 && (
            <button
              onClick={() => setShowHistory(!showHistory)}
              className="secondary-btn"
              style={{ padding: '6px 12px', fontSize: '13px', display: 'flex', alignItems: 'center', gap: '6px' }}
            >
              <History size={14} /> History ({history.length})
            </button>
          )}
        </div>
      </header>

      {/* Demo mode notice when MobileNetV2 microservice is offline */}
      {isDemoMode && healthStatus && !healthStatus.classifierOnline && (
        <div style={{
          background: '#fffbeb',
          border: '1px solid #fde68a',
          padding: '12px 16px',
          borderRadius: '12px',
          marginBottom: '20px',
          color: '#92400e',
          fontSize: '13px',
          display: 'flex',
          alignItems: 'center',
          justifyContent: 'space-between',
          flexWrap: 'wrap',
          gap: '10px'
        }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: '8px' }}>
            <AlertCircle size={16} style={{ flexShrink: 0 }} />
            <span>
              {language === 'mr'
                ? 'तुम्ही डेमो मोडमध्ये आहात. क्लाउड Gemini Vision इमेज विश्लेषण वापरण्यासाठी ईमेल खात्याने साइन इन करा.'
                : language === 'hi'
                ? 'आप डेमो मोड में हैं। क्लाउड Gemini Vision इमेज विश्लेषण के लिए ईमेल खाते से साइन इन करें।'
                : 'You are in Quick Demo mode and the local MobileNetV2 service is offline. Sign in with an email account to use cloud Gemini Vision leaf analysis.'}
            </span>
          </div>
          <button
            type="button"
            onClick={() => logout()}
            style={{
              background: '#166534',
              color: 'white',
              border: 'none',
              borderRadius: '8px',
              padding: '6px 12px',
              fontSize: '12px',
              fontWeight: 600,
              cursor: 'pointer'
            }}
          >
            {language === 'mr' ? 'ईमेल लॉगिन करा' : language === 'hi' ? 'ईमेल लॉगिन करें' : 'Sign in with Email'}
          </button>
        </div>
      )}

      {/* Longitudinal Disease Progress Tracker */}
      {showHistory && (
        <div style={{ marginBottom: '25px' }}>
          <DiseaseProgressTracker history={history} />
        </div>
      )}

      {/* Error Display */}
      {error && (
        <div style={{ color: '#991b1b', marginBottom: '20px', fontSize: '14px', padding: '14px 16px', background: '#fef2f2', borderRadius: '12px', border: '1px solid #fecaca', display: 'flex', alignItems: 'flex-start', gap: '10px' }}>
          <AlertCircle size={18} style={{ flexShrink: 0, marginTop: '2px' }} />
          <span>{error}</span>
        </div>
      )}

      {/* Upload Area */}
      <div style={{ background: 'white', border: image ? '1px solid #e5eee7' : '2px dashed #b9d7c0', borderRadius: '20px', padding: '40px', textAlign: 'center', marginBottom: '30px' }}>
        {image ? (
          <div>
            <img src={image} alt="Crop Leaf" style={{ maxWidth: '100%', maxHeight: '300px', borderRadius: '12px', marginBottom: '20px', objectFit: 'cover' }} />
            <div style={{ display: 'flex', justifyContent: 'center', gap: '12px', flexWrap: 'wrap' }}>
              {!result && !loading && (
                <button onClick={handleAnalyze} className="primary-btn" style={{ display: 'flex', alignItems: 'center', gap: '8px' }}>
                  <CheckCircle size={18} /> Analyze Leaf Health
                </button>
              )}
              <button onClick={handleRemoveImage} className="secondary-btn" style={{ display: 'flex', alignItems: 'center', gap: '8px', color: '#b91c1c', borderColor: '#fecaca' }}>
                <Trash2 size={16} /> {t('disease.removeImage')}
              </button>
            </div>
          </div>
        ) : (
          <div>
            <div style={{ color: '#15803d', marginBottom: '20px' }}><UploadCloud size={64} style={{ margin: 'auto' }} /></div>
            <input ref={fileInputRef} type="file" id="file-upload" style={{ display: 'none' }} accept="image/jpeg,image/png,image/webp" onChange={handleFileSelect} />
            <label htmlFor="file-upload" className="primary-btn" style={{ display: 'inline-block', cursor: 'pointer' }}>
              {t('disease.upload')}
            </label>
            <p style={{ color: '#9ca3af', fontSize: '13px', marginTop: '10px' }}>JPG, PNG, WEBP • Max {MAX_SIZE_MB}MB</p>
          </div>
        )}

        {loading && (
          <div style={{ color: '#15803d', fontWeight: 'bold', marginTop: '20px', display: 'flex', alignItems: 'center', justifyContent: 'center', gap: '10px' }}>
            <Loader2 size={20} style={{ animation: 'spin 1s linear infinite' }} />
            {t('disease.analyzing')}
          </div>
        )}
      </div>

      {/* Result Display */}
      {result && (
        <Card white style={{ padding: '30px', boxShadow: '0 4px 20px rgba(0,0,0,0.05)' }}>
          {/* Honest classifier separation notice when MobileNetV2 was offline */}
          {!result.hasModelPrediction && (
            <div style={{ background: '#eff6ff', border: '1px solid #bfdbfe', padding: '12px 16px', borderRadius: '12px', marginBottom: '18px', fontSize: '13px', color: '#1e40af', display: 'flex', alignItems: 'center', gap: '10px' }}>
              <Eye size={18} style={{ flexShrink: 0 }} />
              <span>{t('disease.classifierOfflineNote')}</span>
            </div>
          )}

          {/* Unclear / Non-Leaf / Low-Confidence Warning */}
          {(result.isUncertain || result.visionExplanation?.clarityWarning) && (
            <div style={{ background: '#fffbeb', border: '1px solid #fde68a', padding: '14px 18px', borderRadius: '12px', marginBottom: '20px', display: 'flex', alignItems: 'flex-start', gap: '12px' }}>
              <AlertCircle size={22} style={{ color: '#d97706', flexShrink: 0, marginTop: '2px' }} />
              <div>
                <strong style={{ color: '#92400e', display: 'block', fontSize: '15px' }}>
                  {result.hasModelPrediction && result.confidence != null
                    ? `Inconclusive Leaf Diagnosis (${result.confidence}%)`
                    : t('disease.unclearWarningTitle')}
                </strong>
                <p style={{ color: '#b45309', margin: '4px 0 0 0', fontSize: '13px', lineHeight: 1.5 }}>
                  {result.visionExplanation?.clarityWarning ||
                    'The leaf image could not be identified with certainty. Please capture a clear, well-focused close-up photograph of a crop leaf in direct daylight.'}
                </p>
              </div>
            </div>
          )}

          {/* Classification / Visual Observation Header */}
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', marginBottom: '22px', borderBottom: '1px solid #f0f4f1', paddingBottom: '20px', flexWrap: 'wrap', gap: '15px' }}>
            <div>
              <span style={{ color: '#627168', fontSize: '13px', fontWeight: 'bold', textTransform: 'uppercase' }}>
                {result.hasModelPrediction ? t('disease.detected') : t('disease.visualObservation')}
              </span>
              <h2 style={{ margin: '5px 0 6px 0', color: isHealthyOutcome ? '#15803d' : result.isUncertain ? '#b45309' : '#991b1b', fontSize: '25px', display: 'flex', alignItems: 'center', gap: '10px' }}>
                {isHealthyOutcome ? <CheckCircle size={24} style={{ color: '#15803d', flexShrink: 0 }} /> : <AlertTriangle size={24} style={{ flexShrink: 0 }} />}
                <span>{result.disease}</span>
              </h2>
              <div style={{ display: 'flex', flexWrap: 'wrap', gap: '8px', alignItems: 'center', fontSize: '13px', color: '#627168' }}>
                {result.crop && (
                  <span>
                    {t('disease.cropIdentified')}: <strong>{result.crop}</strong>
                  </span>
                )}
                {result.hasModelPrediction && result.modelVersion && (
                  <span>• Model {result.modelVersion}</span>
                )}
                {result.visionExplanation?.model && (
                  <DataBadge type="ai" customLabel={`Gemini Vision (${result.visionExplanation.model})`} />
                )}
              </div>
            </div>

            {/* Confidence shown ONLY when supported by MobileNetV2 model */}
            {result.hasModelPrediction && result.confidence != null && (
              <div style={{ textAlign: 'right' }}>
                <span style={{ color: '#627168', fontSize: '13px', fontWeight: 'bold', textTransform: 'uppercase' }}>{t('disease.confidence')}</span>
                <div style={{ fontSize: '24px', fontWeight: 'bold', color: result.confidence >= 80 ? '#15803d' : '#d97706', display: 'flex', alignItems: 'center', gap: '5px', justifyContent: 'flex-end' }}>
                  <CheckCircle size={20} /> {result.confidence}%
                </div>
              </div>
            )}
          </div>

          {/* Severity Badge */}
          <div style={{ marginBottom: '20px' }}>
            <span style={{ color: '#627168', fontSize: '13px', fontWeight: 'bold', textTransform: 'uppercase' }}>{t('disease.severity')}: </span>
            <Badge variant={result.severity === 'High' ? 'danger' : result.severity === 'Low' ? 'success' : 'warning'}>
              {result.severity}
            </Badge>
          </div>

          {/* Visible Symptoms & Recommended Action */}
          <div className="disease-details-grid" style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '20px' }}>
            <div>
              <h3 style={{ fontSize: '16px', color: '#17351f', display: 'flex', alignItems: 'center', gap: '8px', marginBottom: '10px' }}>
                <Info size={18} /> {t('disease.symptoms')}
              </h3>
              <ul style={{ paddingLeft: '20px', color: '#627168', lineHeight: 1.6, margin: 0 }}>
                {(result.symptoms || []).map((sym, i) => <li key={i}>{sym}</li>)}
              </ul>
            </div>
            <div style={{ background: isHealthyOutcome ? '#f0fdf4' : '#fef2f2', padding: '20px', borderRadius: '12px', border: `1px solid ${isHealthyOutcome ? '#bbf7d0' : '#fecaca'}` }}>
              <h3 style={{ fontSize: '16px', color: isHealthyOutcome ? '#166534' : '#991b1b', margin: '0 0 10px 0', display: 'flex', alignItems: 'center', gap: '8px' }}>
                <Shield size={16} /> {t('disease.action')}
              </h3>
              <p style={{ margin: 0, color: isHealthyOutcome ? '#15803d' : '#b91c1c', lineHeight: 1.6 }}>{result.recommendedAction}</p>
            </div>
          </div>

          {/* Causes (from Gemini Vision explanation) */}
          {result.causes && (
            <div style={{ marginTop: '20px', background: '#f8fcf8', padding: '18px 20px', borderRadius: '12px', border: '1px solid #e5eee7' }}>
              <h3 style={{ fontSize: '16px', color: '#17351f', margin: '0 0 8px 0' }}>{t('disease.causes')}</h3>
              <p style={{ margin: 0, color: '#506158', lineHeight: 1.6 }}>{result.causes}</p>
            </div>
          )}

          {/* Prevention */}
          {result.prevention && (
            <div style={{ marginTop: '20px', background: '#f0fdf4', padding: '20px', borderRadius: '12px', border: '1px solid #bbf7d0' }}>
              <h3 style={{ fontSize: '16px', color: '#166534', margin: '0 0 10px 0' }}>{t('disease.prevention')}</h3>
              <p style={{ margin: 0, color: '#166534', lineHeight: 1.6 }}>{result.prevention}</p>
            </div>
          )}

          {/* Actions (WhatsApp Share + Upload Another) */}
          <div style={{ display: 'flex', justifyContent: 'center', gap: '15px', marginTop: '25px', flexWrap: 'wrap' }}>
            <button
              onClick={() => {
                const msg = whatsappService.formatDiseaseShareMessage(result, language);
                whatsappService.shareToWhatsApp(msg);
              }}
              style={{
                backgroundColor: '#25D366',
                color: '#ffffff',
                border: 'none',
                padding: '10px 20px',
                borderRadius: '8px',
                fontWeight: 'bold',
                cursor: 'pointer',
                display: 'inline-flex',
                alignItems: 'center',
                gap: '8px',
                fontSize: '14px',
                boxShadow: '0 2px 6px rgba(37, 211, 102, 0.3)'
              }}
            >
              <Share2 size={16} />
              {language === 'mr' ? 'व्हाट्सअ‍ॅपवर शेअर करा' : language === 'hi' ? 'व्हाट्सएप पर शेयर करें' : 'Share via WhatsApp'}
            </button>
            <button onClick={handleUploadAnother} className="secondary-btn" style={{ display: 'inline-flex', alignItems: 'center', gap: '8px' }}>
              <RefreshCw size={16} /> {t('disease.uploadAnother')}
            </button>
          </div>
        </Card>
      )}

      {/* Fusion Advisory Card */}
      {result && fusionAdvisory && (
        <FusionAdvisoryCard
          advisory={fusionAdvisory}
          diseaseResult={result}
          language={language}
        />
      )}

      {/* AI Crop Detective */}
      {result && (
        <CropDetectivePanel
          diseaseResult={result}
          weatherContext={detectiveWeather}
          language={language}
        />
      )}

      <style>{`
        @media (max-width: 640px) {
          .disease-details-grid {
            grid-template-columns: 1fr !important;
          }
        }
      `}</style>
    </div>
  );
};

export default DiseaseDetection;
