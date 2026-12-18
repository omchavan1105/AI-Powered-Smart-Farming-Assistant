import React, { useState, useRef, useEffect } from 'react';
import { Search, X, GitCompare, Sprout, Tag } from 'lucide-react';
import { CROP_CATEGORIES } from '../../data/seedCropCatalog';
import { getLocalizedValue } from '../../services/seedCropEngine';

const SEASON_OPTIONS = [
  { id: 'all', labelKey: 'seedGuide.allSeasons' },
  { id: 'Kharif', label: { en: 'Kharif (Monsoon)', mr: 'खरीप (पावसाळी)', hi: 'खरीफ (मानसून)' } },
  { id: 'Rabi', label: { en: 'Rabi (Winter)', mr: 'रब्बी (हिवाळी)', hi: 'रबी (सर्दी)' } },
  { id: 'Zaid', label: { en: 'Zaid (Summer)', mr: 'उन्हाळी (झायद)', hi: 'जायद (गर्मी)' } },
  { id: 'Year-round', label: { en: 'Year-round', mr: 'बारमाही', hi: 'वर्ष भर' } }
];

const CropSearchBar = ({
  query,
  onQueryChange,
  suggestions = [],
  onSelectCrop,
  selectedCategory,
  onCategoryChange,
  selectedSeason,
  onSeasonChange,
  compareList = [],
  onOpenCompare,
  onRemoveCompare,
  onClearCompare,
  lang,
  t
}) => {
  const [dropdownOpen, setDropdownOpen] = useState(false);
  const wrapperRef = useRef(null);

  useEffect(() => {
    const handleClickOutside = (e) => {
      if (wrapperRef.current && !wrapperRef.current.contains(e.target)) {
        setDropdownOpen(false);
      }
    };
    document.addEventListener('mousedown', handleClickOutside);
    return () => document.removeEventListener('mousedown', handleClickOutside);
  }, []);

  const handleInputChange = (e) => {
    onQueryChange(e.target.value);
    setDropdownOpen(true);
  };

  const handlePickSuggestion = (crop) => {
    setDropdownOpen(false);
    onSelectCrop(crop);
  };

  return (
    <div style={{ marginBottom: '24px' }}>
      {/* Search Box + Autocomplete */}
      <div ref={wrapperRef} style={{ position: 'relative', marginBottom: '14px' }}>
        <div style={{ position: 'relative' }}>
          <Search
            size={20}
            style={{ position: 'absolute', left: '16px', top: '50%', transform: 'translateY(-50%)', color: '#15803d', pointerEvents: 'none' }}
          />
          <input
            type="text"
            value={query}
            onChange={handleInputChange}
            onFocus={() => query.trim() && setDropdownOpen(true)}
            placeholder={t('seedGuide.searchPlaceholder')}
            aria-label={t('seedGuide.searchPlaceholder')}
            style={{
              width: '100%',
              padding: '15px 46px 15px 48px',
              borderRadius: '14px',
              border: '1.5px solid #cfe3d3',
              background: 'white',
              fontSize: '15px',
              color: '#17351f',
              boxShadow: '0 4px 14px rgba(22, 101, 52, 0.05)',
              outline: 'none'
            }}
          />
          {query && (
            <button
              type="button"
              onClick={() => {
                onQueryChange('');
                setDropdownOpen(false);
              }}
              aria-label={t('common.clear')}
              style={{
                position: 'absolute',
                right: '12px',
                top: '50%',
                transform: 'translateY(-50%)',
                background: '#f0f4f1',
                color: '#506158',
                borderRadius: '8px',
                padding: '6px',
                display: 'grid',
                placeItems: 'center'
              }}
            >
              <X size={16} />
            </button>
          )}
        </div>

        {/* Autocomplete Suggestions Dropdown */}
        {dropdownOpen && query.trim() && suggestions.length > 0 && (
          <div
            role="listbox"
            style={{
              position: 'absolute',
              top: 'calc(100% + 6px)',
              left: 0,
              right: 0,
              background: 'white',
              border: '1px solid #d8e5da',
              borderRadius: '14px',
              boxShadow: '0 16px 36px rgba(12, 66, 33, 0.14)',
              zIndex: 40,
              maxHeight: '360px',
              overflowY: 'auto',
              padding: '6px'
            }}
          >
            {suggestions.map(({ crop, matchType, matchedTerm }) => {
              const catObj = CROP_CATEGORIES.find((c) => c.id === crop.category);
              return (
                <button
                  key={crop.slug}
                  type="button"
                  role="option"
                  onClick={() => handlePickSuggestion(crop)}
                  style={{
                    width: '100%',
                    display: 'flex',
                    alignItems: 'center',
                    justifyContent: 'space-between',
                    gap: '12px',
                    padding: '10px 12px',
                    background: 'transparent',
                    borderRadius: '10px',
                    textAlign: 'left',
                    transition: 'background 0.15s ease'
                  }}
                  onMouseEnter={(e) => { e.currentTarget.style.background = '#f0fdf4'; }}
                  onMouseLeave={(e) => { e.currentTarget.style.background = 'transparent'; }}
                >
                  <div style={{ display: 'flex', alignItems: 'center', gap: '12px', minWidth: 0 }}>
                    <img
                      src={crop.image}
                      alt={getLocalizedValue(crop.names, lang)}
                      style={{ width: '42px', height: '30px', objectFit: 'cover', borderRadius: '6px', border: '1px solid #e5eee7', flexShrink: 0 }}
                    />
                    <div style={{ minWidth: 0 }}>
                      <div style={{ fontWeight: 700, fontSize: '14px', color: '#17351f', display: 'flex', alignItems: 'center', gap: '8px', flexWrap: 'wrap' }}>
                        <span>{getLocalizedValue(crop.names, lang)}</span>
                        <span style={{ fontSize: '12px', fontWeight: 500, color: '#627168' }}>
                          ({[crop.names.en, crop.names.mr, crop.names.hi].filter((v, i, a) => v && a.indexOf(v) === i).join(' • ')})
                        </span>
                      </div>
                      <div style={{ fontSize: '12px', color: '#627168', fontStyle: 'italic' }}>
                        {crop.scientificName}
                        {matchType === 'variety' && matchedTerm && (
                          <span style={{ fontStyle: 'normal', marginLeft: '8px', color: '#15803d', fontWeight: 600 }}>
                            • {t('seedGuide.matchedVariety')}: {matchedTerm}
                          </span>
                        )}
                      </div>
                    </div>
                  </div>
                  <span style={{ fontSize: '11px', fontWeight: 700, padding: '3px 9px', borderRadius: '12px', background: '#ecfdf5', color: '#166534', flexShrink: 0 }}>
                    {catObj ? getLocalizedValue(catObj.labels, lang) : crop.category}
                  </span>
                </button>
              );
            })}
          </div>
        )}

        <p style={{ margin: '7px 0 0 2px', fontSize: '12.5px', color: '#627168' }}>
          {t('seedGuide.searchHint')}
        </p>
      </div>

      {/* Category Chips + Season Filter */}
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', gap: '12px', flexWrap: 'wrap' }}>
        <div style={{ display: 'flex', gap: '8px', flexWrap: 'wrap', alignItems: 'center' }}>
          {CROP_CATEGORIES.map((cat) => {
            const active = selectedCategory === cat.id;
            return (
              <button
                key={cat.id}
                type="button"
                onClick={() => onCategoryChange(cat.id)}
                style={{
                  padding: '8px 14px',
                  borderRadius: '20px',
                  fontSize: '13px',
                  fontWeight: 600,
                  border: active ? '1px solid #15803d' : '1px solid #d8e5da',
                  background: active ? '#15803d' : 'white',
                  color: active ? 'white' : '#35503e',
                  transition: 'all 0.15s ease'
                }}
              >
                {getLocalizedValue(cat.labels, lang)}
              </button>
            );
          })}
        </div>

        <div style={{ display: 'flex', alignItems: 'center', gap: '10px' }}>
          <select
            value={selectedSeason}
            onChange={(e) => onSeasonChange(e.target.value)}
            aria-label={t('seedGuide.seasonType')}
            style={{
              padding: '9px 14px',
              borderRadius: '10px',
              border: '1px solid #d8e5da',
              background: 'white',
              color: '#17351f',
              fontSize: '13px',
              fontWeight: 600
            }}
          >
            {SEASON_OPTIONS.map((opt) => (
              <option key={opt.id} value={opt.id}>
                {opt.labelKey ? t(opt.labelKey) : getLocalizedValue(opt.label, lang)}
              </option>
            ))}
          </select>
        </div>
      </div>

      {/* Compare Tray Bar */}
      {compareList.length > 0 && (
        <div
          style={{
            marginTop: '16px',
            padding: '12px 16px',
            borderRadius: '14px',
            background: '#f0fdf4',
            border: '1px solid #bbf7d0',
            display: 'flex',
            alignItems: 'center',
            justifyContent: 'space-between',
            flexWrap: 'wrap',
            gap: '10px'
          }}
        >
          <div style={{ display: 'flex', alignItems: 'center', gap: '8px', flexWrap: 'wrap' }}>
            <GitCompare size={18} style={{ color: '#166534' }} />
            <strong style={{ fontSize: '13.5px', color: '#166534' }}>
              {t('seedGuide.compareCrops')} ({compareList.length}/3):
            </strong>
            {compareList.map((c) => (
              <span
                key={c.slug}
                style={{
                  display: 'inline-flex',
                  alignItems: 'center',
                  gap: '6px',
                  background: 'white',
                  border: '1px solid #bbf7d0',
                  borderRadius: '20px',
                  padding: '4px 10px',
                  fontSize: '12.5px',
                  fontWeight: 600,
                  color: '#17351f'
                }}
              >
                <Sprout size={12} style={{ color: '#15803d' }} />
                {getLocalizedValue(c.names, lang)}
                <button
                  type="button"
                  onClick={() => onRemoveCompare(c.slug)}
                  aria-label={`Remove ${c.names.en}`}
                  style={{ background: 'none', padding: 0, color: '#627168', display: 'grid', placeItems: 'center' }}
                >
                  <X size={13} />
                </button>
              </span>
            ))}
          </div>

          <div style={{ display: 'flex', alignItems: 'center', gap: '8px' }}>
            <button
              type="button"
              onClick={onClearCompare}
              className="secondary-btn"
              style={{ padding: '7px 12px', minHeight: '36px', fontSize: '12.5px' }}
            >
              {t('seedGuide.clearCompare')}
            </button>
            <button
              type="button"
              onClick={onOpenCompare}
              disabled={compareList.length < 2}
              className="primary-btn"
              style={{
                padding: '7px 16px',
                minHeight: '36px',
                fontSize: '13px',
                opacity: compareList.length < 2 ? 0.55 : 1,
                cursor: compareList.length < 2 ? 'not-allowed' : 'pointer'
              }}
            >
              {t('seedGuide.compareCrops')} ({compareList.length})
            </button>
          </div>
        </div>
      )}
    </div>
  );
};

export default CropSearchBar;
