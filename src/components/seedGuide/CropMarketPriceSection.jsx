import React, { useState, useEffect } from 'react';
import { IndianRupee, Info, AlertTriangle, Loader2, Store, Calendar } from 'lucide-react';
import { seedCropService } from '../../services/seedCropService';
import { getLocalizedValue } from '../../services/seedCropEngine';
import { DataBadge } from '../ui';

const CropMarketPriceSection = ({ crop, lang, t }) => {
  const [selectedState, setSelectedState] = useState('');
  const [selectedDistrict, setSelectedDistrict] = useState('');
  const [selectedMarket, setSelectedMarket] = useState('');
  const [includeDemoSample, setIncludeDemoSample] = useState(false);

  const [marketResult, setMarketResult] = useState({
    records: [],
    allCropRecordsCount: 0,
    availableStates: [],
    availableDistricts: [],
    availableMarkets: [],
    isUnavailable: true,
    hasDemoRecords: false,
    hasDatabaseSnapshot: false
  });
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    setSelectedState('');
    setSelectedDistrict('');
    setSelectedMarket('');
  }, [crop.slug]);

  useEffect(() => {
    let active = true;
    const loadPrices = async () => {
      setLoading(true);
      try {
        const res = await seedCropService.getCropMarketPrices(crop.slug, {
          state: selectedState,
          district: selectedDistrict,
          market: selectedMarket,
          includeDemoSample
        });
        if (active) setMarketResult(res);
      } finally {
        if (active) setLoading(false);
      }
    };
    loadPrices();
    return () => { active = false; };
  }, [crop.slug, selectedState, selectedDistrict, selectedMarket, includeDemoSample]);

  const seedEst = crop.seedInfo?.seedCostEstimate;
  const retailPrices = seedEst?.retailPrices || [];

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
      <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', flexWrap: 'wrap', gap: '10px', marginBottom: '18px' }}>
        <h2 style={{ margin: 0, color: '#166534', fontSize: '20px', fontFamily: 'Manrope, sans-serif', display: 'flex', alignItems: 'center', gap: '8px' }}>
          <IndianRupee size={20} /> {t('seedGuide.secMarketPrice')}
        </h2>
      </div>

      {/* 1. Seed Purchase Price */}
      <div style={{ marginBottom: '26px', padding: '18px', borderRadius: '14px', background: '#fbfefb', border: '1px solid #e5eee7' }}>
        <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', flexWrap: 'wrap', gap: '8px', marginBottom: '12px' }}>
          <h3 style={{ margin: 0, fontSize: '16px', color: '#17351f' }}>
            {t('seedGuide.seedPurchasePrice')}
          </h3>
          <DataBadge
            type={seedEst?.available ? 'sample' : 'missing'}
            customLabel={seedEst?.available ? t('seedGuide.indicativeBadge') : t('seedGuide.priceUnavailable')}
          />
        </div>

        {seedEst?.available ? (
          <>
            <p style={{ margin: '0 0 12px 0', fontSize: '13.5px', color: '#35503e', fontWeight: 600 }}>
              {t('seedGuide.seedCostEst')}: ₹{seedEst.minInrPerAcre.toLocaleString()} – ₹{seedEst.maxInrPerAcre.toLocaleString()} •{' '}
              <span style={{ fontWeight: 400, color: '#627168' }}>{getLocalizedValue(seedEst.packNote, lang)}</span>
            </p>
            {retailPrices.length > 0 && (
              <div style={{ overflowX: 'auto' }}>
                <table style={{ width: '100%', borderCollapse: 'collapse', textAlign: 'left', fontSize: '13.5px' }}>
                  <thead>
                    <tr style={{ background: '#f0fdf4', color: '#166534', borderBottom: '1px solid #dcfce7' }}>
                      <th style={{ padding: '10px 12px' }}>{t('seedGuide.varietyCol')}</th>
                      <th style={{ padding: '10px 12px' }}>{t('seedGuide.packSizeCol')}</th>
                      <th style={{ padding: '10px 12px' }}>{t('seedGuide.approxPriceCol')}</th>
                      <th style={{ padding: '10px 12px' }}>{t('seedGuide.sourceCol')}</th>
                    </tr>
                  </thead>
                  <tbody>
                    {retailPrices.map((row, i) => (
                      <tr key={i} style={{ borderBottom: '1px solid #eef4ef' }}>
                        <td style={{ padding: '10px 12px', fontWeight: 600, color: '#17351f' }}>{row.variety}</td>
                        <td style={{ padding: '10px 12px', color: '#506158' }}>{row.packSize}</td>
                        <td style={{ padding: '10px 12px', fontWeight: 700, color: '#166534' }}>
                          ~₹{row.approxPriceInr.toLocaleString()} <span style={{ fontWeight: 400, fontSize: '12px', color: '#627168' }}>({row.unit})</span>
                        </td>
                        <td style={{ padding: '10px 12px', color: '#627168', fontSize: '12.5px' }}>{row.note}</td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            )}
          </>
        ) : (
          <div style={{ padding: '16px', textAlign: 'center', color: '#627168', fontSize: '14px' }}>
            {t('seedGuide.priceUnavailable')}
          </div>
        )}
      </div>

      {/* 2. Harvested Crop Market Price (APMC Mandi) */}
      <div style={{ padding: '18px', borderRadius: '14px', background: '#fbfefb', border: '1px solid #e5eee7' }}>
        <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', flexWrap: 'wrap', gap: '8px', marginBottom: '12px' }}>
          <h3 style={{ margin: 0, fontSize: '16px', color: '#17351f', display: 'flex', alignItems: 'center', gap: '7px' }}>
            <Store size={17} style={{ color: '#166534' }} /> {t('seedGuide.harvestMandiPrice')}
          </h3>
          {marketResult.hasDatabaseSnapshot ? (
            <DataBadge type="cached" customLabel={t('seedGuide.dbSnapshotBadge')} />
          ) : marketResult.hasDemoRecords ? (
            <DataBadge type="sample" customLabel={t('seedGuide.demoSampleBadge')} />
          ) : (
            <DataBadge type="missing" customLabel={t('seedGuide.priceUnavailable')} />
          )}
        </div>

        {/* Strict Provenance Banner */}
        <div
          style={{
            background: '#fffbeb',
            border: '1px solid #fde68a',
            padding: '10px 14px',
            borderRadius: '10px',
            marginBottom: '14px',
            fontSize: '12.5px',
            color: '#92400e',
            display: 'flex',
            alignItems: 'center',
            gap: '8px'
          }}
        >
          <Info size={15} style={{ flexShrink: 0 }} />
          <span>{t('seedGuide.mandiDisclaimer')}</span>
        </div>

        {/* State / District / Market Selectors + Demo Opt-In */}
        <div style={{ display: 'flex', flexWrap: 'wrap', gap: '10px', alignItems: 'center', marginBottom: '14px' }}>
          <select
            value={selectedState}
            disabled={marketResult.availableStates.length === 0}
            onChange={(e) => {
              setSelectedState(e.target.value);
              setSelectedDistrict('');
              setSelectedMarket('');
            }}
            aria-label={t('seedGuide.selectState')}
            style={{ padding: '8px 12px', borderRadius: '8px', border: '1px solid #d8e5da', background: 'white', fontSize: '13px', minWidth: '140px' }}
          >
            <option value="">{t('seedGuide.selectState')}</option>
            {marketResult.availableStates.map((st) => <option key={st} value={st}>{st}</option>)}
          </select>

          <select
            value={selectedDistrict}
            disabled={marketResult.availableDistricts.length === 0}
            onChange={(e) => {
              setSelectedDistrict(e.target.value);
              setSelectedMarket('');
            }}
            aria-label={t('seedGuide.selectDistrict')}
            style={{ padding: '8px 12px', borderRadius: '8px', border: '1px solid #d8e5da', background: 'white', fontSize: '13px', minWidth: '140px' }}
          >
            <option value="">{t('seedGuide.selectDistrict')}</option>
            {marketResult.availableDistricts.map((dist) => <option key={dist} value={dist}>{dist}</option>)}
          </select>

          <select
            value={selectedMarket}
            disabled={marketResult.availableMarkets.length === 0}
            onChange={(e) => setSelectedMarket(e.target.value)}
            aria-label={t('seedGuide.selectMarket')}
            style={{ padding: '8px 12px', borderRadius: '8px', border: '1px solid #d8e5da', background: 'white', fontSize: '13px', minWidth: '160px' }}
          >
            <option value="">{t('seedGuide.selectMarket')}</option>
            {marketResult.availableMarkets.map((mkt) => <option key={mkt} value={mkt}>{mkt}</option>)}
          </select>

          {!marketResult.hasDatabaseSnapshot && (
            <label style={{ display: 'inline-flex', alignItems: 'center', gap: '6px', fontSize: '12.5px', color: '#506158', cursor: 'pointer', marginLeft: 'auto' }}>
              <input
                type="checkbox"
                checked={includeDemoSample}
                onChange={(e) => setIncludeDemoSample(e.target.checked)}
              />
              <span>{t('seedGuide.showDemoToggle')}</span>
            </label>
          )}
        </div>

        {loading ? (
          <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'center', gap: '8px', padding: '24px', color: '#166534' }}>
            <Loader2 size={18} style={{ animation: 'spin 1s linear infinite' }} />
            <span>{t('common.loading')}</span>
          </div>
        ) : marketResult.isUnavailable ? (
          <div style={{ padding: '24px 16px', textAlign: 'center', background: 'white', borderRadius: '10px', border: '1px dashed #d8e5da', color: '#627168' }}>
            <AlertTriangle size={28} style={{ color: '#94a3b8', marginBottom: '6px' }} />
            <div style={{ fontWeight: 700, color: '#334155', fontSize: '14.5px' }}>
              {t('seedGuide.priceUnavailable')}
            </div>
          </div>
        ) : (
          <div style={{ overflowX: 'auto' }}>
            <table style={{ width: '100%', borderCollapse: 'collapse', textAlign: 'left', fontSize: '13.5px' }}>
              <thead>
                <tr style={{ background: '#f0fdf4', color: '#166534', borderBottom: '1px solid #dcfce7' }}>
                  <th style={{ padding: '10px 12px' }}>{t('seedGuide.marketCol')}</th>
                  <th style={{ padding: '10px 12px' }}>{t('seedGuide.locationCol')}</th>
                  <th style={{ padding: '10px 12px' }}>{t('seedGuide.modalPriceCol')}</th>
                  <th style={{ padding: '10px 12px' }}>{t('seedGuide.rangeCol')}</th>
                  <th style={{ padding: '10px 12px' }}>{t('seedGuide.updatedCol')}</th>
                </tr>
              </thead>
              <tbody>
                {marketResult.records.map((rec) => (
                  <tr key={rec.id} style={{ borderBottom: '1px solid #eef4ef' }}>
                    <td style={{ padding: '10px 12px', fontWeight: 700, color: '#17351f' }}>{rec.market}</td>
                    <td style={{ padding: '10px 12px', color: '#506158' }}>
                      {[rec.district, rec.state].filter(Boolean).join(', ') || '—'}
                    </td>
                    <td style={{ padding: '10px 12px', fontWeight: 700, color: '#166534' }}>
                      {rec.modalPrice != null ? `₹${rec.modalPrice.toLocaleString()}` : '—'}{' '}
                      <span style={{ fontWeight: 400, fontSize: '12px', color: '#627168' }}>({rec.unit})</span>
                    </td>
                    <td style={{ padding: '10px 12px', color: '#506158' }}>
                      {rec.minPrice != null && rec.maxPrice != null
                        ? `₹${rec.minPrice.toLocaleString()} – ₹${rec.maxPrice.toLocaleString()}`
                        : '—'}
                    </td>
                    <td style={{ padding: '10px 12px', fontSize: '12px', color: '#506158' }}>
                      <div style={{ display: 'flex', alignItems: 'center', gap: '4px', fontWeight: 600, color: '#17351f' }}>
                        <Calendar size={12} /> {rec.recordedDate || '—'}
                      </div>
                      <span>{rec.source} • {rec.isDemo ? 'Demo Sample' : 'Verified DB Snapshot'}</span>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        )}
      </div>
    </section>
  );
};

export default CropMarketPriceSection;
