import React, { useState, useEffect, useMemo } from 'react';
import { useSearchParams } from 'react-router-dom';
import { BookOpen, GitCompare, ArrowRight, RefreshCw, AlertTriangle, Sprout, Droplets, Clock } from 'lucide-react';
import { useLanguage } from '../context/LanguageContext';
import { useAuth } from '../context/AuthContext';
import { seedCropService } from '../services/seedCropService';
import { searchSeedCrops, getLocalizedValue } from '../services/seedCropEngine';
import { CROP_CATEGORIES } from '../data/seedCropCatalog';
import { cropService } from '../services/cropService';
import { soilService } from '../services/soilService';
import { SectionHeading, DataBadge, EmptyState, LoadingSkeleton, Badge } from '../components/ui';
import CropSearchBar from '../components/seedGuide/CropSearchBar';
import CropDetailView from '../components/seedGuide/CropDetailView';
import CropComparePanel from '../components/seedGuide/CropComparePanel';

const SeedCropGuide = () => {
  const { t, language } = useLanguage();
  const { user, profile } = useAuth();
  const lang = language || 'en';
  const [searchParams, setSearchParams] = useSearchParams();

  const [crops, setCrops] = useState([]);
  const [sourceMode, setSourceMode] = useState('reference_catalog');
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState(false);

  const [query, setQuery] = useState('');
  const [selectedCategory, setSelectedCategory] = useState('all');
  const [selectedSeason, setSelectedSeason] = useState('all');

  const [selectedCrop, setSelectedCrop] = useState(null);
  const [compareMode, setCompareMode] = useState(false);
  const [compareList, setCompareList] = useState([]);
  const [compareNotice, setCompareNotice] = useState('');

  const [activeCrops, setActiveCrops] = useState([]);
  const [latestSoil, setLatestSoil] = useState(null);
  const [marketSnapshotMap, setMarketSnapshotMap] = useState({});

  const loadData = async () => {
    setLoading(true);
    setError(false);
    try {
      const [catalogRes, priceMap] = await Promise.all([
        seedCropService.loadCrops(),
        seedCropService.getComparisonPriceMap()
      ]);
      setCrops(catalogRes.crops || []);
      setSourceMode(catalogRes.sourceMode || 'reference_catalog');
      setMarketSnapshotMap(priceMap || {});

      const slugFromUrl = searchParams.get('crop');
      if (slugFromUrl) {
        const match = (catalogRes.crops || []).find((c) => c.slug === slugFromUrl);
        if (match) setSelectedCrop(match);
      }
    } catch (err) {
      console.error('SeedCropGuide load error:', err);
      setError(true);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    loadData();
  }, []);

  // Load farmer's active crops & latest soil record for suitability check
  useEffect(() => {
    let active = true;
    const loadFarmContext = async () => {
      if (!user?.id) return;
      try {
        const [farmerCrops, soil] = await Promise.all([
          cropService.getFarmerCrops(user.id),
          soilService.getLatestSoilRecord(user.id)
        ]);
        if (active) {
          setActiveCrops(farmerCrops || []);
          setLatestSoil(soil || null);
        }
      } catch (e) {
        // Non-blocking: suitability still works with profile data alone
      }
    };
    loadFarmContext();
    return () => { active = false; };
  }, [user?.id]);

  // Sync URL query param when opening/closing a crop
  const handleSelectCrop = (crop) => {
    setSelectedCrop(crop);
    setCompareMode(false);
    setSearchParams({ crop: crop.slug });
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const handleBackToList = () => {
    setSelectedCrop(null);
    setCompareMode(false);
    setSearchParams({});
  };

  const handleToggleCompare = (crop) => {
    setCompareNotice('');
    setCompareList((prev) => {
      const exists = prev.some((c) => c.slug === crop.slug);
      if (exists) {
        return prev.filter((c) => c.slug !== crop.slug);
      }
      if (prev.length >= 3) {
        setCompareNotice(t('seedGuide.compareLimit'));
        return prev;
      }
      return [...prev, crop];
    });
  };

  const handleSelectCompareSlot = (slotIdx, crop) => {
    setCompareList((prev) => {
      const next = [...prev];
      if (slotIdx < next.length) {
        next[slotIdx] = crop;
      } else if (next.length < 3) {
        next.push(crop);
      }
      return next;
    });
  };

  const { results: filteredCrops, suggestions } = useMemo(
    () => searchSeedCrops(crops, query, { category: selectedCategory, season: selectedSeason }),
    [crops, query, selectedCategory, selectedSeason]
  );

  if (loading) {
    return (
      <div style={{ maxWidth: '1100px', margin: '0 auto' }}>
        <LoadingSkeleton variant="card" lines={4} style={{ marginBottom: '20px' }} />
        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(260px, 1fr))', gap: '18px' }}>
          <LoadingSkeleton variant="card" lines={3} />
          <LoadingSkeleton variant="card" lines={3} />
          <LoadingSkeleton variant="card" lines={3} />
        </div>
      </div>
    );
  }

  if (error) {
    return (
      <div style={{ maxWidth: '600px', margin: '60px auto', textAlign: 'center' }}>
        <div style={{ background: '#fef2f2', padding: '40px', borderRadius: '16px', border: '1px solid #fecaca' }}>
          <AlertTriangle size={48} style={{ color: '#b91c1c', marginBottom: '12px' }} />
          <h2 style={{ color: '#991b1b', margin: '0 0 12px 0' }}>{t('common.error')}</h2>
          <button type="button" onClick={loadData} className="primary-btn" style={{ display: 'inline-flex', alignItems: 'center', gap: '8px' }}>
            <RefreshCw size={16} /> {t('common.retry')}
          </button>
        </div>
      </div>
    );
  }

  return (
    <div style={{ maxWidth: '1120px', margin: '0 auto' }}>
      {/* Page Header */}
      <header style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', flexWrap: 'wrap', gap: '14px', marginBottom: '22px' }}>
        <SectionHeading
          eyebrow={t('seedGuide.eyebrow')}
          title={t('seedGuide.title')}
          subtitle={t('seedGuide.subtitle')}
          style={{ marginBottom: 0, maxWidth: '760px' }}
        />
        <div style={{ display: 'flex', alignItems: 'center', gap: '10px', flexWrap: 'wrap' }}>
          <DataBadge
            type={sourceMode === 'supabase_db' ? 'cached' : 'rule-based'}
            customLabel={sourceMode === 'supabase_db' ? t('seedGuide.dataSourceDb') : t('seedGuide.dataSourceRef')}
          />
          {!compareMode && crops.length >= 2 && (
            <button
              type="button"
              onClick={() => {
                if (compareList.length < 2) {
                  const defaults = crops.slice(0, 2);
                  setCompareList(defaults);
                }
                setSelectedCrop(null);
                setCompareMode(true);
              }}
              className="secondary-btn"
              style={{ display: 'inline-flex', alignItems: 'center', gap: '7px', padding: '9px 14px', minHeight: '38px', fontSize: '13px' }}
            >
              <GitCompare size={15} /> {t('seedGuide.compareCrops')}
            </button>
          )}
        </div>
      </header>

      {compareNotice && (
        <div style={{ background: '#fffbeb', border: '1px solid #fde68a', color: '#92400e', padding: '10px 14px', borderRadius: '10px', marginBottom: '16px', fontSize: '13px', fontWeight: 600 }}>
          {compareNotice}
        </div>
      )}

      {/* Active Mode: Comparison / Crop Detail / Directory Grid */}
      {compareMode ? (
        <CropComparePanel
          allCrops={crops}
          selectedCrops={compareList}
          onSelectSlot={handleSelectCompareSlot}
          onRemoveSlot={(slug) => setCompareList((prev) => prev.filter((c) => c.slug !== slug))}
          onBack={handleBackToList}
          onOpenCrop={handleSelectCrop}
          marketSnapshotMap={marketSnapshotMap}
          lang={lang}
          t={t}
        />
      ) : selectedCrop ? (
        <CropDetailView
          crop={selectedCrop}
          onBack={handleBackToList}
          isInCompare={compareList.some((c) => c.slug === selectedCrop.slug)}
          onToggleCompare={handleToggleCompare}
          profile={profile}
          activeCrops={activeCrops}
          latestSoil={latestSoil}
          lang={lang}
          t={t}
        />
      ) : (
        <>
          <CropSearchBar
            query={query}
            onQueryChange={setQuery}
            suggestions={suggestions}
            onSelectCrop={handleSelectCrop}
            selectedCategory={selectedCategory}
            onCategoryChange={setSelectedCategory}
            selectedSeason={selectedSeason}
            onSeasonChange={setSelectedSeason}
            compareList={compareList}
            onOpenCompare={() => setCompareMode(true)}
            onRemoveCompare={(slug) => setCompareList((prev) => prev.filter((c) => c.slug !== slug))}
            onClearCompare={() => setCompareList([])}
            lang={lang}
            t={t}
          />

          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '16px', flexWrap: 'wrap', gap: '8px' }}>
            <span style={{ fontSize: '13.5px', fontWeight: 700, color: '#35503e' }}>
              {filteredCrops.length} {t('seedGuide.cropsFound')}
            </span>
            <span style={{ fontSize: '12px', color: '#627168' }}>
              {t('seedGuide.scopeNote')}
            </span>
          </div>

          {filteredCrops.length === 0 ? (
            <EmptyState
              icon={<BookOpen size={44} />}
              title={t('seedGuide.noResultsTitle')}
              description={t('seedGuide.noResultsDesc')}
              action={
                <button
                  type="button"
                  onClick={() => {
                    setQuery('');
                    setSelectedCategory('all');
                    setSelectedSeason('all');
                  }}
                  className="primary-btn"
                >
                  {t('seedGuide.resetFilters')}
                </button>
              }
            />
          ) : (
            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fill, minmax(268px, 1fr))', gap: '20px' }}>
              {filteredCrops.map((crop) => {
                const localName = getLocalizedValue(crop.names, lang);
                const catObj = CROP_CATEGORIES.find((c) => c.id === crop.category);
                const isCompared = compareList.some((c) => c.slug === crop.slug);

                return (
                  <article
                    key={crop.slug}
                    className="ui-card ui-card--white"
                    style={{
                      padding: 0,
                      overflow: 'hidden',
                      display: 'flex',
                      flexDirection: 'column',
                      justifyContent: 'space-between',
                      border: '1px solid #dfece1',
                      borderRadius: '18px'
                    }}
                  >
                    <div>
                      <div
                        onClick={() => handleSelectCrop(crop)}
                        style={{ cursor: 'pointer', position: 'relative' }}
                      >
                        <img
                          src={crop.image}
                          alt={localName}
                          style={{ width: '100%', height: '150px', objectFit: 'cover', display: 'block' }}
                        />
                        <span
                          style={{
                            position: 'absolute',
                            top: '10px',
                            right: '10px',
                            background: 'rgba(255,255,255,0.92)',
                            color: '#166534',
                            padding: '3px 10px',
                            borderRadius: '14px',
                            fontSize: '11.5px',
                            fontWeight: 700,
                            border: '1px solid #dcfce7'
                          }}
                        >
                          {catObj ? getLocalizedValue(catObj.labels, lang) : crop.category}
                        </span>
                      </div>

                      <div style={{ padding: '18px 18px 12px 18px' }}>
                        <div
                          onClick={() => handleSelectCrop(crop)}
                          style={{ cursor: 'pointer', marginBottom: '6px' }}
                        >
                          <h3 style={{ margin: '0 0 3px 0', fontSize: '18px', color: '#17351f', fontFamily: 'Manrope, sans-serif' }}>
                            {localName}
                          </h3>
                          <div style={{ fontSize: '12px', color: '#627168', fontStyle: 'italic' }}>
                            {crop.scientificName}
                          </div>
                        </div>

                        <p style={{ margin: '8px 0 12px 0', fontSize: '13px', color: '#506158', lineHeight: 1.5, minHeight: '40px' }}>
                          {getLocalizedValue(crop.shortDescription, lang)}
                        </p>

                        <div style={{ display: 'flex', flexWrap: 'wrap', gap: '6px', marginBottom: '10px' }}>
                          <Badge variant="success" small>
                            <Sprout size={11} /> {(crop.season?.seasons || []).join('/')}
                          </Badge>
                          <Badge variant="muted" small>
                            <Clock size={11} /> {crop.harvest?.durationDays?.label}
                          </Badge>
                          <Badge variant="info" small>
                            <Droplets size={11} /> {crop.waterAndFertilizer?.waterRequirementMm}
                          </Badge>
                        </div>
                      </div>
                    </div>

                    <div
                      style={{
                        padding: '12px 18px 16px 18px',
                        borderTop: '1px solid #f0f4f1',
                        display: 'flex',
                        justifyContent: 'space-between',
                        alignItems: 'center',
                        gap: '10px'
                      }}
                    >
                      <button
                        type="button"
                        onClick={() => handleToggleCompare(crop)}
                        style={{
                          padding: '7px 12px',
                          borderRadius: '9px',
                          fontSize: '12.5px',
                          fontWeight: 600,
                          background: isCompared ? '#dcfce7' : '#f0f4f1',
                          color: isCompared ? '#166534' : '#506158',
                          display: 'inline-flex',
                          alignItems: 'center',
                          gap: '5px'
                        }}
                      >
                        <GitCompare size={13} />
                        {isCompared ? t('seedGuide.addedToCompare') : t('seedGuide.addToCompare')}
                      </button>

                      <button
                        type="button"
                        onClick={() => handleSelectCrop(crop)}
                        style={{
                          background: '#15803d',
                          color: 'white',
                          padding: '8px 14px',
                          borderRadius: '9px',
                          fontSize: '13px',
                          fontWeight: 700,
                          display: 'inline-flex',
                          alignItems: 'center',
                          gap: '5px'
                        }}
                      >
                        {t('seedGuide.viewDetails')} <ArrowRight size={14} />
                      </button>
                    </div>
                  </article>
                );
              })}
            </div>
          )}
        </>
      )}
    </div>
  );
};

export default SeedCropGuide;
