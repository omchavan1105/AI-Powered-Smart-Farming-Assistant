import React, { useState, useEffect, useMemo, useCallback } from 'react';
import { useLanguage } from '../context/LanguageContext';
import { marketService } from '../services/marketService';
import { buildMarketComparison } from '../services/marketAnalytics';
import {
  TrendingUp,
  TrendingDown,
  Minus,
  Search,
  RefreshCw,
  AlertTriangle,
  Loader2,
  ShieldCheck,
  Building2,
  Calendar,
  MapPin,
  BarChart3,
  ArrowUpRight,
  RotateCcw,
  Clock,
} from 'lucide-react';

function formatTimestamp(isoStr) {
  if (!isoStr) return 'Not synced yet';
  try {
    return new Date(isoStr).toLocaleString('en-IN', {
      dateStyle: 'medium',
      timeStyle: 'short',
    });
  } catch {
    return isoStr;
  }
}

/**
 * Lightweight SVG Modal Price History Chart for genuine daily mandi records.
 */
const ModalPriceHistoryChart = ({ timeline = [], unit = '₹/Quintal' }) => {
  if (!timeline || timeline.length === 0) {
    return null;
  }

  if (timeline.length === 1) {
    const pt = timeline[0];
    return (
      <div
        style={{
          background: '#f8fafc',
          border: '1px dashed #cbd5e1',
          borderRadius: '12px',
          padding: '20px',
          textAlign: 'center',
          color: '#475569',
          fontSize: '13px',
        }}
      >
        Only 1 arrival date ({pt.arrival_date}) is stored for{' '}
        <strong>
          {pt.commodity} ({pt.variety})
        </strong>{' '}
        at <strong>{pt.market}</strong> (Modal: ₹{Number(pt.modal_price).toLocaleString('en-IN')} {unit}).
        Multi-day trend charts appear automatically once subsequent daily arrivals are synced.
      </div>
    );
  }

  const width = 620;
  const height = 210;
  const padL = 56;
  const padR = 20;
  const padT = 20;
  const padB = 34;
  const innerW = width - padL - padR;
  const innerH = height - padT - padB;

  const modals = timeline.map((d) => Number(d.modal_price));
  const rawMin = Math.min(...modals);
  const rawMax = Math.max(...modals);
  const padVal = Math.max((rawMax - rawMin) * 0.15, 50);
  const minVal = Math.max(0, Math.floor(rawMin - padVal));
  const maxVal = Math.ceil(rawMax + padVal);
  const span = Math.max(maxVal - minVal, 1);

  const points = timeline.map((d, i) => {
    const x = padL + (i / (timeline.length - 1)) * innerW;
    const y = padT + innerH - ((Number(d.modal_price) - minVal) / span) * innerH;
    return { ...d, x, y };
  });

  const polylinePoints = points.map((p) => `${p.x.toFixed(1)},${p.y.toFixed(1)}`).join(' ');
  const yTicks = [minVal, Math.round((minVal + maxVal) / 2), maxVal];

  return (
    <div style={{ width: '100%', overflowX: 'auto' }}>
      <svg
        viewBox={`0 0 ${width} ${height}`}
        style={{ width: '100%', minWidth: '420px', maxHeight: '220px', display: 'block' }}
        role="img"
        aria-label="Daily Modal Price History Chart"
      >
        {yTicks.map((tick, idx) => {
          const y = padT + innerH - ((tick - minVal) / span) * innerH;
          return (
            <g key={idx}>
              <line x1={padL} y1={y} x2={width - padR} y2={y} stroke="#e2e8f0" strokeDasharray="3 3" />
              <text x={padL - 8} y={y + 4} textAnchor="end" fontSize="10" fill="#64748b">
                ₹{tick.toLocaleString('en-IN')}
              </text>
            </g>
          );
        })}

        <polyline
          fill="none"
          stroke="#166534"
          strokeWidth="2.5"
          strokeLinecap="round"
          strokeLinejoin="round"
          points={polylinePoints}
        />

        {points.map((pt, idx) => {
          const showLabel =
            idx === 0 ||
            idx === points.length - 1 ||
            points.length <= 7 ||
            idx % Math.ceil(points.length / 6) === 0;
          return (
            <g key={pt.arrival_date}>
              <circle cx={pt.x} cy={pt.y} r="4.5" fill="#15803d" stroke="#ffffff" strokeWidth="1.5">
                <title>{`${pt.arrival_date}: Modal ₹${Number(pt.modal_price).toLocaleString('en-IN')} (${unit})`}</title>
              </circle>
              {showLabel && (
                <text x={pt.x} y={height - 10} textAnchor="middle" fontSize="10" fill="#64748b">
                  {pt.arrival_date.slice(5)}
                </text>
              )}
            </g>
          );
        })}
      </svg>
    </div>
  );
};

