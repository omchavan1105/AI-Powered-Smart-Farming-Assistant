import React, { useState, useEffect, useCallback, useMemo } from 'react';
import { useLanguage } from '../context/LanguageContext';
import { useAuth } from '../context/AuthContext';
import { schemeService, filterGovernmentSchemes } from '../services/schemeService';
import { DataBadge } from '../components/ui';
import {
  Landmark,
  ExternalLink,
  Loader2,
  ShieldCheck,
  MapPin,
  Tag,
  Search,
  Database,
  Globe2,
  RefreshCw,
} from 'lucide-react';

const Schemes = () => {
  const { t } = useLanguage();
  const { profile } = useAuth();

  const [allSchemes, setAllSchemes] = useState([]);
  const [meta, setMeta] = useState({
    totalUnfiltered: 0,
    isLiveMySchemeApi: false,
    mySchemeApiStatus: 'catalog_only',
    mySchemeApiMessage: null,
    sourceLabel: 'Verified All-India & State Govt Portal Catalog',
    ogdStatus: 'unavailable',
    ogdTotalResources: 0,
    ogdDatasets: [],
  });
  const [loading, setLoading] = useState(true);
  const [selectedState, setSelectedState] = useState('All');
  const [selectedCategory, setSelectedCategory] = useState('All');
  const [selectedLevel, setSelectedLevel] = useState('All');
  const [searchQuery, setSearchQuery] = useState('');

  const categories = schemeService.getAvailableCategories();
  const states = schemeService.getAvailableStates();

  useEffect(() => {
    if (profile?.state) {
      const match = states.find((st) => st.toLowerCase() === String(profile.state).trim().toLowerCase());
      if (match) {
        setSelectedState(match);
      }
    }
  }, [profile]); // eslint-disable-line react-hooks/exhaustive-deps

  const loadAllIndiaSchemes = useCallback(async () => {
    setLoading(true);
    try {
      const result = await schemeService.getGovernmentSchemesDetailed({
        state: 'All',
        category: 'All',
        schemeLevel: 'All',
        search: '',
        includeOgd: true,
      });
      setAllSchemes(result.schemes || []);
      if (result.meta) setMeta(result.meta);
    } catch (err) {
      console.error('Error loading All-India schemes:', err);
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => {
    void loadAllIndiaSchemes();
  }, [loadAllIndiaSchemes]);

  const schemes = useMemo(() => {
    return filterGovernmentSchemes(allSchemes, {
      state: selectedState,
      category: selectedCategory,
      schemeLevel: selectedLevel,
      search: searchQuery,
    });
  }, [allSchemes, selectedState, selectedCategory, selectedLevel, searchQuery]);

  const hasActiveFilters =
    selectedState !== 'All' ||
    selectedCategory !== 'All' ||
    selectedLevel !== 'All' ||
    searchQuery.trim() !== '';

  return (
    <div style={{ maxWidth: '1040px', margin: '0 auto' }}>
      <header style={{ marginBottom: '20px', display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', flexWrap: 'wrap', gap: '12px' }}>
        <div>
          <h1 style={{ color: '#166534', margin: '0 0 8px 0', fontFamily: 'Manrope, sans-serif' }}>
            {t('scheme.title')}
          </h1>
          <p style={{ color: '#627168', margin: 0, fontSize: '14.5px' }}>
            {t('scheme.allIndiaSubtitle') ||
              'All-India Central & State agriculture welfare schemes, credit subsidies, solar pumps, and crop insurance with verified official portals.'}
          </p>
        </div>

        <div style={{ display: 'flex', alignItems: 'center', gap: '8px', flexWrap: 'wrap' }}>
          <DataBadge
            type={meta.isLiveMySchemeApi || meta.ogdStatus === 'live' ? 'live' : 'cached'}
            customLabel={
              meta.isLiveMySchemeApi
                ? (t('scheme.liveApiBadge') || 'Live Official API (myScheme.gov.in)')
                : meta.ogdStatus === 'live'
                ? (t('scheme.liveOgdBadge') || 'Verified Catalog + Live data.gov.in API')
                : (t('scheme.verifiedCatalogBadge') || 'Verified Official Govt Portals')
            }
          />
          <button
            type="button"
            onClick={loadAllIndiaSchemes}
            disabled={loading}
            aria-label="Refresh government schemes"
            style={{
              background: '#e7f5e9',
              color: '#166534',
              border: '1px solid #bbf7d0',
              borderRadius: '8px',
              padding: '6px 12px',
              fontSize: '12.5px',
              fontWeight: 600,
              display: 'inline-flex',
              alignItems: 'center',
              gap: '5px',
              cursor: loading ? 'not-allowed' : 'pointer',
              minHeight: '34px',
            }}
          >
            <RefreshCw size={14} style={{ animation: loading ? 'spin 1s linear infinite' : 'none' }} />
            <span>{t('scheme.refresh') || 'Refresh'}</span>
          </button>
        </div>
      </header>

      {/* Filters Bar */}
      <div
        style={{
          background: 'white',
          padding: '16px 20px',
          borderRadius: '16px',
          border: '1px solid #e5eee7',
          marginBottom: '22px',
          display: 'flex',
          flexDirection: 'column',
          gap: '14px',
        }}
      >
        <div style={{ display: 'flex', gap: '12px', flexWrap: 'wrap', alignItems: 'center' }}>
          {/* Search Input */}
          <div style={{ display: 'flex', alignItems: 'center', gap: '8px', flex: '1 1 240px', background: '#f8fcf8', padding: '0 12px', borderRadius: '10px', border: '1px solid #d8e5da' }}>
            <Search size={17} style={{ color: '#166534', flexShrink: 0 }} />
            <input
              type="text"
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              placeholder={t('scheme.searchPlaceholder') || 'Search PM-KISAN, drip irrigation, solar pump, state scheme...'}
              aria-label="Search government schemes"
              style={{
                flex: 1,
                border: 'none',
                background: 'transparent',
                padding: '10px 4px',
                outline: 'none',
                fontSize: '13.5px',
                minWidth: 0,
              }}
            />
          </div>

          {/* All-India State/UT Dropdown */}
          <div style={{ display: 'flex', alignItems: 'center', gap: '8px', flex: '1 1 210px' }}>
            <MapPin size={17} style={{ color: '#166534', flexShrink: 0 }} />
            <label htmlFor="scheme-state-filter" style={{ fontSize: '13px', fontWeight: 'bold', color: '#506158' }}>
              {t('scheme.stateLabel') || 'State:'}
            </label>
            <select
              id="scheme-state-filter"
              value={selectedState}
              onChange={(e) => setSelectedState(e.target.value)}
              style={{
                flex: 1,
                padding: '9px 10px',
                borderRadius: '8px',
                border: '1px solid #d8e5da',
                outline: 'none',
                background: 'white',
                fontSize: '13px',
                minHeight: '40px',
              }}
            >
              {states.map((st) => (
                <option key={st} value={st}>
                  {st === 'All'
                    ? (t('scheme.allStatesAndCentral') || 'All India (All States + Central)')
                    : st === 'All India'
                    ? (t('scheme.centralOnlyOption') || 'All India (Central Govt Only)')
                    : st}
                </option>
              ))}
            </select>
          </div>

          {/* Category Dropdown */}
          <div style={{ display: 'flex', alignItems: 'center', gap: '8px', flex: '1 1 210px' }}>
            <Tag size={17} style={{ color: '#166534', flexShrink: 0 }} />
            <label htmlFor="scheme-cat-filter" style={{ fontSize: '13px', fontWeight: 'bold', color: '#506158' }}>
              {t('scheme.categoryLabel') || 'Category:'}
            </label>
            <select
              id="scheme-cat-filter"
              value={selectedCategory}
              onChange={(e) => setSelectedCategory(e.target.value)}
              style={{
                flex: 1,
                padding: '9px 10px',
                borderRadius: '8px',
                border: '1px solid #d8e5da',
                outline: 'none',
                background: 'white',
                fontSize: '13px',
                minHeight: '40px',
              }}
            >
              {categories.map((cat) => (
                <option key={cat} value={cat}>
                  {cat}
                </option>
              ))}
            </select>
          </div>
        </div>

        {/* Scheme Level Pills & Count */}
        <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', flexWrap: 'wrap', gap: '10px', paddingTop: '4px', borderTop: '1px dashed #e5eee7' }}>
          <div style={{ display: 'flex', gap: '8px', flexWrap: 'wrap', alignItems: 'center' }}>
            {['All', 'Central', 'State'].map((lvl) => {
              const active = selectedLevel === lvl;
              const labelMap = {
                All: t('scheme.levelAll') || 'All Schemes',
                Central: t('scheme.levelCentral') || 'Central Govt (All India)',
                State: t('scheme.levelState') || 'State Govt Portals',
              };
              return (
                <button
                  key={lvl}
                  type="button"
                  onClick={() => setSelectedLevel(lvl)}
                  style={{
                    background: active ? '#166534' : '#f1f5f9',
                    color: active ? 'white' : '#334155',
                    border: 'none',
                    borderRadius: '999px',
                    padding: '6px 14px',
                    fontSize: '12.5px',
                    fontWeight: 600,
                    cursor: 'pointer',
                    minHeight: '34px',
                  }}
                >
                  {labelMap[lvl]}
                </button>
              );
            })}
          </div>

          <div style={{ display: 'flex', alignItems: 'center', gap: '12px', fontSize: '12.5px', color: '#506158' }}>
            <span>
              <strong>{schemes.length}</strong> {t('scheme.schemesFound') || 'schemes shown'}
              {meta.totalUnfiltered > schemes.length ? ` (${meta.totalUnfiltered} total across India)` : ''}
            </span>
            {hasActiveFilters && (
              <button
                type="button"
                onClick={() => {
                  setSelectedState('All');
                  setSelectedCategory('All');
                  setSelectedLevel('All');
                  setSearchQuery('');
                }}
                style={{
                  background: 'none',
                  border: 'none',
                  color: '#b91c1c',
                  fontSize: '12.5px',
                  fontWeight: 600,
                  cursor: 'pointer',
                  textDecoration: 'underline',
                }}
              >
                {t('scheme.resetFilters') || 'Reset Filters'}
              </button>
            )}
          </div>
        </div>
      </div>

      {/* Main Schemes List */}
      {loading ? (
        <div style={{ display: 'flex', justifyContent: 'center', alignItems: 'center', minHeight: '200px', gap: '8px', color: '#166534' }}>
          <Loader2 size={24} style={{ animation: 'spin 1s linear infinite' }} />
          {t('common.loading')}
        </div>
      ) : schemes.length === 0 ? (
        <div style={{ background: 'white', padding: '50px 20px', textAlign: 'center', borderRadius: '16px', border: '1px solid #e5eee7' }}>
          <Landmark size={48} style={{ color: '#9ca3af', marginBottom: '12px' }} />
          <h3 style={{ color: '#17351f', margin: '0 0 6px 0' }}>
            {t('scheme.noMatchTitle') || 'No matching schemes found'}
          </h3>
          <p style={{ color: '#627168', margin: 0, fontSize: '14px' }}>
            {t('scheme.noMatchDesc') ||
              'Try switching to All India (All States + Central) or clearing your search keywords.'}
          </p>
        </div>
      ) : (
        <div style={{ display: 'flex', flexDirection: 'column', gap: '18px' }}>
          {schemes.map((scheme, idx) => (
            <div
              key={scheme.id || idx}
              style={{
                background: 'white',
                padding: '22px',
                borderRadius: '16px',
                border: '1px solid #e5eee7',
                display: 'flex',
                flexDirection: 'column',
                gap: '14px',
              }}
            >
              <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', flexWrap: 'wrap', gap: '12px' }}>
                <div style={{ display: 'flex', alignItems: 'flex-start', gap: '12px', flex: 1, minWidth: '240px' }}>
                  <div style={{ background: '#fef3c7', color: '#b45309', padding: '10px', borderRadius: '10px', flexShrink: 0 }}>
                    <Landmark size={22} />
                  </div>
                  <div>
                    <h2 style={{ margin: 0, fontSize: '17.5px', color: '#17351f' }}>{scheme.name}</h2>
                    <div style={{ fontSize: '12px', color: '#627168', display: 'flex', alignItems: 'center', gap: '6px', flexWrap: 'wrap', marginTop: '5px' }}>
                      <span
                        style={{
                          background: scheme.schemeLevel === 'State' ? '#fef3c7' : '#dcfce7',
                          color: scheme.schemeLevel === 'State' ? '#92400e' : '#166534',
                          padding: '2px 8px',
                          borderRadius: '6px',
                          fontWeight: 700,
                        }}
                      >
                        {scheme.schemeLevel === 'State' ? 'State Govt' : 'Central Govt'}
                      </span>
                      <span style={{ background: '#f0fdf4', border: '1px solid #bbf7d0', color: '#166534', padding: '2px 8px', borderRadius: '6px', fontWeight: 600 }}>
                        {scheme.category}
                      </span>
                      <span>•</span>
                      <span style={{ fontWeight: 600 }}>{scheme.state}</span>
                      {scheme.ministry && (
                        <>
                          <span>•</span>
                          <span>{scheme.ministry}</span>
                        </>
                      )}
                    </div>
                  </div>
                </div>

                <a
                  href={scheme.link}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="secondary-btn"
                  style={{
                    textDecoration: 'none',
                    display: 'inline-flex',
                    alignItems: 'center',
                    gap: '6px',
                    fontSize: '13px',
                    padding: '9px 14px',
                    borderRadius: '8px',
                    minHeight: '38px',
                  }}
                >
                  <ShieldCheck size={14} style={{ color: '#166534' }} />
                  {t('scheme.officialPortal') || 'Official Portal'} <ExternalLink size={14} />
                </a>
              </div>

              <p style={{ margin: 0, color: '#506158', lineHeight: 1.6, fontSize: '14px' }}>{scheme.description}</p>

              <div
                style={{
                  display: 'grid',
                  gridTemplateColumns: '1fr 1fr',
                  gap: '14px',
                  background: '#f8fcf8',
                  padding: '14px',
                  borderRadius: '12px',
                }}
                className="scheme-details-grid"
              >
                <div>
                  <strong style={{ display: 'block', fontSize: '11.5px', color: '#166534', marginBottom: '4px', textTransform: 'uppercase' }}>
                    {t('scheme.eligibility')}
                  </strong>
                  <span style={{ color: '#374151', fontSize: '13px', lineHeight: 1.45 }}>{scheme.eligibility}</span>
                </div>
                <div>
                  <strong style={{ display: 'block', fontSize: '11.5px', color: '#166534', marginBottom: '4px', textTransform: 'uppercase' }}>
                    {t('scheme.benefits')}
                  </strong>
                  <span style={{ color: '#374151', fontSize: '13px', lineHeight: 1.45 }}>{scheme.benefits}</span>
                </div>
              </div>
            </div>
          ))}
        </div>
      )}

      {/* Live Open Government Data India (data.gov.in) Bulletins */}
      {meta.ogdDatasets && meta.ogdDatasets.length > 0 && (
        <section
          style={{
            marginTop: '28px',
            background: 'white',
            padding: '20px',
            borderRadius: '16px',
            border: '1px solid #d8e5da',
          }}
        >
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', flexWrap: 'wrap', gap: '8px', marginBottom: '12px' }}>
            <div style={{ display: 'flex', alignItems: 'center', gap: '8px' }}>
              <Database size={18} style={{ color: '#166534' }} />
              <h3 style={{ margin: 0, fontSize: '15.5px', color: '#166534' }}>
                {t('scheme.ogdLiveHeading') || 'Live Open Government Data India (data.gov.in) Agriculture Scheme Records'}
              </h3>
            </div>
            <DataBadge type="live" customLabel={`Live OGD API (${meta.ogdTotalResources || meta.ogdDatasets.length} datasets)`} />
          </div>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(260px, 1fr))', gap: '12px' }}>
            {meta.ogdDatasets.map((item) => (
              <a
                key={item.id}
                href={item.link}
                target="_blank"
                rel="noopener noreferrer"
                style={{
                  textDecoration: 'none',
                  background: '#f8fcf8',
                  border: '1px solid #e5eee7',
                  borderRadius: '10px',
                  padding: '12px',
                  display: 'flex',
                  flexDirection: 'column',
                  justifyContent: 'space-between',
                  gap: '6px',
                  color: '#17351f',
                }}
              >
                <div style={{ fontSize: '13px', fontWeight: 600, lineHeight: 1.4 }}>{item.title}</div>
                <div style={{ fontSize: '11.5px', color: '#627168', display: 'flex', justifyContent: 'space-between', alignItems: 'center', gap: '6px' }}>
                  <span style={{ display: 'inline-flex', alignItems: 'center', gap: '4px' }}>
                    <Globe2 size={12} /> {item.ministry}
                  </span>
                  <ExternalLink size={12} color="#166534" />
                </div>
              </a>
            ))}
          </div>
        </section>
      )}

      <style>{`
        @media (max-width: 640px) {
          .scheme-details-grid {
            grid-template-columns: 1fr !important;
          }
        }
      `}</style>
    </div>
  );
};

export default Schemes;
