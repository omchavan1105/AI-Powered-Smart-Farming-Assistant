import React from 'react';
import {
  ArrowLeft,
  GitCompare,
  Sprout,
  Calendar,
  Thermometer,
  Globe2,
  Layers,
  Droplets,
  Bug,
  ShieldAlert,
  Wheat,
  PackageCheck,
  Clock,
  CheckCircle2,
  Info
} from 'lucide-react';
import { CROP_CATEGORIES } from '../../data/seedCropCatalog';
import { getLocalizedValue } from '../../services/seedCropEngine';
import { Badge, DataBadge } from '../ui';
import CropMarketPriceSection from './CropMarketPriceSection';
import FarmSuitabilityCard from './FarmSuitabilityCard';

const InfoItem = ({ label, value }) => (
  <div style={{ padding: '12px 14px', borderRadius: '12px', background: '#fbfefb', border: '1px solid #e5eee7' }}>
    <div style={{ fontSize: '12px', fontWeight: 700, color: '#627168', marginBottom: '4px', textTransform: 'uppercase', letterSpacing: '0.3px' }}>
      {label}
    </div>
    <div style={{ fontSize: '14px', color: '#17351f', lineHeight: 1.5, fontWeight: 500 }}>
      {value || '—'}
    </div>
  </div>
);

const SectionCard = ({ title, icon, children }) => (
  <section
    style={{
      background: 'white',
      borderRadius: '18px',
      border: '1px solid #d8e5da',
      padding: '26px',
      marginBottom: '24px'
    }}
  >
    <h2 style={{ margin: '0 0 18px 0', color: '#166534', fontSize: '20px', fontFamily: 'Manrope, sans-serif', display: 'flex', alignItems: 'center', gap: '9px' }}>
      {icon}
      <span>{title}</span>
    </h2>
    {children}
  </section>
);

