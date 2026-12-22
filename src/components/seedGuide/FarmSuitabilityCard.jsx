import React, { useState, useMemo } from 'react';
import { useNavigate } from 'react-router-dom';
import { CheckCircle2, AlertTriangle, XCircle, HelpCircle, SlidersHorizontal, MapPin, Layers, Droplets, Ruler, Sprout } from 'lucide-react';
import { evaluateCropSuitability } from '../../services/seedCropEngine';
import { DataBadge, Badge } from '../ui';

const SOIL_OPTIONS = [
  'Black Soil',
  'Medium Black',
  'Red Soil',
  'Alluvial Soil',
  'Laterite Soil',
  'Sandy Soil',
  'Sandy Loam',
  'Clay Soil',
  'Clay Loam'
];

const IRRIGATION_OPTIONS = [
  'Drip',
  'Sprinkler',
  'Canal',
  'Borewell',
  'Well',
  'Rainfed'
];

const FarmSuitabilityCard = ({ crop, profile, activeCrops = [], latestSoil = null, lang, t }) => {
  const navigate = useNavigate();
  const [useCustom, setUseCustom] = useState(false);
  const [customSoil, setCustomSoil] = useState(profile?.soil_type || 'Medium Black');
  const [customIrrigation, setCustomIrrigation] = useState(profile?.irrigation_type || 'Drip');
  const [customState, setCustomState] = useState(profile?.state || 'Maharashtra');
  const [customDistrict, setCustomDistrict] = useState(profile?.district || '');
  const [customAcres, setCustomAcres] = useState(profile?.farm_size_acres ?? '2');

  const effectiveProfile = useMemo(() => {
    if (!useCustom) return profile;
    return {
      ...(profile || {}),
      soil_type: customSoil,
      irrigation_type: customIrrigation,
      state: customState,
      district: customDistrict,
      farm_size_acres: customAcres ? Number(customAcres) : null
    };
  }, [useCustom, profile, customSoil, customIrrigation, customState, customDistrict, customAcres]);

  const evaluation = useMemo(
    () => evaluateCropSuitability(crop, effectiveProfile, activeCrops, latestSoil, lang),
    [crop, effectiveProfile, activeCrops, latestSoil, lang]
  );

  if (!evaluation) return null;

  const badgeVariant =
    evaluation.status === 'suitable'
      ? 'success'
      : evaluation.status === 'moderately_suitable'
        ? 'warning'
        : 'danger';

  const boxStyle =
    evaluation.status === 'suitable'
      ? { bg: '#f0fdf4', border: '#86efac', color: '#166534' }
      : evaluation.status === 'moderately_suitable'
        ? { bg: '#fffbeb', border: '#fcd34d', color: '#92400e' }
        : { bg: '#fef2f2', border: '#fca5a5', color: '#991b1b' };

  const statusIcon = (status) => {
    if (status === 'pass') return <CheckCircle2 size={18} style={{ color: '#15803d', flexShrink: 0, marginTop: '2px' }} />;
    if (status === 'warn') return <AlertTriangle size={18} style={{ color: '#b45309', flexShrink: 0, marginTop: '2px' }} />;
    if (status === 'fail') return <XCircle size={18} style={{ color: '#b91c1c', flexShrink: 0, marginTop: '2px' }} />;
    return <HelpCircle size={18} style={{ color: '#64748b', flexShrink: 0, marginTop: '2px' }} />;
  };

  return (
    <section
      style={{
        background: 'white',
        borderRadius: '18px',
        border: '1px solid #d8e5da',
        padding: '26px',
        marginBottom: '24px'
      }}
    >
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', flexWrap: 'wrap', gap: '12px', marginBottom: '16px' }}>
        <div>
          <div style={{ display: 'flex', alignItems: 'center', gap: '10px', flexWrap: 'wrap', marginBottom: '6px' }}>
            <h2 style={{ margin: 0, color: '#166534', fontSize: '20px', fontFamily: 'Manrope, sans-serif' }}>
              {t('seedGuide.secSuitability')}
            </h2>
            <DataBadge type="rule-based" customLabel={t('seedGuide.ruleBasedBadge')} />
          </div>
          <p style={{ margin: 0, fontSize: '13.5px', color: '#627168' }}>
            {t('seedGuide.suitabilitySubtitle')}
          </p>
        </div>

        <button
          type="button"
          onClick={() => setUseCustom((v) => !v)}
          className="secondary-btn"
          style={{ display: 'inline-flex', alignItems: 'center', gap: '7px', padding: '8px 14px', minHeight: '38px', fontSize: '13px' }}
        >
          <SlidersHorizontal size={15} />
          {useCustom ? t('seedGuide.applySavedProfile') : t('seedGuide.customCheckToggle')}
        </button>
      </div>

      {/* Interactive Custom Farm Simulator */}
      {useCustom && (
        <div
          style={{
            background: '#f8fcf8',
            border: '1px solid #d8e5da',
            borderRadius: '12px',
            padding: '16px',
            marginBottom: '18px',
            display: 'grid',
            gridTemplateColumns: 'repeat(auto-fit, minmax(170px, 1fr))',
            gap: '12px'
          }}
        >
          <div>
            <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#506158', marginBottom: '4px' }}>
              {t('farm.soilType')}
            </label>
            <select
              value={customSoil}
              onChange={(e) => setCustomSoil(e.target.value)}
              style={{ width: '100%', padding: '8px 10px', borderRadius: '8px', border: '1px solid #d8e5da', background: 'white', fontSize: '13px' }}
            >
              {SOIL_OPTIONS.map((s) => <option key={s} value={s}>{s}</option>)}
            </select>
          </div>
          <div>
            <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#506158', marginBottom: '4px' }}>
              {t('farm.irrigation')}
            </label>
            <select
              value={customIrrigation}
              onChange={(e) => setCustomIrrigation(e.target.value)}
              style={{ width: '100%', padding: '8px 10px', borderRadius: '8px', border: '1px solid #d8e5da', background: 'white', fontSize: '13px' }}
            >
              {IRRIGATION_OPTIONS.map((i) => <option key={i} value={i}>{i}</option>)}
            </select>
          </div>
          <div>
            <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#506158', marginBottom: '4px' }}>
              {t('farm.state')}
            </label>
            <input
              type="text"
              value={customState}
              onChange={(e) => setCustomState(e.target.value)}
              style={{ width: '100%', padding: '8px 10px', borderRadius: '8px', border: '1px solid #d8e5da', fontSize: '13px' }}
            />
          </div>
          <div>
            <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#506158', marginBottom: '4px' }}>
              {t('farm.farmSize')} (Acres)
            </label>
            <input
              type="number"
              min="0.1"
              step="0.5"
              value={customAcres}
              onChange={(e) => setCustomAcres(e.target.value)}
              style={{ width: '100%', padding: '8px 10px', borderRadius: '8px', border: '1px solid #d8e5da', fontSize: '13px' }}
            />
          </div>
        </div>
      )}

      {/* Verdict Banner */}
      <div
        style={{
          background: boxStyle.bg,
          border: `1.5px solid ${boxStyle.border}`,
          borderRadius: '14px',
          padding: '18px 20px',
          marginBottom: '18px',
          display: 'flex',
          alignItems: 'center',
          justifyContent: 'space-between',
          flexWrap: 'wrap',
          gap: '12px'
        }}
      >
        <div>
          <div style={{ display: 'flex', alignItems: 'center', gap: '10px', marginBottom: '6px', flexWrap: 'wrap' }}>
            <Badge variant={badgeVariant}>
              {evaluation.verdictLabel}
              {evaluation.scorePct != null ? ` • ${evaluation.scorePct}%` : ''}
            </Badge>
          </div>
          <p style={{ margin: 0, color: boxStyle.color, fontSize: '14px', fontWeight: 600, lineHeight: 1.5 }}>
            {evaluation.summary}
          </p>
        </div>
      </div>

      {/* Saved Profile Snapshot Chips */}
      <div style={{ marginBottom: '18px' }}>
        <div style={{ fontSize: '12.5px', fontWeight: 700, color: '#506158', marginBottom: '8px', textTransform: 'uppercase', letterSpacing: '0.4px' }}>
          {t('seedGuide.yourFarmDetails')}
        </div>
        <div style={{ display: 'flex', flexWrap: 'wrap', gap: '8px' }}>
          <span className="ui-badge ui-badge--muted ui-badge--sm">
            <MapPin size={12} /> {t('farm.location')}: {evaluation.profileUsed.location || t('dashboard.dataUnavailable')}
          </span>
          <span className="ui-badge ui-badge--muted ui-badge--sm">
            <Layers size={12} /> {t('farm.soilType')}: {evaluation.profileUsed.soilType || t('dashboard.dataUnavailable')}
          </span>
          <span className="ui-badge ui-badge--muted ui-badge--sm">
            <Droplets size={12} /> {t('farm.irrigation')}: {evaluation.profileUsed.irrigationType || t('dashboard.dataUnavailable')}
          </span>
          <span className="ui-badge ui-badge--muted ui-badge--sm">
            <Ruler size={12} /> {t('farm.farmSize')}: {evaluation.profileUsed.farmSizeAcres ? `${evaluation.profileUsed.farmSizeAcres} Acres` : t('dashboard.dataUnavailable')}
          </span>
          {evaluation.profileUsed.soilPh != null && (
            <span className="ui-badge ui-badge--info ui-badge--sm">
              pH: {evaluation.profileUsed.soilPh}
            </span>
          )}
          {evaluation.profileUsed.activeCrops.length > 0 && (
            <span className="ui-badge ui-badge--success ui-badge--sm">
              <Sprout size={12} /> {evaluation.profileUsed.activeCrops.join(', ')}
            </span>
          )}
        </div>
      </div>

      {/* Rule-by-rule Reasoning List */}
      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(280px, 1fr))', gap: '12px' }}>
        {evaluation.reasons.map((item) => (
          <div
            key={item.key}
            style={{
              display: 'flex',
              alignItems: 'flex-start',
              gap: '10px',
              padding: '12px 14px',
              borderRadius: '12px',
              border: '1px solid #e5eee7',
              background: '#fbfefb'
            }}
          >
            {statusIcon(item.status)}
            <div>
              <div style={{ fontWeight: 700, fontSize: '13.5px', color: '#17351f', marginBottom: '3px' }}>
                {item.label}
              </div>
              <div style={{ fontSize: '13px', color: '#506158', lineHeight: 1.45 }}>
                {item.detail}
              </div>
            </div>
          </div>
        ))}
      </div>

      {evaluation.missingInputs.length > 0 && !useCustom && (
        <div
          style={{
            marginTop: '14px',
            padding: '10px 14px',
            borderRadius: '10px',
            background: '#f8fafc',
            border: '1px solid #e2e8f0',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'space-between',
            flexWrap: 'wrap',
            gap: '8px',
            fontSize: '13px',
            color: '#475569'
          }}
        >
          <span>
            <strong>{t('seedGuide.missingProfileNote')}:</strong> {evaluation.missingInputs.join(', ')}
          </span>
          <button
            type="button"
            onClick={() => navigate('/profile')}
            style={{ background: 'none', color: '#15803d', fontWeight: 700, padding: 0, textDecoration: 'underline' }}
          >
            {t('seedGuide.updateFarmLink')}
          </button>
        </div>
      )}
    </section>
  );
};

export default FarmSuitabilityCard;