const selectStyle = {
  padding: '10px 12px',
  borderRadius: '10px',
  border: '1px solid #d8e5da',
  background: 'white',
  color: '#17351f',
  fontSize: '13px',
  fontWeight: '500',
  minWidth: '150px',
  flex: '1 1 160px',
  outline: 'none',
};

const MarketPrices = () => {
  const { t } = useLanguage();
  const [dashboardData, setDashboardData] = useState({
    latestItems: [],
    historyBySeries: {},
    syncStatus: null,
    freshness: null,
  });
  const [loading, setLoading] = useState(true);
  const [syncing, setSyncing] = useState(false);
  const [errorMsg, setErrorMsg] = useState('');
  const [syncFeedback, setSyncFeedback] = useState(null);

  // Filters
  const [searchTerm, setSearchTerm] = useState('');
  const [selectedState, setSelectedState] = useState('');
  const [selectedDistrict, setSelectedDistrict] = useState('');
  const [selectedMarket, setSelectedMarket] = useState('');
  const [selectedCommodity, setSelectedCommodity] = useState('');
  const [selectedVariety, setSelectedVariety] = useState('');

  // Active series selection
  const [selectedItem, setSelectedItem] = useState(null);
  const [compareExactVariety, setCompareExactVariety] = useState(false);

  const loadMarketData = useCallback(async () => {
    setLoading(true);
    setErrorMsg('');
    try {
      const result = await marketService.getMarketDashboardData({ limit: 1000 });
      setDashboardData(result);
      if (result.latestItems.length > 0) {
        setSelectedItem((prev) => {
          if (prev) {
            const match = result.latestItems.find((i) => i.seriesKey === prev.seriesKey);
            if (match) return match;
          }
          return result.latestItems[0];
        });
      } else {
        setSelectedItem(null);
      }
    } catch (err) {
      console.error('Market data load error:', err);
      setErrorMsg(err?.message || t('market.errorLoading'));
    } finally {
      setLoading(false);
    }
  }, [t]);

  useEffect(() => {
    loadMarketData();
  }, [loadMarketData]);

  const handleManualSync = async () => {
    setSyncing(true);
    setSyncFeedback(null);
    try {
      const res = await marketService.syncMarketPrices({
        state: selectedState,
        district: selectedDistrict,
        market: selectedMarket,
        commodity: selectedCommodity,
        forceRefresh: true,
        action: 'sync',
      });
      await loadMarketData();
      const upserted = res?.syncResult?.recordsUpserted ?? 0;
      setSyncFeedback({
        type: 'success',
        message:
          upserted > 0
            ? `Synced ${upserted} verified AGMARKNET records (latest arrival: ${res?.syncResult?.latestArrivalDate || 'updated'}).`
            : res?.syncResult?.message || 'AGMARKNET sync checked. Existing verified records preserved.',
      });
    } catch (err) {
      setSyncFeedback({
        type: 'error',
        message: err?.message || 'Live AGMARKNET sync failed. Existing verified records were preserved.',
      });
      await loadMarketData();
    } finally {
      setSyncing(false);
    }
  };

  const resetFilters = () => {
    setSearchTerm('');
    setSelectedState('');
    setSelectedDistrict('');
    setSelectedMarket('');
    setSelectedCommodity('');
    setSelectedVariety('');
  };

  const allItems = dashboardData.latestItems || [];

  // Dynamic cascading option lists
  const stateOptions = useMemo(
    () => [...new Set(allItems.map((i) => i.state).filter(Boolean))].sort(),
    [allItems]
  );

  const districtOptions = useMemo(() => {
    const scoped = selectedState ? allItems.filter((i) => i.state === selectedState) : allItems;
    return [...new Set(scoped.map((i) => i.district).filter(Boolean))].sort();
  }, [allItems, selectedState]);

  const marketOptions = useMemo(() => {
    let scoped = allItems;
    if (selectedState) scoped = scoped.filter((i) => i.state === selectedState);
    if (selectedDistrict) scoped = scoped.filter((i) => i.district === selectedDistrict);
    return [...new Set(scoped.map((i) => i.market).filter(Boolean))].sort();
  }, [allItems, selectedState, selectedDistrict]);

  const commodityOptions = useMemo(
    () => [...new Set(allItems.map((i) => i.commodity).filter(Boolean))].sort(),
    [allItems]
  );

  const varietyOptions = useMemo(() => {
    const scoped = selectedCommodity
      ? allItems.filter((i) => i.commodity === selectedCommodity)
      : allItems;
    return [...new Set(scoped.map((i) => i.variety).filter(Boolean))].sort();
  }, [allItems, selectedCommodity]);

  const filteredItems = useMemo(() => {
    const q = searchTerm.trim().toLowerCase();
    return allItems.filter((item) => {
      if (selectedState && item.state !== selectedState) return false;
      if (selectedDistrict && item.district !== selectedDistrict) return false;
      if (selectedMarket && item.market !== selectedMarket) return false;
      if (selectedCommodity && item.commodity !== selectedCommodity) return false;
      if (selectedVariety && item.variety !== selectedVariety) return false;
      if (q) {
        const hay = [item.commodity, item.variety, item.market, item.district, item.state]
          .filter(Boolean)
          .join(' ')
          .toLowerCase();
        if (!hay.includes(q)) return false;
      }
      return true;
    });
  }, [allItems, searchTerm, selectedState, selectedDistrict, selectedMarket, selectedCommodity, selectedVariety]);

  // Keep selected item synced with visible filter results if needed
  const activeItem =
    selectedItem && filteredItems.some((i) => i.seriesKey === selectedItem.seriesKey)
      ? selectedItem
      : filteredItems[0] || null;

  const activeTimeline = useMemo(() => {
    if (!activeItem) return [];
    return dashboardData.historyBySeries?.[activeItem.seriesKey] || [];
  }, [activeItem, dashboardData.historyBySeries]);

  const comparisonMandis = useMemo(() => {
    if (!activeItem) return [];
    return buildMarketComparison(
      allItems,
      activeItem.commodity,
      compareExactVariety ? activeItem.variety : ''
    );
  }, [allItems, activeItem, compareExactVariety]);

  const highestMandi = comparisonMandis[0] || null;
  const lowestMandi = comparisonMandis.length > 0 ? comparisonMandis[comparisonMandis.length - 1] : null;
  const mandiSpread =
    highestMandi && lowestMandi
      ? Math.max(0, Number(highestMandi.currentPrice) - Number(lowestMandi.currentPrice))
      : 0;

  if (loading) {
    return (
      <div style={{ display: 'flex', justifyContent: 'center', alignItems: 'center', minHeight: '320px', gap: '10px', color: '#166534' }}>
        <Loader2 size={24} style={{ animation: 'spin 1s linear infinite' }} />
        <span>{t('common.loading')}</span>
      </div>
    );
  }

  if (errorMsg) {
    return (
      <div style={{ maxWidth: '640px', margin: '50px auto', textAlign: 'center' }}>
        <div style={{ background: '#fef2f2', padding: '36px', borderRadius: '16px', border: '1px solid #fecaca' }}>
          <AlertTriangle size={44} style={{ color: '#b91c1c', marginBottom: '12px' }} />
          <h2 style={{ color: '#991b1b', margin: '0 0 8px 0' }}>{t('market.errorLoading')}</h2>
          <p style={{ color: '#7f1d1d', fontSize: '14px', margin: '0 0 18px 0' }}>{errorMsg}</p>
          <button onClick={loadMarketData} className="primary-btn" style={{ display: 'inline-flex', alignItems: 'center', gap: '8px' }}>
            <RefreshCw size={16} /> {t('common.retry')}
          </button>
        </div>
      </div>
    );
  }

  const syncStatus = dashboardData.syncStatus;
  const freshness = dashboardData.freshness;

  return (
    <div style={{ maxWidth: '1160px', margin: '0 auto', paddingBottom: '36px' }}>
      {/* Page Header */}
      <header style={{ marginBottom: '22px', display: 'flex', alignItems: 'flex-start', justifyContent: 'space-between', flexWrap: 'wrap', gap: '14px' }}>
        <div>
          <h1 style={{ color: '#166534', margin: '0 0 6px 0', fontFamily: 'Manrope, sans-serif' }}>
            {t('market.title')}
          </h1>
          <p style={{ margin: 0, color: '#627168', fontSize: '14px' }}>{t('market.subtitle')}</p>
        </div>

        <div style={{ display: 'flex', alignItems: 'center', gap: '8px', flexWrap: 'wrap' }}>
          <span
            style={{
              background: '#ecfdf5',
              color: '#065f46',
              border: '1px solid #a7f3d0',
              padding: '6px 12px',
              borderRadius: '20px',
              fontSize: '12px',
              fontWeight: '700',
              display: 'inline-flex',
              alignItems: 'center',
              gap: '5px',
            }}
          >
            <Building2 size={13} />
            {t('market.officialSource')}
          </span>

          {freshness?.latestArrivalDate && (
            <span
              style={{
                background: freshness.isOutdated ? '#fffbeb' : '#f0fdf4',
                color: freshness.isOutdated ? '#b45309' : '#166534',
                border: `1px solid ${freshness.isOutdated ? '#fde68a' : '#bbf7d0'}`,
                padding: '6px 12px',
                borderRadius: '20px',
                fontSize: '12px',
                fontWeight: '600',
                display: 'inline-flex',
                alignItems: 'center',
                gap: '5px',
              }}
            >
              <Calendar size={13} />
              {t('market.latestArrivalDate')}: {freshness.latestArrivalDate}
            </span>
          )}

          <button
            onClick={handleManualSync}
            disabled={syncing}
            className="primary-btn"
            style={{
              display: 'inline-flex',
              alignItems: 'center',
              gap: '6px',
              padding: '8px 14px',
              fontSize: '13px',
              cursor: syncing ? 'not-allowed' : 'pointer',
              opacity: syncing ? 0.75 : 1,
            }}
          >
            <RefreshCw size={14} style={syncing ? { animation: 'spin 1s linear infinite' } : undefined} />
            {syncing ? t('market.syncing') : t('market.syncNow')}
          </button>
        </div>
      </header>

      {/* Sync Timestamp & Automatic Schedule Strip */}
      <div
        style={{
          display: 'flex',
          alignItems: 'center',
          justifyContent: 'space-between',
          flexWrap: 'wrap',
          gap: '10px',
          background: '#f8fafc',
          border: '1px solid #e2e8f0',
          borderRadius: '12px',
          padding: '10px 14px',
          marginBottom: '14px',
          fontSize: '12px',
          color: '#475569',
        }}
      >
        <div style={{ display: 'flex', alignItems: 'center', gap: '8px', flexWrap: 'wrap' }}>
          <Clock size={14} color="#166534" />
          <span>
            <strong>{t('market.lastSynced')}:</strong> {formatTimestamp(syncStatus?.last_successful_at)}
          </span>
          <span>•</span>
          <span>
            <strong>Resource ID:</strong> 9ef84268-d588-465a-a308-a864a43d0070
          </span>
          <span>•</span>
          <span>Auto-sync schedule: every 6 hours</span>
        </div>
        <div>
          <strong>Records shown:</strong> {filteredItems.length} series ({allItems.length} total)
        </div>
      </div>

      {/* Sync Feedback Banner */}
      {syncFeedback && (
        <div
          style={{
            background: syncFeedback.type === 'success' ? '#ecfdf5' : '#fef2f2',
            border: `1px solid ${syncFeedback.type === 'success' ? '#a7f3d0' : '#fecaca'}`,
            color: syncFeedback.type === 'success' ? '#065f46' : '#991b1b',
            padding: '12px 16px',
            borderRadius: '12px',
            marginBottom: '14px',
            fontSize: '13px',
            display: 'flex',
            alignItems: 'center',
            gap: '8px',
          }}
        >
          <AlertTriangle size={16} style={{ flexShrink: 0 }} />
          <span>{syncFeedback.message}</span>
        </div>
      )}

      {/* Outdated-data Warning Banner */}
      {allItems.length > 0 && freshness?.isOutdated && (
        <div
          style={{
            background: '#fffbeb',
            border: '1px solid #fde68a',
            padding: '11px 15px',
            borderRadius: '12px',
            marginBottom: '16px',
            fontSize: '13px',
            color: '#92400e',
            display: 'flex',
            alignItems: 'center',
            gap: '8px',
          }}
        >
          <AlertTriangle size={16} style={{ flexShrink: 0 }} />
          <span>
            {t('market.outdatedWarning')
              .replace('{date}', freshness.latestArrivalDate || 'N/A')
              .replace('{today}', freshness.todayISO || '')}
          </span>
        </div>
      )}

      {/* Empty Database State (honest when no verified government data exists yet) */}
      {allItems.length === 0 ? (
        <div
          style={{
            background: 'white',
            border: '1px solid #e5eee7',
            borderRadius: '16px',
            padding: '48px 24px',
            textAlign: 'center',
          }}
        >
          <Building2 size={46} style={{ color: '#94a3b8', marginBottom: '12px' }} />
          <h3 style={{ margin: '0 0 8px 0', color: '#17351f' }}>{t('market.noDataTitle')}</h3>
          <p style={{ margin: '0 auto 18px auto', maxWidth: '560px', color: '#64748b', fontSize: '14px', lineHeight: 1.6 }}>
            {syncStatus?.error_message || t('market.noDataDescription')}
          </p>
          <button
            onClick={handleManualSync}
            disabled={syncing}
            className="primary-btn"
            style={{ display: 'inline-flex', alignItems: 'center', gap: '8px' }}
          >
            <RefreshCw size={15} />
            {syncing ? t('market.syncing') : t('market.syncNow')}
          </button>
        </div>
      ) : (
        <>
          {/* Search & Cascading Filters */}
          <div
            style={{
              background: 'white',
              borderRadius: '16px',
              border: '1px solid #e5eee7',
              padding: '16px',
              marginBottom: '20px',
            }}
          >
            <div style={{ position: 'relative', marginBottom: '12px' }}>
              <Search size={18} style={{ position: 'absolute', left: '14px', top: '12px', color: '#627168' }} />
              <input
                type="text"
                placeholder={t('market.searchPlaceholder')}
                value={searchTerm}
                onChange={(e) => setSearchTerm(e.target.value)}
                style={{
                  width: '100%',
                  padding: '10px 14px 10px 42px',
                  borderRadius: '10px',
                  border: '1px solid #d8e5da',
                  fontSize: '14px',
                  outline: 'none',
                  background: '#fcfdfc',
                }}
              />
            </div>

            <div style={{ display: 'flex', flexWrap: 'wrap', gap: '10px', alignItems: 'center' }}>
              <select
                value={selectedState}
                onChange={(e) => {
                  setSelectedState(e.target.value);
                  setSelectedDistrict('');
                  setSelectedMarket('');
                }}
                style={selectStyle}
                aria-label={t('market.state')}
              >
                <option value="">{t('market.allStates')}</option>
                {stateOptions.map((st) => (
                  <option key={st} value={st}>
                    {st}
                  </option>
                ))}
              </select>

              <select
                value={selectedDistrict}
                onChange={(e) => {
                  setSelectedDistrict(e.target.value);
                  setSelectedMarket('');
                }}
                style={selectStyle}
                aria-label={t('market.district')}
              >
                <option value="">{t('market.allDistricts')}</option>
                {districtOptions.map((dist) => (
                  <option key={dist} value={dist}>
                    {dist}
                  </option>
                ))}
              </select>

              <select
                value={selectedMarket}
                onChange={(e) => setSelectedMarket(e.target.value)}
                style={selectStyle}
                aria-label={t('market.market')}
              >
                <option value="">{t('market.allMarkets')}</option>
                {marketOptions.map((mkt) => (
                  <option key={mkt} value={mkt}>
                    {mkt}
                  </option>
                ))}
              </select>

              <select
                value={selectedCommodity}
                onChange={(e) => {
                  setSelectedCommodity(e.target.value);
                  setSelectedVariety('');
                }}
                style={selectStyle}
                aria-label={t('market.crop')}
              >
                <option value="">{t('market.allCommodities')}</option>
                {commodityOptions.map((c) => (
                  <option key={c} value={c}>
                    {c}
                  </option>
                ))}
              </select>

              <select
                value={selectedVariety}
                onChange={(e) => setSelectedVariety(e.target.value)}
                style={selectStyle}
                aria-label={t('market.variety')}
              >
                <option value="">{t('market.allVarieties')}</option>
                {varietyOptions.map((v) => (
                  <option key={v} value={v}>
                    {v}
                  </option>
                ))}
              </select>

              <button
                onClick={resetFilters}
                style={{
                  background: '#f8fafc',
                  border: '1px solid #d8e5da',
                  borderRadius: '10px',
                  padding: '10px 12px',
                  cursor: 'pointer',
                  fontSize: '13px',
                  color: '#475569',
                  display: 'inline-flex',
                  alignItems: 'center',
                  gap: '5px',
                }}
              >
                <RotateCcw size={13} />
                {t('market.resetFilters')}
              </button>
            </div>
          </div>

          {/* Market Prices Table */}
          <div style={{ background: 'white', borderRadius: '16px', border: '1px solid #e5eee7', overflow: 'hidden', marginBottom: '24px' }}>
            {filteredItems.length === 0 ? (
              <div style={{ padding: '48px 20px', textAlign: 'center', color: '#64748b' }}>
                <Search size={40} style={{ marginBottom: '12px', opacity: 0.45 }} />
                <p style={{ margin: 0, fontSize: '15px' }}>{t('market.noResults')}</p>
              </div>
            ) : (
              <div style={{ overflowX: 'auto' }}>
                <table style={{ width: '100%', borderCollapse: 'collapse', textAlign: 'left', minWidth: '860px' }}>
                  <thead style={{ background: '#f0fdf4', color: '#166534', borderBottom: '1px solid #dcfce7' }}>
                    <tr>
                      <th style={{ padding: '14px 16px', fontWeight: '600', fontSize: '13px' }}>{t('market.crop')} / {t('market.variety')}</th>
                      <th style={{ padding: '14px 16px', fontWeight: '600', fontSize: '13px' }}>{t('market.market')}</th>
                      <th style={{ padding: '14px 16px', fontWeight: '600', fontSize: '13px' }}>{t('market.minPrice')}</th>
                      <th style={{ padding: '14px 16px', fontWeight: '600', fontSize: '13px' }}>{t('market.maxPrice')}</th>
                      <th style={{ padding: '14px 16px', fontWeight: '600', fontSize: '13px' }}>{t('market.modalPrice')}</th>
                      <th style={{ padding: '14px 16px', fontWeight: '600', fontSize: '13px' }}>{t('market.arrivalDate')}</th>
                      <th style={{ padding: '14px 16px', fontWeight: '600', fontSize: '13px' }}>{t('market.trend')}</th>
                    </tr>
                  </thead>
                  <tbody>
                    {filteredItems.slice(0, 120).map((item) => {
                      const isSelected = activeItem?.seriesKey === item.seriesKey;
                      const isUp = item.trend === 'up';
                      const isDown = item.trend === 'down';
                      const isNoHistory = !item.hasComparableHistory;

                      return (
                        <tr
                          key={item.seriesKey}
                          onClick={() => setSelectedItem(item)}
                          style={{
                            borderBottom: '1px solid #e5eee7',
                            cursor: 'pointer',
                            background: isSelected ? '#f0fdf4' : 'transparent',
                            transition: 'background 0.15s ease',
                          }}
                        >
                          <td style={{ padding: '14px 16px' }}>
                            <strong style={{ color: '#17351f', fontSize: '14px', display: 'block' }}>{item.commodity}</strong>
                            <span style={{ fontSize: '12px', color: '#64748b' }}>
                              {item.variety} {item.grade && item.grade !== 'FAQ' ? `• ${item.grade}` : ''}
                            </span>
                          </td>
                          <td style={{ padding: '14px 16px', color: '#475569', fontSize: '13px' }}>
                            <strong style={{ color: '#1e293b', display: 'block' }}>{item.market}</strong>
                            <span style={{ fontSize: '12px', color: '#64748b' }}>
                              {[item.district, item.state].filter(Boolean).join(', ')}
                            </span>
                          </td>
                          <td style={{ padding: '14px 16px', fontSize: '14px', color: '#334155' }}>
                            ₹{item.minPrice != null ? item.minPrice.toLocaleString('en-IN') : '—'}
                          </td>
                          <td style={{ padding: '14px 16px', fontSize: '14px', color: '#334155' }}>
                            ₹{item.maxPrice != null ? item.maxPrice.toLocaleString('en-IN') : '—'}
                          </td>
                          <td style={{ padding: '14px 16px', fontWeight: '700', fontSize: '16px', color: '#166534' }}>
                            ₹{item.currentPrice?.toLocaleString('en-IN')}
                            <span style={{ display: 'block', fontSize: '11px', fontWeight: '500', color: '#64748b' }}>
                              {item.unit}
                            </span>
                          </td>
                          <td style={{ padding: '14px 16px', fontSize: '12px', color: '#475569' }}>
                            <strong style={{ display: 'block', color: '#17351f' }}>{item.arrivalDate}</strong>
                            <span>{item.source}</span>
                          </td>
                          <td style={{ padding: '14px 16px', fontSize: '13px' }}>
                            {isNoHistory ? (
                              <span style={{ color: '#64748b', fontSize: '12px' }}>{t('market.noHistoryComparable')}</span>
                            ) : isUp ? (
                              <span style={{ color: '#15803d', display: 'inline-flex', alignItems: 'center', gap: '4px', fontWeight: '600' }}>
                                <TrendingUp size={15} /> +{item.percentChange}%
                              </span>
                            ) : isDown ? (
                              <span style={{ color: '#b91c1c', display: 'inline-flex', alignItems: 'center', gap: '4px', fontWeight: '600' }}>
                                <TrendingDown size={15} /> {item.percentChange}%
                              </span>
                            ) : (
                              <span style={{ color: '#b45309', display: 'inline-flex', alignItems: 'center', gap: '4px', fontWeight: '600' }}>
                                <Minus size={15} /> {t('market.trendStable')} ({item.percentChange}%)
                              </span>
                            )}
                          </td>
                        </tr>
                      );
                    })}
                  </tbody>
                </table>
              </div>
            )}
          </div>

          {/* Analytics Section for Active Commodity / Mandi */}
          {activeItem && (
            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(340px, 1fr))', gap: '20px', marginBottom: '22px' }}>
              {/* Historical Trend & Prior vs Current */}
              <div style={{ background: 'white', borderRadius: '16px', border: '1px solid #e5eee7', padding: '20px' }}>
                <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '12px', gap: '8px', flexWrap: 'wrap' }}>
                  <h3 style={{ margin: 0, color: '#166534', fontSize: '16px', display: 'flex', alignItems: 'center', gap: '7px' }}>
                    <BarChart3 size={18} />
                    {t('market.historyTitle')} — {activeItem.commodity} ({activeItem.variety})
                  </h3>
                  <span style={{ fontSize: '12px', color: '#64748b' }}>{activeItem.market}</span>
                </div>

                {/* Previous vs Current Summary Cards */}
                <div style={{ display: 'grid', gridTemplateColumns: 'repeat(3, 1fr)', gap: '10px', marginBottom: '16px' }}>
                  <div style={{ background: '#f8fafc', padding: '10px 12px', borderRadius: '10px', border: '1px solid #e2e8f0' }}>
                    <div style={{ fontSize: '11px', color: '#64748b', marginBottom: '3px' }}>{t('market.previousPrice')}</div>
                    <div style={{ fontWeight: '700', fontSize: '15px', color: '#1e293b' }}>
                      {activeItem.hasComparableHistory ? `₹${activeItem.previousPrice.toLocaleString('en-IN')}` : '—'}
                    </div>
                    <div style={{ fontSize: '11px', color: '#64748b' }}>
                      {activeItem.previousArrivalDate || 'No prior record'}
                    </div>
                  </div>

                  <div style={{ background: '#f0fdf4', padding: '10px 12px', borderRadius: '10px', border: '1px solid #bbf7d0' }}>
                    <div style={{ fontSize: '11px', color: '#166534', marginBottom: '3px' }}>{t('market.modalPrice')}</div>
                    <div style={{ fontWeight: '700', fontSize: '15px', color: '#166534' }}>
                      ₹{activeItem.currentPrice.toLocaleString('en-IN')}
                    </div>
                    <div style={{ fontSize: '11px', color: '#15803d' }}>
                      {activeItem.arrivalDate} • {activeItem.unit}
                    </div>
                  </div>

                  <div style={{ background: '#f8fafc', padding: '10px 12px', borderRadius: '10px', border: '1px solid #e2e8f0' }}>
                    <div style={{ fontSize: '11px', color: '#64748b', marginBottom: '3px' }}>{t('market.change')}</div>
                    <div
                      style={{
                        fontWeight: '700',
                        fontSize: '15px',
                        color: !activeItem.hasComparableHistory
                          ? '#64748b'
                          : activeItem.absoluteChange > 0
                          ? '#15803d'
                          : activeItem.absoluteChange < 0
                          ? '#b91c1c'
                          : '#475569',
                      }}
                    >
                      {activeItem.hasComparableHistory
                        ? `${activeItem.absoluteChange >= 0 ? '+' : ''}₹${activeItem.absoluteChange.toLocaleString('en-IN')}`
                        : 'N/A'}
                    </div>
                    <div style={{ fontSize: '11px', color: '#64748b' }}>
                      {activeItem.hasComparableHistory
                        ? `${activeItem.percentChange >= 0 ? '+' : ''}${activeItem.percentChange}%`
                        : 'Requires 2+ dates'}
                    </div>
                  </div>
                </div>

                <ModalPriceHistoryChart timeline={activeTimeline} unit={activeItem.unit} />
              </div>

              {/* Market-to-Market Comparison */}
              <div style={{ background: 'white', borderRadius: '16px', border: '1px solid #e5eee7', padding: '20px' }}>
                <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '12px', gap: '8px', flexWrap: 'wrap' }}>
                  <h3 style={{ margin: 0, color: '#166534', fontSize: '16px', display: 'flex', alignItems: 'center', gap: '7px' }}>
                    <MapPin size={18} />
                    {t('market.marketComparisonTitle')} — {activeItem.commodity}
                  </h3>
                  <label style={{ fontSize: '12px', color: '#475569', display: 'inline-flex', alignItems: 'center', gap: '5px', cursor: 'pointer' }}>
                    <input
                      type="checkbox"
                      checked={compareExactVariety}
                      onChange={(e) => setCompareExactVariety(e.target.checked)}
                    />
                    Exact variety ({activeItem.variety})
                  </label>
                </div>

                {comparisonMandis.length >= 2 && (
                  <div style={{ display: 'grid', gridTemplateColumns: 'repeat(3, 1fr)', gap: '10px', marginBottom: '14px' }}>
                    <div style={{ background: '#ecfdf5', padding: '10px', borderRadius: '10px', border: '1px solid #a7f3d0' }}>
                      <div style={{ fontSize: '11px', color: '#065f46' }}>{t('market.highestMandi')}</div>
                      <div style={{ fontWeight: '700', fontSize: '14px', color: '#065f46' }}>
                        ₹{highestMandi.currentPrice.toLocaleString('en-IN')}
                      </div>
                      <div style={{ fontSize: '11px', color: '#047857' }}>{highestMandi.market}</div>
                    </div>

                    <div style={{ background: '#fef2f2', padding: '10px', borderRadius: '10px', border: '1px solid #fecaca' }}>
                      <div style={{ fontSize: '11px', color: '#991b1b' }}>{t('market.lowestMandi')}</div>
                      <div style={{ fontWeight: '700', fontSize: '14px', color: '#991b1b' }}>
                        ₹{lowestMandi.currentPrice.toLocaleString('en-IN')}
                      </div>
                      <div style={{ fontSize: '11px', color: '#b91c1c' }}>{lowestMandi.market}</div>
                    </div>

                    <div style={{ background: '#eff6ff', padding: '10px', borderRadius: '10px', border: '1px solid #bfdbfe' }}>
                      <div style={{ fontSize: '11px', color: '#1e40af' }}>{t('market.spread')}</div>
                      <div style={{ fontWeight: '700', fontSize: '14px', color: '#1e40af' }}>
                        ₹{mandiSpread.toLocaleString('en-IN')}
                      </div>
                      <div style={{ fontSize: '11px', color: '#1d4ed8' }}>{activeItem.unit}</div>
                    </div>
                  </div>
                )}

                <div style={{ maxHeight: '220px', overflowY: 'auto', border: '1px solid #e2e8f0', borderRadius: '10px' }}>
                  <table style={{ width: '100%', borderCollapse: 'collapse', fontSize: '13px' }}>
                    <thead style={{ background: '#f8fafc', color: '#475569' }}>
                      <tr>
                        <th style={{ padding: '9px 12px', textAlign: 'left' }}>{t('market.market')}</th>
                        <th style={{ padding: '9px 12px', textAlign: 'left' }}>{t('market.variety')}</th>
                        <th style={{ padding: '9px 12px', textAlign: 'right' }}>{t('market.modalPrice')}</th>
                        <th style={{ padding: '9px 12px', textAlign: 'right' }}>{t('market.arrivalDate')}</th>
                      </tr>
                    </thead>
                    <tbody>
                      {comparisonMandis.slice(0, 15).map((m) => (
                        <tr
                          key={m.seriesKey}
                          onClick={() => setSelectedItem(m)}
                          style={{
                            borderTop: '1px solid #f1f5f9',
                            cursor: 'pointer',
                            background: m.seriesKey === activeItem.seriesKey ? '#f0fdf4' : 'transparent',
                          }}
                        >
                          <td style={{ padding: '9px 12px' }}>
                            <strong style={{ color: '#1e293b' }}>{m.market}</strong>
                            <span style={{ display: 'block', fontSize: '11px', color: '#64748b' }}>
                              {[m.district, m.state].filter(Boolean).join(', ')}
                            </span>
                          </td>
                          <td style={{ padding: '9px 12px', color: '#475569' }}>{m.variety}</td>
                          <td style={{ padding: '9px 12px', textAlign: 'right', fontWeight: '700', color: '#166534' }}>
                            ₹{m.currentPrice.toLocaleString('en-IN')}
                          </td>
                          <td style={{ padding: '9px 12px', textAlign: 'right', color: '#64748b', fontSize: '12px' }}>
                            {m.arrivalDate}
                          </td>
                        </tr>
                      ))}
                    </tbody>
                  </table>
                </div>
              </div>
            </div>
          )}

          {/* Explainable Advisory Card */}
          {activeItem && (
            <div style={{ background: '#f0fdf4', padding: '22px', borderRadius: '16px', border: '1px solid #bbf7d0' }}>
              <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', flexWrap: 'wrap', gap: '10px', marginBottom: '10px' }}>
                <h3 style={{ margin: 0, color: '#166534', fontSize: '17px', display: 'flex', alignItems: 'center', gap: '8px' }}>
                  <ShieldCheck size={19} />
                  {t('market.aiInsight')}: {activeItem.commodity} ({activeItem.variety}) — {activeItem.market}
                </h3>
                <span
                  style={{
                    padding: '4px 12px',
                    borderRadius: '20px',
                    fontSize: '12px',
                    fontWeight: '700',
                    background:
                      activeItem.recommendation === 'Sell'
                        ? '#15803d'
                        : activeItem.recommendation === 'Monitor'
                        ? '#475569'
                        : '#2563eb',
                    color: 'white',
                    display: 'inline-flex',
                    alignItems: 'center',
                    gap: '4px',
                  }}
                >
                  <ArrowUpRight size={13} />
                  {activeItem.recommendation} ({activeItem.recommendationConfidence} Confidence)
                </span>
              </div>

              <p style={{ margin: '0 0 14px 0', color: '#14532d', fontSize: '14px', lineHeight: 1.6 }}>
                {activeItem.recommendationExplanation}
              </p>

              {activeItem.recommendationFactors?.length > 0 && (
                <div style={{ background: 'white', padding: '14px', borderRadius: '12px', border: '1px solid #dcfce7' }}>
                  <strong style={{ display: 'block', fontSize: '12px', color: '#166534', marginBottom: '6px' }}>
                    Verified Data Signals Analyzed:
                  </strong>
                  <ul style={{ margin: 0, paddingLeft: '18px', color: '#506158', fontSize: '13px', lineHeight: 1.55 }}>
                    {activeItem.recommendationFactors.map((factor, idx) => (
                      <li key={idx}>{factor}</li>
                    ))}
                  </ul>
                </div>
              )}

              <p style={{ margin: '12px 0 0 0', fontSize: '12px', color: '#64748b' }}>
                Source: {activeItem.source} (Resource {activeItem.resourceId}) • Arrival Date: {activeItem.arrivalDate} • Unit: {activeItem.unit}.
              </p>
            </div>
          )}
        </>
      )}
    </div>
  );
};

export default MarketPrices;