const CropDetailView = ({
  crop,
  onBack,
  isInCompare,
  onToggleCompare,
  profile,
  activeCrops,
  latestSoil,
  lang,
  t
}) => {
  if (!crop) return null;

  const categoryObj = CROP_CATEGORIES.find((c) => c.id === crop.category);
  const categoryLabel = categoryObj ? getLocalizedValue(categoryObj.labels, lang) : crop.category;
  const localName = getLocalizedValue(crop.names, lang);
  const otherNames = [crop.names.en, crop.names.mr, crop.names.hi]
    .filter((v, idx, arr) => v && v !== localName && arr.indexOf(v) === idx)
    .join(' • ');

  return (
    <div>
      {/* Top Action Bar */}
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', flexWrap: 'wrap', gap: '12px', marginBottom: '20px' }}>
        <button
          type="button"
          onClick={onBack}
          className="secondary-btn"
          style={{ display: 'inline-flex', alignItems: 'center', gap: '8px', padding: '9px 16px', minHeight: '40px' }}
        >
          <ArrowLeft size={17} /> {t('seedGuide.backToList')}
        </button>

        <div style={{ display: 'flex', alignItems: 'center', gap: '10px', flexWrap: 'wrap' }}>
          <DataBadge
            type={crop.isReferenceCatalog ? 'rule-based' : 'cached'}
            customLabel={crop.isReferenceCatalog ? t('seedGuide.dataSourceRef') : t('seedGuide.dataSourceDb')}
          />
          <button
            type="button"
            onClick={() => onToggleCompare(crop)}
            className={isInCompare ? 'secondary-btn' : 'primary-btn'}
            style={{ display: 'inline-flex', alignItems: 'center', gap: '8px', padding: '9px 16px', minHeight: '40px' }}
          >
            <GitCompare size={16} />
            {isInCompare ? t('seedGuide.addedToCompare') : t('seedGuide.addToCompare')}
          </button>
        </div>
      </div>

      {/* Hero Summary Card — A. Basic Information */}
      <section
        style={{
          background: 'white',
          borderRadius: '20px',
          border: '1px solid #d8e5da',
          padding: '26px',
          marginBottom: '24px',
          boxShadow: '0 6px 20px rgba(22, 101, 52, 0.04)'
        }}
      >
        <div style={{ fontSize: '12px', fontWeight: 800, color: '#15803d', textTransform: 'uppercase', letterSpacing: '0.7px', marginBottom: '12px' }}>
          {t('seedGuide.secBasic')}
        </div>

        <div className="seed-hero-grid" style={{ display: 'grid', gridTemplateColumns: '260px 1fr', gap: '24px', alignItems: 'center', marginBottom: '22px' }}>
          <div style={{ borderRadius: '16px', overflow: 'hidden', border: '1px solid #e5eee7', background: '#f8fcf8' }}>
            <img
              src={crop.image}
              alt={localName}
              style={{ width: '100%', height: '175px', objectFit: 'cover', display: 'block' }}
            />
          </div>

          <div>
            <div style={{ display: 'flex', alignItems: 'center', gap: '10px', flexWrap: 'wrap', marginBottom: '6px' }}>
              <h1 style={{ margin: 0, color: '#166534', fontSize: '28px', fontFamily: 'Manrope, sans-serif' }}>
                {localName}
              </h1>
              <Badge variant="success" small>{categoryLabel}</Badge>
            </div>
            {otherNames && (
              <div style={{ fontSize: '14px', color: '#506158', fontWeight: 600, marginBottom: '6px' }}>
                {otherNames}
              </div>
            )}
            <div style={{ fontSize: '14px', color: '#627168', fontStyle: 'italic', marginBottom: '12px' }}>
              {t('seedGuide.scientificName')}: <strong>{crop.scientificName}</strong>
            </div>
            <p style={{ margin: '0 0 16px 0', color: '#35503e', fontSize: '15px', lineHeight: 1.6 }}>
              {getLocalizedValue(crop.shortDescription, lang)}
            </p>

            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(150px, 1fr))', gap: '10px' }}>
              <InfoItem label={t('seedGuide.seasonType')} value={(crop.season?.seasons || []).join(' / ')} />
              <InfoItem label={t('seedGuide.cropDuration')} value={crop.harvest?.durationDays?.label} />
              <InfoItem label={t('seedGuide.idealPh')} value={`${crop.soil?.phMin} – ${crop.soil?.phMax}`} />
              <InfoItem label={t('seedGuide.waterReq')} value={crop.waterAndFertilizer?.waterRequirementMm} />
            </div>
          </div>
        </div>

        {/* Varieties Sub-grid */}
        <h3 style={{ margin: '0 0 12px 0', fontSize: '16px', color: '#17351f' }}>
          {t('seedGuide.varieties')}
        </h3>
        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(220px, 1fr))', gap: '12px' }}>
          {(crop.seedInfo?.varieties || []).map((v) => (
            <div
              key={v.name}
              style={{
                padding: '13px 15px',
                borderRadius: '12px',
                border: '1px solid #dcfce7',
                background: '#f7fdf9'
              }}
            >
              <div style={{ fontWeight: 700, color: '#166534', fontSize: '14.5px', marginBottom: '4px' }}>
                {v.name}
              </div>
              <div style={{ fontSize: '12px', color: '#506158', fontWeight: 600, marginBottom: '4px' }}>
                {v.type}{v.durationDays ? ` • ${v.durationDays} days` : ''}
              </div>
              <div style={{ fontSize: '12.5px', color: '#627168', lineHeight: 1.4 }}>
                {v.traits}
              </div>
            </div>
          ))}
        </div>
      </section>

      {/* B. Growing Season & C. Soil Requirements (2-column) */}
      <div className="seed-two-col" style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '20px', marginBottom: '4px' }}>
        <SectionCard title={t('seedGuide.secSeason')} icon={<Calendar size={20} />}>
          <div style={{ display: 'flex', flexDirection: 'column', gap: '10px' }}>
            <InfoItem label={t('seedGuide.seasonType')} value={(crop.season?.seasons || []).join(', ')} />
            <InfoItem label={t('seedGuide.sowingMonths')} value={getLocalizedValue(crop.season?.bestSowingMonths, lang)} />
            <InfoItem label={t('seedGuide.temperature')} value={crop.season?.temperatureC?.label} />
            <InfoItem label={t('seedGuide.climate')} value={getLocalizedValue(crop.season?.climate, lang)} />
            <InfoItem label={t('seedGuide.regionalVariations')} value={getLocalizedValue(crop.season?.regionalVariations, lang)} />
          </div>
        </SectionCard>

        <SectionCard title={t('seedGuide.secSoil')} icon={<Layers size={20} />}>
          <div style={{ display: 'flex', flexDirection: 'column', gap: '10px' }}>
            <InfoItem label={t('seedGuide.soilTypes')} value={getLocalizedValue(crop.soil?.suitableTypesLabel, lang)} />
            <InfoItem label={t('seedGuide.idealPh')} value={`${crop.soil?.phMin} – ${crop.soil?.phMax}`} />
            <InfoItem label={t('seedGuide.soilPrep')} value={getLocalizedValue(crop.soil?.soilPreparation, lang)} />
            <InfoItem label={t('seedGuide.drainage')} value={getLocalizedValue(crop.soil?.drainage, lang)} />
          </div>
        </SectionCard>
      </div>

      {/* D. Seed Information */}
      <SectionCard title={t('seedGuide.secSeed')} icon={<Sprout size={20} />}>
        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(230px, 1fr))', gap: '12px' }}>
          <InfoItem label={t('seedGuide.seedRate')} value={getLocalizedValue(crop.seedInfo?.quantityPerAcre, lang)} />
          <InfoItem label={t('seedGuide.seedSpacing')} value={getLocalizedValue(crop.seedInfo?.spacing, lang)} />
          <InfoItem label={t('seedGuide.seedDepth')} value={getLocalizedValue(crop.seedInfo?.depth, lang)} />
          <InfoItem label={t('seedGuide.germination')} value={crop.seedInfo?.germinationDays?.label} />
          <InfoItem
            label={t('seedGuide.seedCostEst')}
            value={
              crop.seedInfo?.seedCostEstimate?.available
                ? `₹${crop.seedInfo.seedCostEstimate.minInrPerAcre.toLocaleString()} – ₹${crop.seedInfo.seedCostEstimate.maxInrPerAcre.toLocaleString()} (${getLocalizedValue(crop.seedInfo.seedCostEstimate.packNote, lang)})`
                : t('seedGuide.priceUnavailable')
            }
          />
        </div>
        <div style={{ marginTop: '12px' }}>
          <InfoItem label={t('seedGuide.seedTreatment')} value={getLocalizedValue(crop.seedInfo?.treatment, lang)} />
        </div>
      </SectionCard>

      {/* E. Complete 12-Step Growing Process Timeline */}
      <SectionCard title={t('seedGuide.secStages')} icon={<Clock size={20} />}>
        <div style={{ display: 'flex', flexDirection: 'column', gap: '14px', position: 'relative' }}>
          {(crop.growingStages || []).map((stage) => (
            <div
              key={stage.stageNumber}
              style={{
                display: 'grid',
                gridTemplateColumns: '42px 1fr',
                gap: '14px',
                alignItems: 'flex-start',
                padding: '14px 16px',
                borderRadius: '14px',
                border: '1px solid #e5eee7',
                background: '#fbfefb'
              }}
            >
              <div
                style={{
                  width: '38px',
                  height: '38px',
                  borderRadius: '50%',
                  background: '#166534',
                  color: 'white',
                  display: 'grid',
                  placeItems: 'center',
                  fontWeight: 800,
                  fontSize: '14px',
                  fontFamily: 'Manrope, sans-serif'
                }}
              >
                {stage.stageNumber}
              </div>
              <div>
                <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', flexWrap: 'wrap', gap: '8px', marginBottom: '5px' }}>
                  <strong style={{ fontSize: '15px', color: '#17351f' }}>
                    {getLocalizedValue(stage.title, lang)}
                  </strong>
                  <span style={{ fontSize: '12px', fontWeight: 700, padding: '3px 10px', borderRadius: '12px', background: '#dcfce7', color: '#166534' }}>
                    {stage.timing}
                  </span>
                </div>
                <p style={{ margin: 0, fontSize: '13.5px', color: '#506158', lineHeight: 1.55 }}>
                  {getLocalizedValue(stage.description, lang)}
                </p>
              </div>
            </div>
          ))}
        </div>
      </SectionCard>

      {/* F. Water & Fertilizer Management */}
      <SectionCard title={t('seedGuide.secWaterFert')} icon={<Droplets size={20} />}>
        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(250px, 1fr))', gap: '12px', marginBottom: '14px' }}>
          <InfoItem label={t('seedGuide.waterReq')} value={getLocalizedValue(crop.waterAndFertilizer?.waterLabel, lang)} />
          <InfoItem label={t('seedGuide.irrigationMethods')} value={getLocalizedValue(crop.waterAndFertilizer?.irrigationMethods, lang)} />
          <InfoItem label={t('seedGuide.organicOptions')} value={getLocalizedValue(crop.waterAndFertilizer?.organicOptions, lang)} />
          <InfoItem label={t('seedGuide.keyNutrients')} value={getLocalizedValue(crop.waterAndFertilizer?.importantNutrients, lang)} />
        </div>
        <InfoItem label={t('seedGuide.fertilizerRec')} value={getLocalizedValue(crop.waterAndFertilizer?.fertilizerRecommendation, lang)} />
        <div style={{ marginTop: '10px', padding: '10px 14px', borderRadius: '10px', background: '#eff6ff', border: '1px solid #bfdbfe', fontSize: '12.5px', color: '#1e40af', display: 'flex', alignItems: 'center', gap: '8px' }}>
          <Info size={15} style={{ flexShrink: 0 }} />
          <span>{t('seedGuide.fertilizerDisclaimer')}</span>
        </div>
      </SectionCard>

      {/* G. Disease & Pest Information */}
      <SectionCard title={t('seedGuide.secPestDisease')} icon={<Bug size={20} />}>
        <div className="seed-two-col" style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '20px' }}>
          {/* Diseases */}
          <div>
            <h3 style={{ margin: '0 0 12px 0', fontSize: '16px', color: '#991b1b', display: 'flex', alignItems: 'center', gap: '6px' }}>
              <ShieldAlert size={17} /> {t('seedGuide.diseases')}
            </h3>
            <div style={{ display: 'flex', flexDirection: 'column', gap: '12px' }}>
              {(crop.pestsAndDiseases?.diseases || []).map((dis, i) => (
                <div key={i} style={{ padding: '14px', borderRadius: '12px', border: '1px solid #fecaca', background: '#fef2f2' }}>
                  <div style={{ fontWeight: 700, fontSize: '14.5px', color: '#991b1b', marginBottom: '6px' }}>
                    {getLocalizedValue(dis.name, lang)}
                  </div>
                  <div style={{ fontSize: '13px', color: '#450a0a', lineHeight: 1.5 }}>
                    <div><strong>{t('seedGuide.symptoms')}:</strong> {getLocalizedValue(dis.symptoms, lang)}</div>
                    <div style={{ marginTop: '4px' }}><strong>{t('seedGuide.prevention')}:</strong> {getLocalizedValue(dis.prevention, lang)}</div>
                    <div style={{ marginTop: '4px' }}><strong>{t('seedGuide.management')}:</strong> {getLocalizedValue(dis.management, lang)}</div>
                  </div>
                </div>
              ))}
            </div>
          </div>

          {/* Pests */}
          <div>
            <h3 style={{ margin: '0 0 12px 0', fontSize: '16px', color: '#92400e', display: 'flex', alignItems: 'center', gap: '6px' }}>
              <Bug size={17} /> {t('seedGuide.pests')}
            </h3>
            <div style={{ display: 'flex', flexDirection: 'column', gap: '12px' }}>
              {(crop.pestsAndDiseases?.pests || []).map((pest, i) => (
                <div key={i} style={{ padding: '14px', borderRadius: '12px', border: '1px solid #fde68a', background: '#fffbeb' }}>
                  <div style={{ fontWeight: 700, fontSize: '14.5px', color: '#92400e', marginBottom: '6px' }}>
                    {getLocalizedValue(pest.name, lang)}
                  </div>
                  <div style={{ fontSize: '13px', color: '#451a03', lineHeight: 1.5 }}>
                    <div><strong>{t('seedGuide.symptoms')}:</strong> {getLocalizedValue(pest.symptoms, lang)}</div>
                    <div style={{ marginTop: '4px' }}><strong>{t('seedGuide.prevention')}:</strong> {getLocalizedValue(pest.prevention, lang)}</div>
                    <div style={{ marginTop: '4px' }}><strong>{t('seedGuide.management')}:</strong> {getLocalizedValue(pest.management, lang)}</div>
                  </div>
                </div>
              ))}
            </div>
          </div>
        </div>
      </SectionCard>

      {/* H. Harvest & Storage Information */}
      <SectionCard title={t('seedGuide.secHarvest')} icon={<PackageCheck size={20} />}>
        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(240px, 1fr))', gap: '12px' }}>
          <InfoItem label={t('seedGuide.cropDuration')} value={crop.harvest?.durationDays?.label} />
          <InfoItem label={t('seedGuide.expectedYield')} value={getLocalizedValue(crop.harvest?.expectedYieldPerAcre, lang)} />
          <InfoItem label={t('seedGuide.harvestIndicators')} value={getLocalizedValue(crop.harvest?.indicators, lang)} />
          <InfoItem label={t('seedGuide.storage')} value={getLocalizedValue(crop.harvest?.storageInstructions, lang)} />
        </div>
      </SectionCard>

      {/* 4. Crop Market Price Section */}
      <CropMarketPriceSection crop={crop} lang={lang} t={t} />

      {/* 6. Smart Crop Planning ("Is This Crop Suitable for My Farm?") */}
      <FarmSuitabilityCard
        crop={crop}
        profile={profile}
        activeCrops={activeCrops}
        latestSoil={latestSoil}
        lang={lang}
        t={t}
      />

      <div style={{ fontSize: '12px', color: '#627168', textAlign: 'right', paddingBottom: '12px' }}>
        <CheckCircle2 size={12} style={{ verticalAlign: 'middle', marginRight: '4px', color: '#15803d' }} />
        {crop.sourceReference}
      </div>

      <style>{`
        @media (max-width: 820px) {
          .seed-hero-grid {
            grid-template-columns: 1fr !important;
          }
          .seed-two-col {
            grid-template-columns: 1fr !important;
          }
        }
      `}</style>
    </div>
  );
};

export default CropDetailView;
