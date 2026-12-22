import React, { useState, useEffect } from 'react';
import { useLanguage } from '../context/LanguageContext';
import { marketService } from '../services/marketService';
import { TrendingUp, TrendingDown, Minus, Search, RefreshCw, AlertTriangle, Loader2, CheckCircle, Info, ShieldCheck, Filter, RotateCcw } from 'lucide-react';

const MarketPrices = () => {
  const { t } = useLanguage();
  const [prices, setPrices] = useState([]);
  const [meta, setMeta] = useState({ mode: 'cached_db', sourceLabel: 'Loading...', message: '' });
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(false);
  const [searchTerm, setSearchTerm] = useState('');
  const [selectedCrop, setSelectedCrop] = useState(null);

  // Structured server-side / DB filters
  const [filters, setFilters] = useState({
    crop: '',
    state: '',
    district: '',
    market: '',
    arrivalDate: ''
  });

  const fetchPrices = async (activeFilters = filters) => {
    setLoading(true);
    setError(false);
    try {
      const { items, meta: resMeta } = await marketService.getMarketPricesDetailed(activeFilters);
      setPrices(items);
      setMeta(resMeta);
      setSelectedCrop(items.length > 0 ? items[0] : null);
    } catch (err) {
      console.error('Market prices fetch error:', err);
      setError(true);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    fetchPrices(filters);
  }, []);

  const handleApplyFilters = (e) => {
    e.preventDefault();
    fetchPrices(filters);
  };

  const handleResetFilters = () => {
    const empty = { crop: '', state: '', district: '', market: '', arrivalDate: '' };
    setFilters(empty);
    setSearchTerm('');
    fetchPrices(empty);
  };

  const filteredPrices = prices.filter(item =>
    !searchTerm.trim() ||
    item.crop?.toLowerCase().includes(searchTerm.toLowerCase()) ||
    item.market?.toLowerCase().includes(searchTerm.toLowerCase()) ||
    item.district?.toLowerCase().includes(searchTerm.toLowerCase()) ||
    item.state?.toLowerCase().includes(searchTerm.toLowerCase())
  );

  if (loading) {
    return (
      <div style={{ display: 'flex', justifyContent: 'center', alignItems: 'center', minHeight: '300px', gap: '10px', color: '#166534' }}>
        <Loader2 size={24} style={{ animation: 'spin 1s linear infinite' }} />
        {t('common.loading')}
      </div>
    );
  }

  if (error) {
    return (
      <div style={{ maxWidth: '600px', margin: '60px auto', textAlign: 'center' }}>
        <div style={{ background: '#fef2f2', padding: '40px', borderRadius: '16px', border: '1px solid #fecaca' }}>
          <AlertTriangle size={48} style={{ color: '#b91c1c', marginBottom: '15px' }} />
          <h2 style={{ color: '#991b1b', margin: '0 0 10px 0' }}>{t('market.errorLoading')}</h2>
          <button onClick={() => fetchPrices(filters)} className="primary-btn" style={{ display: 'inline-flex', alignItems: 'center', gap: '8px' }}>
            <RefreshCw size={16} /> {t('common.retry')}
          </button>
        </div>
      </div>
    );
  }

  return (
    <div style={{ maxWidth: '1050px', margin: '0 auto' }}>
      <header style={{ marginBottom: '24px', display: 'flex', alignItems: 'center', justifyContent: 'space-between', flexWrap: 'wrap', gap: '12px' }}>
        <div>
          <h1 style={{ color: '#166534', margin: '0 0 6px 0', fontFamily: 'Manrope, sans-serif' }}>{t('market.title')}</h1>
          <p style={{ margin: 0, color: '#627168', fontSize: '14px' }}>APMC mandi modal rates (₹/Quintal) with data-driven sell/hold insights</p>
        </div>
        <div style={{ display: 'flex', alignItems: 'center', gap: '10px', flexWrap: 'wrap' }}>
          {meta.mode === 'live' ? (
            <span style={{ background: '#dcfce7', color: '#166534', padding: '4px 12px', borderRadius: '20px', fontSize: '12px', fontWeight: 'bold', display: 'inline-flex', alignItems: 'center', gap: '4px' }}>
              <CheckCircle size={12} /> {meta.sourceLabel}
            </span>
          ) : meta.mode === 'cached_db' ? (
            <span style={{ background: '#eff6ff', color: '#1d4ed8', padding: '4px 12px', borderRadius: '20px', fontSize: '12px', fontWeight: 'bold', display: 'inline-flex', alignItems: 'center', gap: '4px' }}>
              <Info size={12} /> {meta.sourceLabel}
            </span>
          ) : (
            <span style={{ background: '#fef2f2', color: '#991b1b', padding: '4px 12px', borderRadius: '20px', fontSize: '12px', fontWeight: 'bold', display: 'inline-flex', alignItems: 'center', gap: '4px' }}>
              <AlertTriangle size={12} /> Data Currently Unavailable
            </span>
          )}
          <button onClick={() => fetchPrices(filters)} style={{ background: 'none', border: '1px solid #d8e5da', borderRadius: '8px', padding: '6px 12px', cursor: 'pointer', display: 'flex', alignItems: 'center', gap: '6px', color: '#627168', fontSize: '13px' }}>
            <RefreshCw size={14} /> Refresh
          </button>
        </div>
      </header>

      {/* Transparent Live vs Cached Provenance Banner */}
      {meta.message && (
        <div style={{ background: meta.mode === 'unavailable' ? '#fef2f2' : '#fffbeb', border: `1px solid ${meta.mode === 'unavailable' ? '#fecaca' : '#fde68a'}`, padding: '10px 14px', borderRadius: '10px', marginBottom: '18px', fontSize: '13px', color: meta.mode === 'unavailable' ? '#991b1b' : '#92400e', display: 'flex', alignItems: 'center', gap: '8px' }}>
          {meta.mode === 'unavailable' ? <AlertTriangle size={16} style={{ flexShrink: 0 }} /> : <Info size={16} style={{ flexShrink: 0 }} />}
          <span>{meta.message}</span>
        </div>
      )}

      {/* Crop, State, District, Market & Date Filter Bar */}
      <form onSubmit={handleApplyFilters} style={{ background: 'white', borderRadius: '14px', border: '1px solid #e5eee7', padding: '14px', marginBottom: '16px', display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(150px, 1fr))', gap: '10px', alignItems: 'end' }}>
        <div>
          <label style={{ display: 'block', fontSize: '11.5px', fontWeight: 600, color: '#627168', marginBottom: '4px' }}>Crop / Commodity</label>
          <input type="text" placeholder="e.g. Tomato" value={filters.crop} onChange={e => setFilters(prev => ({ ...prev, crop: e.target.value }))} style={{ width: '100%', padding: '8px 10px', borderRadius: '8px', border: '1px solid #d8e5da', fontSize: '13px' }} />
        </div>
        <div>
          <label style={{ display: 'block', fontSize: '11.5px', fontWeight: 600, color: '#627168', marginBottom: '4px' }}>State</label>
          <input type="text" placeholder="e.g. Maharashtra" value={filters.state} onChange={e => setFilters(prev => ({ ...prev, state: e.target.value }))} style={{ width: '100%', padding: '8px 10px', borderRadius: '8px', border: '1px solid #d8e5da', fontSize: '13px' }} />
        </div>
        <div>
          <label style={{ display: 'block', fontSize: '11.5px', fontWeight: 600, color: '#627168', marginBottom: '4px' }}>District</label>
          <input type="text" placeholder="e.g. Pune" value={filters.district} onChange={e => setFilters(prev => ({ ...prev, district: e.target.value }))} style={{ width: '100%', padding: '8px 10px', borderRadius: '8px', border: '1px solid #d8e5da', fontSize: '13px' }} />
        </div>
        <div>
          <label style={{ display: 'block', fontSize: '11.5px', fontWeight: 600, color: '#627168', marginBottom: '4px' }}>Market / APMC</label>
          <input type="text" placeholder="e.g. Lasalgaon" value={filters.market} onChange={e => setFilters(prev => ({ ...prev, market: e.target.value }))} style={{ width: '100%', padding: '8px 10px', borderRadius: '8px', border: '1px solid #d8e5da', fontSize: '13px' }} />
        </div>
        <div>
          <label style={{ display: 'block', fontSize: '11.5px', fontWeight: 600, color: '#627168', marginBottom: '4px' }}>Arrival Date</label>
          <input type="date" value={filters.arrivalDate} onChange={e => setFilters(prev => ({ ...prev, arrivalDate: e.target.value }))} style={{ width: '100%', padding: '8px 10px', borderRadius: '8px', border: '1px solid #d8e5da', fontSize: '13px' }} />
        </div>
        <div style={{ display: 'flex', gap: '8px' }}>
          <button type="submit" className="primary-btn" style={{ padding: '8px 14px', fontSize: '13px', display: 'inline-flex', alignItems: 'center', gap: '6px', minHeight: '38px' }}>
            <Filter size={14} /> Apply
          </button>
          <button type="button" onClick={handleResetFilters} className="secondary-btn" style={{ padding: '8px 10px', fontSize: '13px', display: 'inline-flex', alignItems: 'center', gap: '4px', minHeight: '38px' }} title="Reset filters">
            <RotateCcw size={14} />
          </button>
        </div>
      </form>

      {/* Quick Text Search */}
      <div style={{ position: 'relative', marginBottom: '20px' }}>
        <Search size={18} style={{ position: 'absolute', left: '14px', top: '50%', transform: 'translateY(-50%)', color: '#627168' }} />
        <input
          type="text"
          placeholder="Quick filter table by crop, market, district, or state..."
          value={searchTerm}
          onChange={e => setSearchTerm(e.target.value)}
          style={{ width: '100%', padding: '12px 15px 12px 42px', borderRadius: '12px', border: '1px solid #d8e5da', fontSize: '14px', outline: 'none', background: 'white' }}
        />
      </div>

      {/* Market Prices Table */}
      <div style={{ background: 'white', borderRadius: '16px', border: '1px solid #e5eee7', overflow: 'hidden', marginBottom: '30px' }}>
        {filteredPrices.length === 0 ? (
          <div style={{ padding: '50px 20px', textAlign: 'center', color: '#64748b' }}>
            <AlertTriangle size={40} style={{ marginBottom: '12px', opacity: 0.6, color: '#b45309' }} />
            <p style={{ margin: '0 0 6px', fontSize: '16px', fontWeight: 600, color: '#17351f' }}>Data currently unavailable</p>
            <p style={{ margin: 0, fontSize: '13.5px' }}>{t('market.noResults')}</p>
          </div>
        ) : (
          <div style={{ overflowX: 'auto' }}>
            <table style={{ width: '100%', borderCollapse: 'collapse', textAlign: 'left', minWidth: '780px' }}>
              <thead style={{ background: '#f0fdf4', color: '#166534', borderBottom: '1px solid #dcfce7' }}>
                <tr>
                  <th style={{ padding: '14px 18px', fontWeight: '600', fontSize: '13.5px' }}>{t('market.crop')}</th>
                  <th style={{ padding: '14px 18px', fontWeight: '600', fontSize: '13.5px' }}>{t('market.market')}</th>
                  <th style={{ padding: '14px 18px', fontWeight: '600', fontSize: '13.5px' }}>Modal Price (₹/Quintal)</th>
                  <th style={{ padding: '14px 18px', fontWeight: '600', fontSize: '13.5px' }}>Range (Min - Max)</th>
                  <th style={{ padding: '14px 18px', fontWeight: '600', fontSize: '13.5px' }}>Date &amp; Source</th>
                  <th style={{ padding: '14px 18px', fontWeight: '600', fontSize: '13.5px' }}>Trend (% Change)</th>
                  <th style={{ padding: '14px 18px', fontWeight: '600', fontSize: '13.5px' }}>Mandi Action</th>
                </tr>
              </thead>
              <tbody>
                {filteredPrices.map((item) => {
                  const isSelected = selectedCrop?.id === item.id;
                  const isUp = item.trend === 'up';
                  const isDown = item.trend === 'down';
                  const isSell = item.recommendation === 'Sell';

                  return (
                    <tr
                      key={item.id}
                      onClick={() => setSelectedCrop(item)}
                      style={{
                        borderBottom: '1px solid #e5eee7',
                        cursor: 'pointer',
                        background: isSelected ? '#f8fdf9' : 'transparent',
                        transition: 'background 0.15s ease'
                      }}
                    >
                      <td style={{ padding: '14px 18px', fontWeight: 'bold', color: '#17351f' }}>
                        {item.crop}
                        {item.variety && <span style={{ display: 'block', fontSize: '11px', color: '#64748b', fontWeight: 'normal' }}>{item.variety}</span>}
                        {item.state && <span style={{ display: 'block', fontSize: '11px', color: '#829588', fontWeight: 'normal' }}>{item.district ? `${item.district}, ` : ''}{item.state}</span>}
                      </td>
                      <td style={{ padding: '14px 18px', color: '#627168' }}>{item.market}</td>
                      <td style={{ padding: '14px 18px', fontWeight: 'bold', fontSize: '16px', color: '#166534' }}>
                        ₹{item.currentPrice?.toLocaleString()} <span style={{ fontSize: '12px', fontWeight: 'normal', color: '#627168' }}>/Q</span>
                      </td>
                      <td style={{ padding: '14px 18px', color: '#506158', fontSize: '13.5px' }}>
                        {item.minPrice && item.maxPrice ? `₹${item.minPrice.toLocaleString()} - ₹${item.maxPrice.toLocaleString()}` : '—'}
                      </td>
                      <td style={{ padding: '14px 18px', fontSize: '12px', color: '#506158' }}>
                        <strong style={{ display: 'block', color: '#17351f' }}>{item.recordedDate || 'Date unavailable'}</strong>
                        <span>{item.source} • {item.unit || '₹/Quintal'}</span>
                      </td>
                      <td style={{ padding: '14px 18px' }}>
                        <div style={{ display: 'flex', alignItems: 'center', gap: '6px' }}>
                          {isUp && <span style={{ color: '#15803d', display: 'inline-flex', alignItems: 'center', gap: '3px', fontWeight: '600', fontSize: '13px' }}><TrendingUp size={16} /> +{item.percentChange}%</span>}
                          {isDown && <span style={{ color: '#b91c1c', display: 'inline-flex', alignItems: 'center', gap: '3px', fontWeight: '600', fontSize: '13px' }}><TrendingDown size={16} /> {item.percentChange}%</span>}
                          {!isUp && !isDown && <span style={{ color: '#b45309', display: 'inline-flex', alignItems: 'center', gap: '3px', fontWeight: '600', fontSize: '13px' }}><Minus size={16} /> Stable (0%)</span>}
                        </div>
                      </td>
                      <td style={{ padding: '14px 18px' }}>
                        <span style={{
                          display: 'inline-flex',
                          alignItems: 'center',
                          gap: '4px',
                          padding: '4px 10px',
                          borderRadius: '8px',
                          fontSize: '12px',
                          fontWeight: 'bold',
                          background: isSell ? '#ecfdf5' : '#eff6ff',
                          color: isSell ? '#047857' : '#1d4ed8',
                          border: `1px solid ${isSell ? '#a7f3d0' : '#bfdbfe'}`
                        }}>
                          {isSell ? 'Sell Indicator' : 'Hold Indicator'}
                        </span>
                      </td>
                    </tr>
                  );
                })}
              </tbody>
            </table>
          </div>
        )}
      </div>

      {/* Selected Crop Explainable Insight Card */}
      {selectedCrop && (
        <div style={{ background: '#f0fdf4', padding: '24px', borderRadius: '16px', border: '1px solid #bbf7d0', marginBottom: '20px' }}>
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', flexWrap: 'wrap', gap: '10px', marginBottom: '12px' }}>
            <h3 style={{ margin: 0, color: '#166534', fontSize: '18px', display: 'flex', alignItems: 'center', gap: '8px' }}>
              <ShieldCheck size={20} />
              Mandi Action Advisory for {selectedCrop.crop} ({selectedCrop.market})
            </h3>
            <span style={{
              padding: '4px 12px',
              borderRadius: '20px',
              fontSize: '13px',
              fontWeight: 'bold',
              background: selectedCrop.recommendation === 'Sell' ? '#15803d' : '#2563eb',
              color: 'white'
            }}>
              Signal: {selectedCrop.recommendation.toUpperCase()} ({selectedCrop.recommendationConfidence} Confidence)
            </span>
          </div>

          <p style={{ margin: '0 0 16px 0', color: '#14532d', fontSize: '15px', lineHeight: 1.6 }}>
            {selectedCrop.recommendationExplanation}
          </p>

          {selectedCrop.recommendationFactors && selectedCrop.recommendationFactors.length > 0 && (
            <div style={{ background: 'white', padding: '16px', borderRadius: '12px', border: '1px solid #dcfce7' }}>
              <strong style={{ display: 'block', fontSize: '13px', color: '#166534', marginBottom: '8px' }}>Key Price Factors Analyzed:</strong>
              <ul style={{ margin: 0, paddingLeft: '20px', color: '#506158', fontSize: '14px', lineHeight: 1.5 }}>
                {selectedCrop.recommendationFactors.map((factor, fIdx) => (
                  <li key={fIdx}>{factor}</li>
                ))}
              </ul>
            </div>
          )}

          <p style={{ margin: '14px 0 0 0', fontSize: '12px', color: '#829588', fontStyle: 'italic' }}>
            * Source: {selectedCrop.source} | Arrival Date: {selectedCrop.recordedDate || 'Unavailable'} | Unit: {selectedCrop.unit || '₹/Quintal'}. Guidance only — verify with your local APMC before sale.
          </p>
        </div>
      )}
    </div>
  );
};

export default MarketPrices;
