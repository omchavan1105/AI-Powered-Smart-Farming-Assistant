import React, { useMemo } from 'react';
import { ArrowLeft, GitCompare, X, Plus } from 'lucide-react';
import { buildCropComparison, getLocalizedValue } from '../../services/seedCropEngine';
import { EmptyState } from '../ui';

const CropComparePanel = ({
  allCrops = [],
  selectedCrops = [],
  onSelectSlot,
  onRemoveSlot,
  onBack,
  onOpenCrop,
  marketSnapshotMap = {},
  lang,
  t
}) => {
  const comparison = useMemo(
    () => buildCropComparison(selectedCrops, marketSnapshotMap, lang),
    [selectedCrops, marketSnapshotMap, lang]
  );

  const selectedSlugs = new Set(selectedCrops.map((c) => c.slug));
  const availableToAdd = allCrops.filter((c) => !selectedSlugs.has(c.slug));

  return (
    <div>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', flexWrap: 'wrap', gap: '12px', marginBottom: '20px' }}>
        <button
          type="button"
          onClick={onBack}
          className="secondary-btn"
          style={{ display: 'inline-flex', alignItems: 'center', gap: '8px', padding: '9px 16px', minHeight: '40px' }}
        >
          <ArrowLeft size={17} /> {t('seedGuide.backToList')}
        </button>

        {selectedCrops.length < 3 && availableToAdd.length > 0 && (
          <div style={{ display: 'flex', alignItems: 'center', gap: '8px' }}>
            <Plus size={16} style={{ color: '#166534' }} />
            <select
              value=""
              onChange={(e) => {
                const chosen = allCrops.find((c) => c.slug === e.target.value);
                if (chosen) onSelectSlot(selectedCrops.length, chosen);
              }}
              aria-label="Add crop to compare"
              style={{ padding: '9px 12px', borderRadius: '10px', border: '1px solid #d8e5da', background: 'white', fontSize: '13.5px', fontWeight: 600 }}
            >
              <option value="">+ {t('seedGuide.addToCompare')} ({selectedCrops.length}/3)</option>
              {availableToAdd.map((c) => (
                <option key={c.slug} value={c.slug}>
                  {getLocalizedValue(c.names, lang)} ({c.names.en})
                </option>
              ))}
            </select>
          </div>
        )}
      </div>

      <div style={{ background: 'white', borderRadius: '18px', border: '1px solid #d8e5da', padding: '26px' }}>
        <div style={{ marginBottom: '20px' }}>
          <h2 style={{ margin: '0 0 6px 0', color: '#166534', fontSize: '22px', fontFamily: 'Manrope, sans-serif', display: 'flex', alignItems: 'center', gap: '9px' }}>
            <GitCompare size={22} /> {t('seedGuide.compareTitle')}
          </h2>
          <p style={{ margin: 0, color: '#627168', fontSize: '14px' }}>
            {t('seedGuide.compareSubtitle')}
          </p>
        </div>

        {selectedCrops.length < 2 ? (
          <EmptyState
            icon={<GitCompare size={40} />}
            title={t('seedGuide.compareNeedTwo')}
            description={t('seedGuide.compareSubtitle')}
            action={
              <button type="button" onClick={onBack} className="primary-btn">
                {t('seedGuide.backToList')}
              </button>
            }
          />
        ) : (
          <div style={{ overflowX: 'auto' }}>
            <table style={{ width: '100%', borderCollapse: 'collapse', textAlign: 'left', minWidth: '640px' }}>
              <thead>
                <tr style={{ borderBottom: '2px solid #dcfce7', background: '#f0fdf4' }}>
                  <th style={{ padding: '14px 16px', width: '190px', color: '#166534', fontSize: '13.5px' }}>
                    {t('seedGuide.attribute')}
                  </th>
                  {comparison.crops.map((crop, idx) => (
                    <th key={crop.slug} style={{ padding: '14px 16px', verticalAlign: 'top' }}>
                      <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', gap: '8px', marginBottom: '8px' }}>
                        <select
                          value={crop.slug}
                          onChange={(e) => {
                            const nextCrop = allCrops.find((c) => c.slug === e.target.value);
                            if (nextCrop) onSelectSlot(idx, nextCrop);
                          }}
                          aria-label={`${t('seedGuide.slot')} ${idx + 1}`}
                          style={{ padding: '6px 10px', borderRadius: '8px', border: '1px solid #bbf7d0', background: 'white', fontWeight: 700, color: '#166534', fontSize: '13.5px', maxWidth: '180px' }}
                        >
                          {allCrops.map((opt) => {
                            const takenElsewhere = selectedCrops.some((s, sIdx) => sIdx !== idx && s.slug === opt.slug);
                            return (
                              <option key={opt.slug} value={opt.slug} disabled={takenElsewhere}>
                                {getLocalizedValue(opt.names, lang)}
                              </option>
                            );
                          })}
                        </select>

                        <button
                          type="button"
                          onClick={() => onRemoveSlot(crop.slug)}
                          aria-label={`Remove ${crop.names.en}`}
                          style={{ background: '#fee2e2', color: '#991b1b', borderRadius: '6px', padding: '4px', display: 'grid', placeItems: 'center' }}
                        >
                          <X size={14} />
                        </button>
                      </div>

                      <div
                        onClick={() => onOpenCrop(crop)}
                        style={{ display: 'flex', alignItems: 'center', gap: '10px', cursor: 'pointer' }}
                      >
                        <img
                          src={crop.image}
                          alt={getLocalizedValue(crop.names, lang)}
                          style={{ width: '48px', height: '34px', objectFit: 'cover', borderRadius: '6px', border: '1px solid #d8e5da' }}
                        />
                        <div>
                          <div style={{ fontSize: '14.5px', fontWeight: 700, color: '#17351f' }}>
                            {getLocalizedValue(crop.names, lang)}
                          </div>
                          <div style={{ fontSize: '11.5px', color: '#627168', fontStyle: 'italic', fontWeight: 400 }}>
                            {crop.scientificName}
                          </div>
                        </div>
                      </div>
                    </th>
                  ))}
                </tr>
              </thead>
              <tbody>
                {comparison.rows.map((row) => (
                  <tr key={row.key} style={{ borderBottom: '1px solid #e5eee7' }}>
                    <td style={{ padding: '14px 16px', fontWeight: 700, color: '#35503e', fontSize: '13.5px', background: '#fbfefb', verticalAlign: 'top' }}>
                      {row.label}
                    </td>
                    {row.values.map((val, idx) => (
                      <td key={idx} style={{ padding: '14px 16px', fontSize: '13.5px', color: '#17351f', lineHeight: 1.5, verticalAlign: 'top' }}>
                        {val}
                      </td>
                    ))}
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        )}
      </div>
    </div>
  );
};

export default CropComparePanel;
