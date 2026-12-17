import React, { useState, useMemo } from 'react';
import { Card, Badge } from './ui';
import { runCropDetective } from '../services/cropDetectiveEngine';
import { SearchCheck, AlertTriangle, BookOpen, CheckCircle2, HelpCircle } from 'lucide-react';

const CropDetectivePanel = ({ diseaseResult, weatherContext = null, language = 'en' }) => {
  const [symptoms, setSymptoms] = useState({
    leafSpotPattern: 'unsure',
    undersideMold: 'unsure',
    spreadSpeed: 'gradual',
    recentHumidityRain: 'unsure'
  });

  const detective = useMemo(
    () =>
      runCropDetective({
        diseaseResult,
        symptomAnswers: symptoms,
        weatherContext,
        language
      }),
    [diseaseResult, symptoms, weatherContext, language]
  );

  if (!diseaseResult) return null;

  const updateField = (key, val) => setSymptoms(prev => ({ ...prev, [key]: val }));

  const labels = language === 'mr'
    ? {
        title: 'AI क्रॉप डिटेक्टिव्ह (निदान तपासणी)',
        subtitle: 'मोडेलचा अंदाज, शेतातील लक्षणे, हवामान आणि ICAR संदर्भ एकत्र तपासा.',
        spotLabel: 'पानावरील डागांचा प्रकार',
        moldLabel: 'पानांच्या खाली पांढरी बुरशी?',
        spreadLabel: 'रोग पसरण्याचा वेग',
        weatherLabel: 'मागील २-३ दिवसांचे हवामान'
      }
    : {
        title: 'AI Crop Detective (Differential Verification)',
        subtitle: 'Combines MobileNetV2 scan, field symptoms, weather context, and reviewed agricultural knowledge.',
        spotLabel: 'Leaf Lesion Pattern',
        moldLabel: 'White Mold on Leaf Underside?',
        spreadLabel: 'Symptom Spread Speed',
        weatherLabel: 'Recent Field Humidity / Rain'
      };

  const statusVariant = detective.isVisuallyUncertain || detective.symptomConflict
    ? 'warning'
    : detective.isConfirmedDiagnosis
    ? 'danger'
    : 'success';

  return (
    <Card white resting style={{ marginTop: '24px', border: '1px solid #d8e5da' }}>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', flexWrap: 'wrap', gap: '10px', marginBottom: '16px' }}>
        <div>
          <h3 style={{ margin: 0, color: '#166534', fontSize: '18px', display: 'flex', alignItems: 'center', gap: '8px' }}>
            <SearchCheck size={20} /> {labels.title}
          </h3>
          <p style={{ margin: '4px 0 0', fontSize: '13px', color: '#627168' }}>{labels.subtitle}</p>
        </div>
        <Badge variant={statusVariant} small>
          {detective.diagnosisStatus}
        </Badge>
      </div>

      {/* Interactive Symptom Questionnaire */}
      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(200px, 1fr))', gap: '12px', background: '#f8fcf8', padding: '14px', borderRadius: '12px', border: '1px solid #e5eee7', marginBottom: '18px' }}>
        <div>
          <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#17351f', marginBottom: '4px' }}>{labels.spotLabel}</label>
          <select value={symptoms.leafSpotPattern} onChange={e => updateField('leafSpotPattern', e.target.value)} style={{ width: '100%', padding: '8px 10px', borderRadius: '8px', border: '1px solid #d8e5da', background: 'white', fontSize: '13px' }}>
            <option value="unsure">Not sure / Inspecting</option>
            <option value="target_rings">Dark concentric rings + yellow halo</option>
            <option value="water_soaked">Water-soaked dark patches</option>
            <option value="greasy_scab">Small greasy leaf / scab fruit spots</option>
            <option value="powdery_pustules">Orange/brown powdery pustules</option>
            <option value="no_spots">No visible spots (green foliage)</option>
          </select>
        </div>

        <div>
          <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#17351f', marginBottom: '4px' }}>{labels.moldLabel}</label>
          <select value={symptoms.undersideMold} onChange={e => updateField('undersideMold', e.target.value)} style={{ width: '100%', padding: '8px 10px', borderRadius: '8px', border: '1px solid #d8e5da', background: 'white', fontSize: '13px' }}>
            <option value="unsure">Not checked yet</option>
            <option value="yes">Yes — white fuzzy growth underneath</option>
            <option value="no">No mold on underside</option>
          </select>
        </div>

        <div>
          <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#17351f', marginBottom: '4px' }}>{labels.spreadLabel}</label>
          <select value={symptoms.spreadSpeed} onChange={e => updateField('spreadSpeed', e.target.value)} style={{ width: '100%', padding: '8px 10px', borderRadius: '8px', border: '1px solid #d8e5da', background: 'white', fontSize: '13px' }}>
            <option value="gradual">Gradual (over 1–2 weeks)</option>
            <option value="rapid_48h">Rapid (24–48 hours)</option>
            <option value="none">No spread</option>
          </select>
        </div>

        <div>
          <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#17351f', marginBottom: '4px' }}>{labels.weatherLabel}</label>
          <select value={symptoms.recentHumidityRain} onChange={e => updateField('recentHumidityRain', e.target.value)} style={{ width: '100%', padding: '8px 10px', borderRadius: '8px', border: '1px solid #d8e5da', background: 'white', fontSize: '13px' }}>
            <option value="unsure">Use live OpenWeather</option>
            <option value="wet_humid">Rainy / morning fog / high humidity</option>
            <option value="dry">Dry &amp; sunny</option>
          </select>
        </div>
      </div>

      {/* Possible Causes */}
      {detective.possibleCauses.length > 0 && (
        <div style={{ marginBottom: '16px' }}>
          <h4 style={{ margin: '0 0 8px', fontSize: '14px', color: '#17351f', display: 'flex', alignItems: 'center', gap: '6px' }}>
            <HelpCircle size={15} color="#166534" /> Possible Differential Causes
          </h4>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(220px, 1fr))', gap: '10px' }}>
            {detective.possibleCauses.map((cause) => (
              <div key={cause.rawClass} style={{ padding: '12px', borderRadius: '10px', background: '#f8fcf8', border: '1px solid #e5eee7' }}>
                <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', gap: '6px', marginBottom: '6px' }}>
                  <strong style={{ fontSize: '13px', color: '#17351f' }}>{cause.name}</strong>
                  <Badge variant={cause.likelihood.startsWith('High') ? 'danger' : cause.likelihood.startsWith('Moderate') ? 'warning' : 'neutral'} small>
                    {cause.likelihood}
                  </Badge>
                </div>
                <ul style={{ margin: 0, paddingLeft: '16px', fontSize: '12px', color: '#627168', lineHeight: 1.4 }}>
                  {cause.evidence.map((ev, idx) => <li key={idx}>{ev}</li>)}
                </ul>
              </div>
            ))}
          </div>
        </div>
      )}

      {/* Supporting Evidence + Next Steps */}
      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(260px, 1fr))', gap: '14px', marginBottom: '16px' }}>
        <div style={{ background: '#fbfefb', padding: '12px 14px', borderRadius: '10px', border: '1px solid #e5eee7' }}>
          <strong style={{ display: 'block', fontSize: '13px', color: '#166534', marginBottom: '6px' }}>Supporting Evidence Considered</strong>
          <ul style={{ margin: 0, paddingLeft: '18px', fontSize: '12.5px', color: '#506158', lineHeight: 1.5 }}>
            {detective.supportingEvidence.map((item, i) => <li key={i}>{item}</li>)}
          </ul>
        </div>
        <div style={{ background: detective.isVisuallyUncertain || detective.symptomConflict ? '#fffbeb' : '#f0fdf4', padding: '12px 14px', borderRadius: '10px', border: `1px solid ${detective.isVisuallyUncertain || detective.symptomConflict ? '#fde68a' : '#bbf7d0'}` }}>
          <strong style={{ display: 'flex', alignItems: 'center', gap: '6px', fontSize: '13px', color: detective.isVisuallyUncertain || detective.symptomConflict ? '#92400e' : '#166534', marginBottom: '6px' }}>
            {detective.isVisuallyUncertain || detective.symptomConflict ? <AlertTriangle size={14} /> : <CheckCircle2 size={14} />}
            Recommended Next Steps
          </strong>
          <ul style={{ margin: 0, paddingLeft: '18px', fontSize: '12.5px', color: detective.isVisuallyUncertain || detective.symptomConflict ? '#92400e' : '#14532d', lineHeight: 1.5 }}>
            {detective.nextSteps.map((step, i) => <li key={i}>{step}</li>)}
          </ul>
        </div>
      </div>

      {/* Retrieved Knowledge References */}
      {detective.retrievedKnowledge.length > 0 && (
        <div style={{ background: '#f8fafc', padding: '12px 14px', borderRadius: '10px', border: '1px solid #e2e8f0' }}>
          <strong style={{ fontSize: '12.5px', color: '#1e293b', display: 'flex', alignItems: 'center', gap: '6px', marginBottom: '8px' }}>
            <BookOpen size={14} color="#166534" /> Retrieved Agricultural References
          </strong>
          {detective.retrievedKnowledge.map((kb) => (
            <div key={kb.id} style={{ fontSize: '12px', color: '#475569', marginBottom: '6px', lineHeight: 1.45 }}>
              <strong style={{ color: '#166534' }}>[{kb.id}] {kb.title}</strong> ({kb.source}): {kb.summary}
            </div>
          ))}
        </div>
      )}

      <p style={{ margin: '10px 0 0', fontSize: '11.5px', color: '#64748b', fontStyle: 'italic' }}>
        {detective.safetyDisclaimer}
      </p>
    </Card>
  );
};

export default CropDetectivePanel;
