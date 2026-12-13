import React, { useState, useEffect, useRef } from 'react';
import { useLanguage } from '../context/LanguageContext';
import { useAuth } from '../context/AuthContext';
import { landService } from '../services/landService';
import { calculateLandValuation } from '../services/landValuationEngine';
import { Card, Badge, SectionHeading, DataBadge, EmptyState } from '../components/ui';
import {
  FileText,
  UploadCloud,
  Lock,
  Unlock,
  Calculator,
  Trash2,
  Loader2,
  AlertTriangle,
  CheckCircle2,
  ShieldCheck
} from 'lucide-react';

const LandRecords = () => {
  const { t, language } = useLanguage();
  const { user, profile } = useAuth();
  const fileRef = useRef(null);

  const [selectedFile, setSelectedFile] = useState(null);
  const [previewUrl, setPreviewUrl] = useState(null);
  const [ocrLoading, setOcrLoading] = useState(false);
  const [ocrError, setOcrError] = useState('');
  const [ocrNotes, setOcrNotes] = useState('');
  const [ocrSource, setOcrSource] = useState('manual-entry');
  const [ocrConfidence, setOcrConfidence] = useState(null);

  // Editable 7/12 & valuation inputs
  const [district, setDistrict] = useState(profile?.district || '');
  const [taluka, setTaluka] = useState('');
  const [village, setVillage] = useState(profile?.village || '');
  const [surveyGatNo, setSurveyGatNo] = useState('');
  const [khataNo, setKhataNo] = useState('');
  const [ownerName, setOwnerName] = useState(profile?.full_name || '');
  const [cultivableAreaHa, setCultivableAreaHa] = useState('');
  const [potKharabHa, setPotKharabHa] = useState('0');
  const [landType, setLandType] = useState('Dryland (Jirayat)');
  const [soilType, setSoilType] = useState(profile?.soil_type || 'Black Soil');
  const [roadAccess, setRoadAccess] = useState('village_track');
  const [cropsListed, setCropsListed] = useState('');
  const [customRatePerAcre, setCustomRatePerAcre] = useState('');

  // Vault encryption + saved records
  const [passphrase, setPassphrase] = useState('');
  const [saving, setSaving] = useState(false);
  const [saveMessage, setSaveMessage] = useState('');
  const [saveError, setSaveError] = useState('');
  const [records, setRecords] = useState([]);
  const [loadingRecords, setLoadingRecords] = useState(true);
  const [unlockPassphrase, setUnlockPassphrase] = useState('');
  const [decryptedById, setDecryptedById] = useState({});
  const [decryptError, setDecryptError] = useState('');

  useEffect(() => {
    const load = async () => {
      if (!user) return;
      setLoadingRecords(true);
      const list = await landService.getLandRecords(user.id);
      setRecords(list);
      setLoadingRecords(false);
    };
    load();
  }, [user]);

  const valuation = calculateLandValuation({
    cultivableAreaHa,
    potKharabHa,
    landType,
    soilType,
    roadAccess,
    customRatePerAcreInr: customRatePerAcre || null
  });

  const handleFileChange = (e) => {
    setOcrError('');
    setOcrNotes('');
    const file = e.target.files?.[0];
    if (!file) return;
    setSelectedFile(file);
    if (file.type.startsWith('image/')) {
      setPreviewUrl(URL.createObjectURL(file));
    } else {
      setPreviewUrl(null);
    }
  };

  const handleRunOcr = async () => {
    if (!selectedFile) return;
    setOcrLoading(true);
    setOcrError('');
    setOcrNotes('');
    try {
      const ext = await landService.extract712Document(selectedFile, language, user?.id);
      if (ext.is_valid_7_12 === false) {
        setOcrError(ext.notes || 'Uploaded document does not appear to be a valid 7/12 (Satbara) extract.');
        return;
      }
      if (ext.district) setDistrict(ext.district);
      if (ext.taluka) setTaluka(ext.taluka);
      if (ext.village) setVillage(ext.village);
      if (ext.survey_gat_no) setSurveyGatNo(ext.survey_gat_no);
      if (ext.khata_no) setKhataNo(ext.khata_no);
      if (ext.owner_name) setOwnerName(ext.owner_name);
      if (ext.cultivable_area_ha != null) setCultivableAreaHa(String(ext.cultivable_area_ha));
      if (ext.pot_kharab_ha != null) setPotKharabHa(String(ext.pot_kharab_ha));
      if (ext.land_type) setLandType(ext.land_type);
      if (ext.crops_listed) setCropsListed(ext.crops_listed);
      setOcrSource('gemini-vision-ocr');
      setOcrConfidence(ext.confidence_pct ?? null);
      setOcrNotes(ext.notes || '7/12 fields extracted. Please verify all numbers before saving.');
    } catch (err) {
      setOcrError(err.message || 'OCR extraction failed.');
    } finally {
      setOcrLoading(false);
    }
  };

  const handleSaveRecord = async (e) => {
    e.preventDefault();
    setSaveError('');
    setSaveMessage('');
    if (!valuation.hasValidArea) {
      setSaveError('Please enter a valid cultivable area (in Hectares) greater than 0.');
      return;
    }

    setSaving(true);
    try {
      const saved = await landService.saveLandRecord(
        {
          district,
          taluka,
          village,
          surveyGatNo,
          khataNo,
          ownerName,
          cultivableAreaHa,
          potKharabHa,
          areaAcres: valuation.area.cultivableAcres,
          landType,
          cropsListed,
          estimatedValueInr: valuation.estimatedValueInr,
          valuationBasis: valuation.valuationBasis,
          ocrSource,
          ocrConfidence
        },
        user?.id,
        passphrase
      );
      setRecords(prev => [saved, ...prev]);
      setSaveMessage('7/12 record saved with AES-256-GCM encrypted owner & survey details.');
      setPassphrase('');
    } catch (err) {
      setSaveError(err.message || 'Failed to save land record.');
    } finally {
      setSaving(false);
    }
  };

  const handleUnlockRecord = async (rec) => {
    setDecryptError('');
    if (!unlockPassphrase) {
      setDecryptError('Enter your encryption passphrase above to unlock saved 7/12 PII.');
      return;
    }
    try {
      const plain = await landService.decryptSensitiveFields(rec, unlockPassphrase);
      setDecryptedById(prev => ({ ...prev, [rec.id]: plain }));
    } catch (err) {
      setDecryptError(err.message);
    }
  };

  const handleDelete = async (id) => {
    try {
      await landService.deleteLandRecord(id, user?.id);
      setRecords(prev => prev.filter(r => r.id !== id));
    } catch (err) {
      setSaveError(err.message || 'Could not delete record.');
    }
  };

  return (
    <div style={{ maxWidth: '1050px', margin: '0 auto' }}>
      <header style={{ marginBottom: '25px', display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', flexWrap: 'wrap', gap: '12px' }}>
        <SectionHeading
          title={t('sidebar.landRecords')}
          subtitle="Upload 7/12 (सातबारा उतारा) extract for OCR parsing, calculate land valuation, and store sensitive details with AES-256-GCM encryption."
          style={{ marginBottom: 0 }}
        />
        <div style={{ display: 'flex', gap: '8px', flexWrap: 'wrap' }}>
          <DataBadge type={ocrSource === 'gemini-vision-ocr' ? 'ai' : 'farmer'} customLabel={ocrSource === 'gemini-vision-ocr' ? '7/12 Vision OCR' : 'Farmer Entry'} />
          <DataBadge type="rule-based" customLabel="AES-256-GCM Protected" />
        </div>
      </header>

      {/* 1. Upload & OCR Extraction Card */}
      <Card white resting style={{ marginBottom: '24px' }}>
        <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', flexWrap: 'wrap', gap: '10px', marginBottom: '16px' }}>
          <h2 style={{ margin: 0, fontSize: '18px', color: '#17351f', display: 'flex', alignItems: 'center', gap: '8px' }}>
            <FileText size={20} color="#166534" /> 7/12 Document OCR Extractor
          </h2>
          {ocrConfidence != null && (
            <Badge variant={ocrConfidence >= 75 ? 'success' : 'warning'} small>
              OCR Confidence: {ocrConfidence}%
            </Badge>
          )}
        </div>

        <div style={{ display: 'flex', gap: '16px', flexWrap: 'wrap', alignItems: 'center' }}>
          <input
            ref={fileRef}
            id="satbara-upload"
            type="file"
            accept="image/jpeg,image/png,image/webp,application/pdf"
            onChange={handleFileChange}
            style={{ display: 'none' }}
          />
          <label htmlFor="satbara-upload" className="secondary-btn" style={{ display: 'inline-flex', alignItems: 'center', gap: '8px', cursor: 'pointer', minHeight: '44px' }}>
            <UploadCloud size={18} /> {selectedFile ? selectedFile.name : 'Choose 7/12 Photo / PDF'}
          </label>
          {selectedFile && (
            <button
              type="button"
              onClick={handleRunOcr}
              disabled={ocrLoading}
              className="primary-btn"
              style={{ display: 'inline-flex', alignItems: 'center', gap: '8px', minHeight: '44px' }}
            >
              {ocrLoading ? <Loader2 size={18} style={{ animation: 'spin 1s linear infinite' }} /> : <FileText size={18} />}
              {ocrLoading ? 'Extracting 7/12 Fields...' : 'Extract 7/12 Fields (OCR)'}
            </button>
          )}
        </div>

        {previewUrl && (
          <img src={previewUrl} alt="7/12 Preview" style={{ marginTop: '14px', maxHeight: '220px', borderRadius: '10px', border: '1px solid #e5eee7' }} />
        )}

        {ocrError && (
          <div style={{ marginTop: '14px', padding: '12px 14px', borderRadius: '10px', background: '#fef2f2', border: '1px solid #fecaca', color: '#991b1b', fontSize: '13px', display: 'flex', gap: '8px', alignItems: 'center' }}>
            <AlertTriangle size={16} style={{ flexShrink: 0 }} />
            <span>{ocrError}</span>
          </div>
        )}

        {ocrNotes && (
          <div style={{ marginTop: '14px', padding: '12px 14px', borderRadius: '10px', background: '#f0fdf4', border: '1px solid #bbf7d0', color: '#166534', fontSize: '13px', display: 'flex', gap: '8px', alignItems: 'center' }}>
            <CheckCircle2 size={16} style={{ flexShrink: 0 }} />
            <span>{ocrNotes}</span>
          </div>
        )}
      </Card>

      {/* 2. Editable 7/12 Form & Live Valuation Grid */}
      <div style={{ display: 'grid', gridTemplateColumns: '1.15fr 0.85fr', gap: '24px', marginBottom: '28px' }} className="land-grid">
        <Card white resting>
          <h2 style={{ margin: '0 0 16px', fontSize: '18px', color: '#17351f' }}>7/12 Details &amp; Encrypted Vault Save</h2>
          <form onSubmit={handleSaveRecord} style={{ display: 'flex', flexDirection: 'column', gap: '14px' }}>
            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(160px, 1fr))', gap: '12px' }}>
              <div>
                <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#627168', marginBottom: '4px' }}>District (जिल्हा)</label>
                <input value={district} onChange={e => setDistrict(e.target.value)} placeholder="e.g. Pune" style={{ width: '100%', padding: '10px 12px', borderRadius: '8px', border: '1px solid #d8e5da' }} />
              </div>
              <div>
                <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#627168', marginBottom: '4px' }}>Taluka (तालुका)</label>
                <input value={taluka} onChange={e => setTaluka(e.target.value)} placeholder="e.g. Baramati" style={{ width: '100%', padding: '10px 12px', borderRadius: '8px', border: '1px solid #d8e5da' }} />
              </div>
              <div>
                <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#627168', marginBottom: '4px' }}>Village (गाव)</label>
                <input value={village} onChange={e => setVillage(e.target.value)} placeholder="e.g. Malegaon" style={{ width: '100%', padding: '10px 12px', borderRadius: '8px', border: '1px solid #d8e5da' }} />
              </div>
            </div>

            <div style={{ background: '#f8fcf8', padding: '12px', borderRadius: '10px', border: '1px solid #d8e5da' }}>
              <span style={{ fontSize: '11.5px', fontWeight: 700, color: '#166534', display: 'flex', alignItems: 'center', gap: '6px', marginBottom: '8px' }}>
                <Lock size={13} /> Protected Fields (Encrypted via AES-256-GCM before saving)
              </span>
              <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(150px, 1fr))', gap: '10px' }}>
                <div>
                  <label style={{ display: 'block', fontSize: '12px', color: '#627168', marginBottom: '4px' }}>Survey / Gat No.</label>
                  <input value={surveyGatNo} onChange={e => setSurveyGatNo(e.target.value)} placeholder="e.g. 142/2" style={{ width: '100%', padding: '9px 10px', borderRadius: '8px', border: '1px solid #d8e5da', background: 'white' }} />
                </div>
                <div>
                  <label style={{ display: 'block', fontSize: '12px', color: '#627168', marginBottom: '4px' }}>Khata No.</label>
                  <input value={khataNo} onChange={e => setKhataNo(e.target.value)} placeholder="e.g. 88" style={{ width: '100%', padding: '9px 10px', borderRadius: '8px', border: '1px solid #d8e5da', background: 'white' }} />
                </div>
                <div>
                  <label style={{ display: 'block', fontSize: '12px', color: '#627168', marginBottom: '4px' }}>Owner Name</label>
                  <input value={ownerName} onChange={e => setOwnerName(e.target.value)} placeholder="Name on 7/12" style={{ width: '100%', padding: '9px 10px', borderRadius: '8px', border: '1px solid #d8e5da', background: 'white' }} />
                </div>
              </div>
            </div>

            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(160px, 1fr))', gap: '12px' }}>
              <div>
                <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#627168', marginBottom: '4px' }}>Cultivable Area (Ha) *</label>
                <input type="number" step="0.01" min="0" value={cultivableAreaHa} onChange={e => setCultivableAreaHa(e.target.value)} placeholder="e.g. 1.60" required style={{ width: '100%', padding: '10px 12px', borderRadius: '8px', border: '1px solid #d8e5da' }} />
              </div>
              <div>
                <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#627168', marginBottom: '4px' }}>Pot-Kharab (Ha)</label>
                <input type="number" step="0.01" min="0" value={potKharabHa} onChange={e => setPotKharabHa(e.target.value)} placeholder="0.00" style={{ width: '100%', padding: '10px 12px', borderRadius: '8px', border: '1px solid #d8e5da' }} />
              </div>
              <div>
                <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#627168', marginBottom: '4px' }}>Land Category</label>
                <select value={landType} onChange={e => setLandType(e.target.value)} style={{ width: '100%', padding: '10px 12px', borderRadius: '8px', border: '1px solid #d8e5da', background: 'white' }}>
                  <option value="Dryland (Jirayat)">Dryland (Jirayat / जिरायत)</option>
                  <option value="Irrigated (Bagayat)">Irrigated (Bagayat / बागायत)</option>
                  <option value="Horticultural / Orchard">Horticultural / Orchard</option>
                </select>
              </div>
            </div>

            <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(160px, 1fr))', gap: '12px' }}>
              <div>
                <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#627168', marginBottom: '4px' }}>Soil Type</label>
                <select value={soilType} onChange={e => setSoilType(e.target.value)} style={{ width: '100%', padding: '10px 12px', borderRadius: '8px', border: '1px solid #d8e5da', background: 'white' }}>
                  <option value="Black Soil">Black Soil</option>
                  <option value="Alluvial Soil">Alluvial Soil</option>
                  <option value="Red Soil">Red Soil</option>
                  <option value="Laterite Soil">Laterite Soil</option>
                  <option value="Clay Soil">Clay Soil</option>
                  <option value="Sandy Soil">Sandy Soil</option>
                </select>
              </div>
              <div>
                <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#627168', marginBottom: '4px' }}>Road Connectivity</label>
                <select value={roadAccess} onChange={e => setRoadAccess(e.target.value)} style={{ width: '100%', padding: '10px 12px', borderRadius: '8px', border: '1px solid #d8e5da', background: 'white' }}>
                  <option value="highway">State / National Highway</option>
                  <option value="paved_road">Paved Village Road</option>
                  <option value="village_track">Farm Track / Pandhan</option>
                  <option value="interior">Interior (No Direct Road)</option>
                </select>
              </div>
              <div>
                <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#627168', marginBottom: '4px' }}>Local Ready Reckoner (₹/Acre optional)</label>
                <input type="number" min="0" value={customRatePerAcre} onChange={e => setCustomRatePerAcre(e.target.value)} placeholder="Leave blank for benchmark" style={{ width: '100%', padding: '10px 12px', borderRadius: '8px', border: '1px solid #d8e5da' }} />
              </div>
            </div>

            <div>
              <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#627168', marginBottom: '4px' }}>Crops Listed on 7/12 (पीक पाहणी)</label>
              <input value={cropsListed} onChange={e => setCropsListed(e.target.value)} placeholder="e.g. Sugarcane, Onion, Tomato" style={{ width: '100%', padding: '10px 12px', borderRadius: '8px', border: '1px solid #d8e5da' }} />
            </div>

            <div>
              <label style={{ display: 'block', fontSize: '12px', fontWeight: 600, color: '#166534', marginBottom: '4px' }}>AES-256-GCM Encryption Passphrase *</label>
              <input type="password" value={passphrase} onChange={e => setPassphrase(e.target.value)} placeholder="Passphrase to encrypt Survey/Khata/Owner before saving" required style={{ width: '100%', padding: '10px 12px', borderRadius: '8px', border: '1px solid #bbf7d0' }} />
            </div>

            {saveError && <div style={{ color: '#991b1b', fontSize: '13px', background: '#fef2f2', padding: '10px', borderRadius: '8px' }}>{saveError}</div>}
            {saveMessage && <div style={{ color: '#166534', fontSize: '13px', background: '#f0fdf4', padding: '10px', borderRadius: '8px' }}>{saveMessage}</div>}

            <button type="submit" disabled={saving} className="primary-btn" style={{ minHeight: '44px', display: 'flex', justifyContent: 'center', alignItems: 'center', gap: '8px' }}>
              {saving ? <Loader2 size={18} style={{ animation: 'spin 1s linear infinite' }} /> : <Lock size={17} />}
              {saving ? 'Encrypting & Saving...' : 'Encrypt (AES-256-GCM) & Save Land Record'}
            </button>
          </form>
        </Card>

        {/* Live Land Valuation Card */}
        <Card white resting style={{ alignSelf: 'start' }}>
          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: '14px', flexWrap: 'wrap', gap: '8px' }}>
            <h2 style={{ margin: 0, fontSize: '18px', color: '#17351f', display: 'flex', alignItems: 'center', gap: '8px' }}>
              <Calculator size={20} color="#166534" /> Land Valuation Estimator
            </h2>
            <DataBadge
              type={valuation.isBenchmarkEstimate ? 'sample' : 'farmer'}
              customLabel={valuation.isBenchmarkEstimate ? 'Approx. Benchmark' : 'User Rate'}
            />
          </div>

          {!valuation.hasValidArea ? (
            <EmptyState
              icon={<Calculator size={32} />}
              title="Enter Cultivable Area"
              description="Enter Hectares manually or extract from a 7/12 photo to calculate Acres, Gunthas, and approximate agricultural land value."
            />
          ) : (
            <div style={{ display: 'flex', flexDirection: 'column', gap: '14px' }}>
              <div style={{ background: 'linear-gradient(135deg, #166534, #14532d)', color: 'white', padding: '20px', borderRadius: '14px' }}>
                <span style={{ fontSize: '12px', color: '#dcfce7', fontWeight: 600 }}>Estimated Agricultural Land Value</span>
                <h2 style={{ margin: '4px 0', fontSize: '28px', fontFamily: "'Manrope', sans-serif" }}>
                  ₹{valuation.estimatedValueInr.toLocaleString('en-IN')}
                </h2>
                <span style={{ fontSize: '12px', color: '#bbf7d0' }}>
                  Range: ₹{valuation.rangeMinInr.toLocaleString('en-IN')} – ₹{valuation.rangeMaxInr.toLocaleString('en-IN')}
                </span>
              </div>

              <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '10px' }}>
                <div style={{ background: '#f8fcf8', padding: '12px', borderRadius: '10px', border: '1px solid #e5eee7' }}>
                  <span style={{ fontSize: '11px', color: '#627168' }}>Cultivable Acres</span>
                  <strong style={{ display: 'block', fontSize: '18px', color: '#17351f' }}>{valuation.area.cultivableAcres} Ac</strong>
                </div>
                <div style={{ background: '#f8fcf8', padding: '12px', borderRadius: '10px', border: '1px solid #e5eee7' }}>
                  <span style={{ fontSize: '11px', color: '#627168' }}>Area in Gunthas</span>
                  <strong style={{ display: 'block', fontSize: '18px', color: '#17351f' }}>{valuation.area.cultivableGuntha} G</strong>
                </div>
              </div>

              <div style={{ background: '#fffbeb', padding: '12px', borderRadius: '10px', border: '1px solid #fde68a', fontSize: '12.5px', color: '#92400e' }}>
                <strong>Basis:</strong> {valuation.valuationBasis}
                {valuation.isBenchmarkEstimate && (
                  <p style={{ margin: '6px 0 0', fontWeight: 600 }}>
                    Official IGR Ready Reckoner Rate: Data unavailable for this parcel unless entered manually above. This is an approximate guidance range only, not an official or legally certified valuation.
                  </p>
                )}
                <ul style={{ margin: '6px 0 0', paddingLeft: '18px' }}>
                  {valuation.factors.map((f, idx) => <li key={idx}>{f}</li>)}
                </ul>
              </div>
            </div>
          )}
        </Card>
      </div>

      {/* 3. Saved Encrypted 7/12 Vault */}
      <Card white resting>
        <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', flexWrap: 'wrap', gap: '12px', marginBottom: '16px' }}>
          <h2 style={{ margin: 0, fontSize: '18px', color: '#17351f', display: 'flex', alignItems: 'center', gap: '8px' }}>
            <ShieldCheck size={20} color="#166534" /> Encrypted 7/12 Land Vault ({records.length})
          </h2>
          <input
            type="password"
            value={unlockPassphrase}
            onChange={e => setUnlockPassphrase(e.target.value)}
            placeholder="Enter passphrase to unlock records"
            style={{ padding: '8px 12px', borderRadius: '8px', border: '1px solid #d8e5da', fontSize: '13px', minWidth: '240px' }}
          />
        </div>

        {decryptError && (
          <div style={{ marginBottom: '12px', padding: '10px', borderRadius: '8px', background: '#fef2f2', color: '#991b1b', fontSize: '13px' }}>
            {decryptError}
          </div>
        )}

        {loadingRecords ? (
          <div style={{ padding: '30px', textAlign: 'center', color: '#166534' }}>Loading saved land records...</div>
        ) : records.length === 0 ? (
          <EmptyState
            icon={<Lock size={32} />}
            title="No 7/12 Records Saved Yet"
            description="Extract or enter your 7/12 details above and save them with AES-256-GCM encryption."
          />
        ) : (
          <div style={{ display: 'flex', flexDirection: 'column', gap: '12px' }}>
            {records.map((rec) => {
              const unlocked = decryptedById[rec.id];
              return (
                <div key={rec.id} style={{ padding: '16px', borderRadius: '12px', border: '1px solid #e5eee7', background: '#fbfefb' }}>
                  <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', flexWrap: 'wrap', gap: '10px' }}>
                    <div>
                      <strong style={{ fontSize: '15px', color: '#17351f' }}>
                        {[rec.village, rec.taluka, rec.district].filter(Boolean).join(', ') || 'Saved Agricultural Plot'}
                      </strong>
                      <div style={{ fontSize: '13px', color: '#627168', marginTop: '4px' }}>
                        {rec.land_type} • {rec.cultivable_area_ha} Ha ({rec.area_acres} Acres)
                        {rec.estimated_value_inr ? ` • Est. ₹${Number(rec.estimated_value_inr).toLocaleString('en-IN')}` : ''}
                      </div>
                    </div>
                    <div style={{ display: 'flex', gap: '8px', alignItems: 'center' }}>
                      <Badge variant="success" small>AES-256-GCM</Badge>
                      {!unlocked && (
                        <button type="button" onClick={() => handleUnlockRecord(rec)} className="secondary-btn" style={{ padding: '6px 12px', fontSize: '12px', display: 'inline-flex', alignItems: 'center', gap: '4px', minHeight: '36px' }}>
                          <Unlock size={13} /> Decrypt PII
                        </button>
                      )}
                      <button type="button" onClick={() => handleDelete(rec.id)} title="Delete record" style={{ background: '#fef2f2', border: 'none', color: '#b91c1c', borderRadius: '8px', padding: '8px', cursor: 'pointer', minHeight: '36px', minWidth: '36px' }}>
                        <Trash2 size={15} />
                      </button>
                    </div>
                  </div>

                  {unlocked ? (
                    <div style={{ marginTop: '10px', padding: '10px 12px', borderRadius: '8px', background: '#f0fdf4', border: '1px solid #bbf7d0', fontSize: '13px', color: '#166534' }}>
                      <strong>Decrypted 7/12 Identity:</strong> Survey/Gat No: <code>{unlocked.survey_gat_no || '—'}</code> | Khata No: <code>{unlocked.khata_no || '—'}</code> | Owner: <strong>{unlocked.owner_name || '—'}</strong>
                    </div>
                  ) : (
                    <div style={{ marginTop: '10px', fontSize: '12px', color: '#64748b' }}>
                      <Lock size={12} style={{ display: 'inline', verticalAlign: 'middle', marginRight: '4px' }} />
                      Survey/Gat No., Khata No., and Owner Name are encrypted (`IV: {rec.encrypted_sensitive_payload?.iv?.slice(0, 10)}...`).
                    </div>
                  )}
                </div>
              );
            })}
          </div>
        )}
      </Card>

      <style>{`
        @media (max-width: 768px) {
          .land-grid {
            grid-template-columns: 1fr !important;
          }
        }
      `}</style>
    </div>
  );
};

export default LandRecords;
