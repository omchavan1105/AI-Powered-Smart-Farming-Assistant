import { supabase } from '../lib/supabase';
import { securityService } from './securityService';

const DEMO_STORAGE_KEY = 'krishisetu_demo_land_records';
const ACCEPTED_DOC_TYPES = ['image/jpeg', 'image/jpg', 'image/png', 'image/webp', 'application/pdf'];
const ACCEPTED_EXTENSIONS = ['.jpg', '.jpeg', '.png', '.webp', '.pdf'];
const MAX_FILE_SIZE_MB = 6;

function inferDocMimeType(file) {
  if (file?.type && ACCEPTED_DOC_TYPES.includes(file.type.toLowerCase())) {
    return file.type.toLowerCase();
  }
  const name = String(file?.name || '').toLowerCase();
  if (name.endsWith('.pdf')) return 'application/pdf';
  if (name.endsWith('.png')) return 'image/png';
  if (name.endsWith('.webp')) return 'image/webp';
  if (name.endsWith('.jpg') || name.endsWith('.jpeg')) return 'image/jpeg';
  return '';
}

function fileToBase64(file) {
  return new Promise((resolve, reject) => {
    const reader = new FileReader();
    reader.onload = () => {
      const result = String(reader.result || '');
      const base64 = result.includes(',') ? result.split(',')[1] : result;
      resolve(base64);
    };
    reader.onerror = () => reject(new Error('Failed to read selected document file.'));
    reader.readAsDataURL(file);
  });
}

export const landService = {
  /**
   * Validates and runs real 7/12 (Satbara) OCR via Supabase Edge Function `satbara_ocr`.
   */
  extract712Document: async (file, language = 'en', farmerId = null) => {
    if (!file) throw new Error('Please select a 7/12 image or PDF file.');
    const resolvedMime = inferDocMimeType(file);
    const hasAllowedExt = ACCEPTED_EXTENSIONS.some(ext => String(file.name || '').toLowerCase().endsWith(ext));
    if (!resolvedMime && !hasAllowedExt) {
      throw new Error('Unsupported format. Upload JPG, PNG, WEBP, or PDF.');
    }
    if (file.size > MAX_FILE_SIZE_MB * 1024 * 1024) {
      throw new Error(`File exceeds ${MAX_FILE_SIZE_MB}MB limit.`);
    }

    if (farmerId === 'demo-farmer-001') {
      throw new Error('7/12 AI OCR requires a signed-in Supabase account. In Quick Demo mode, you can enter 7/12 details manually below.');
    }

    const { data: sessionData } = await supabase.auth.getSession();
    if (!sessionData?.session?.access_token) {
      throw new Error('Please sign in with an email account to run cloud 7/12 OCR, or enter details manually.');
    }

    const imageBase64 = await fileToBase64(file);

    const { data, error } = await supabase.functions.invoke('satbara_ocr', {
      body: {
        imageBase64,
        mimeType: resolvedMime,
        language
      }
    });

    if (error) {
      throw new Error('7/12 OCR service is temporarily unavailable. You can enter the 7/12 details manually below.');
    }

    if (!data || data.success === false) {
      throw new Error(data?.error || 'Could not extract fields from the uploaded 7/12 document.');
    }

    return data.extracted;
  },

  /**
   * Encrypts sensitive 7/12 fields (Survey/Gat No., Khata No., Owner Name) using AES-256-GCM
   * before persisting to Supabase `land_records` (or localStorage for Demo Farmer).
   */
  saveLandRecord: async (record, farmerId, passphrase) => {
    if (!farmerId) throw new Error('Farmer account is required to save land records.');
    if (!passphrase || passphrase.length < 4) {
      throw new Error('Enter an encryption passphrase (min 4 characters) to protect sensitive 7/12 fields with AES-256-GCM.');
    }

    const sensitivePayloadObj = {
      survey_gat_no: record.surveyGatNo || '',
      khata_no: record.khataNo || '',
      owner_name: record.ownerName || ''
    };
    const encryptedEnvelope = await securityService.encrypt(
      JSON.stringify(sensitivePayloadObj),
      passphrase
    );

    const row = {
      farmer_id: farmerId,
      district: record.district || null,
      taluka: record.taluka || null,
      village: record.village || null,
      land_type: record.landType || 'Dryland (Jirayat)',
      cultivable_area_ha: Number(record.cultivableAreaHa) || 0,
      pot_kharab_ha: Number(record.potKharabHa) || 0,
      area_acres: Number(record.areaAcres) || 0,
      crops_listed: record.cropsListed || null,
      estimated_value_inr: record.estimatedValueInr ? Number(record.estimatedValueInr) : null,
      valuation_basis: record.valuationBasis || null,
      encrypted_sensitive_payload: encryptedEnvelope,
      ocr_source: record.ocrSource || 'manual-entry',
      ocr_confidence: record.ocrConfidence ? Number(record.ocrConfidence) : null
    };

    if (farmerId === 'demo-farmer-001') {
      const demoRow = {
        ...row,
        id: 'demo-land-' + Date.now(),
        created_at: new Date().toISOString()
      };
      const existing = JSON.parse(localStorage.getItem(DEMO_STORAGE_KEY) || '[]');
      existing.unshift(demoRow);
      localStorage.setItem(DEMO_STORAGE_KEY, JSON.stringify(existing));
      return demoRow;
    }

    const { data, error } = await supabase
      .from('land_records')
      .insert(row)
      .select()
      .single();

    if (error) throw error;
    return data;
  },

  getLandRecords: async (farmerId) => {
    if (!farmerId) return [];
    if (farmerId === 'demo-farmer-001') {
      try {
        return JSON.parse(localStorage.getItem(DEMO_STORAGE_KEY) || '[]');
      } catch {
        return [];
      }
    }

    try {
      const { data, error } = await supabase
        .from('land_records')
        .select('*')
        .eq('farmer_id', farmerId)
        .order('created_at', { ascending: false });

      if (error) throw error;
      return data || [];
    } catch (err) {
      console.error('Error loading land records:', err);
      return [];
    }
  },

  decryptSensitiveFields: async (record, passphrase) => {
    if (!record?.encrypted_sensitive_payload) {
      return null;
    }
    const plainJson = await securityService.decrypt(record.encrypted_sensitive_payload, passphrase);
    return JSON.parse(plainJson);
  },

  deleteLandRecord: async (recordId, farmerId) => {
    if (farmerId === 'demo-farmer-001') {
      const existing = JSON.parse(localStorage.getItem(DEMO_STORAGE_KEY) || '[]');
      const updated = existing.filter(r => r.id !== recordId);
      localStorage.setItem(DEMO_STORAGE_KEY, JSON.stringify(updated));
      return;
    }

    const { error } = await supabase
      .from('land_records')
      .delete()
      .eq('id', recordId)
      .eq('farmer_id', farmerId);

    if (error) throw error;
  }
};
