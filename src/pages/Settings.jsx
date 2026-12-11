import React, { useState } from 'react';
import { useLanguage } from '../context/LanguageContext';
import { securityService } from '../services/securityService';
import { Languages, Check, ShieldCheck, Lock, Unlock, AlertCircle } from 'lucide-react';

const Settings = () => {
  const { t, language, setLanguage } = useLanguage();
  const posture = securityService.getSecurityPosture();

  const [sampleText, setSampleText] = useState('Survey/Gat No: 142/2 | Khata: 88 | Area: 1.60 Ha');
  const [passphrase, setPassphrase] = useState('KrishiSetu@2026');
  const [encryptedEnvelope, setEncryptedEnvelope] = useState(null);
  const [decryptedText, setDecryptedText] = useState('');
  const [cryptoError, setCryptoError] = useState('');
  const [busy, setBusy] = useState(false);

  const handleEncrypt = async (e) => {
    e.preventDefault();
    setCryptoError('');
    setDecryptedText('');
    setBusy(true);
    try {
      const env = await securityService.encrypt(sampleText, passphrase);
      setEncryptedEnvelope(env);
    } catch (err) {
      setCryptoError(err.message);
    } finally {
      setBusy(false);
    }
  };

  const handleDecrypt = async () => {
    if (!encryptedEnvelope) return;
    setCryptoError('');
    setBusy(true);
    try {
      const plain = await securityService.decrypt(encryptedEnvelope, passphrase);
      setDecryptedText(plain);
    } catch (err) {
      setDecryptedText('');
      setCryptoError(err.message);
    } finally {
      setBusy(false);
    }
  };

  const handleTamperTest = async () => {
    if (!encryptedEnvelope) return;
    setCryptoError('');
    setDecryptedText('');
    const tampered = {
      ...encryptedEnvelope,
      ciphertext: 'A' + encryptedEnvelope.ciphertext.slice(1)
    };
    try {
      await securityService.decrypt(tampered, passphrase);
    } catch (err) {
      setCryptoError(`Tamper Check Passed — ${err.message}`);
    }
  };

  const langOptions = [
    { code: 'en', label: 'English', sub: 'English' },
    { code: 'hi', label: 'हिंदी', sub: 'Hindi' },
    { code: 'mr', label: 'मराठी', sub: 'Marathi' }
  ];

  return (
    <div style={{ maxWidth: '800px', margin: '0 auto' }}>
      <header style={{ marginBottom: '30px' }}>
        <h1 style={{ color: '#166534', margin: '0 0 10px 0', fontFamily: 'Manrope, sans-serif' }}>{t('sidebar.settings')}</h1>
        <p style={{ color: '#627168', margin: 0 }}>{t('settings.subtitle')}</p>
      </header>

      <div style={{ background: 'white', padding: '30px', borderRadius: '16px', border: '1px solid #e5eee7', marginBottom: '30px' }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: '10px', marginBottom: '20px' }}>
          <div style={{ background: '#e7f5e9', padding: '8px', borderRadius: '8px', color: '#166534' }}>
            <Languages size={20} />
          </div>
          <h2 style={{ color: '#17351f', margin: 0, fontSize: '18px' }}>{t('settings.language')}</h2>
        </div>
        
        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(200px, 1fr))', gap: '15px' }}>
          {langOptions.map((opt) => {
            const isSelected = language === opt.code;
            return (
              <button 
                key={opt.code}
                onClick={() => setLanguage(opt.code)}
                style={{ 
                  padding: '16px 20px', 
                  borderRadius: '12px', 
                  border: isSelected ? '2px solid #166534' : '1px solid #d8e5da', 
                  background: isSelected ? '#f0fdf4' : 'white', 
                  display: 'flex',
                  justifyContent: 'space-between',
                  alignItems: 'center',
                  cursor: 'pointer',
                  textAlign: 'left',
                  transition: 'all 0.2s ease',
                  minHeight: '44px'
                }}
              >
                <div>
                  <strong style={{ display: 'block', color: isSelected ? '#166534' : '#17351f', fontSize: '16px' }}>{opt.label}</strong>
                  <span style={{ color: '#718278', fontSize: '12px' }}>{opt.sub}</span>
                </div>
                {isSelected && (
                  <div style={{ width: '24px', height: '24px', borderRadius: '50%', background: '#166534', color: 'white', display: 'grid', placeItems: 'center' }}>
                    <Check size={14} />
                  </div>
                )}
              </button>
            );
          })}
        </div>
      </div>

      {/* AES-256-GCM Data Security Panel */}
      <div style={{ background: 'white', padding: '30px', borderRadius: '16px', border: '1px solid #e5eee7', marginBottom: '30px' }}>
        <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', flexWrap: 'wrap', gap: '10px', marginBottom: '20px' }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: '10px' }}>
            <div style={{ background: '#e7f5e9', padding: '8px', borderRadius: '8px', color: '#166534' }}>
              <ShieldCheck size={20} />
            </div>
            <div>
              <h2 style={{ color: '#17351f', margin: 0, fontSize: '18px' }}>Data Security &amp; AES-256-GCM Encryption</h2>
              <p style={{ margin: '2px 0 0', fontSize: '12.5px', color: '#627168' }}>
                Client-side authenticated encryption protecting sensitive farm &amp; land metadata.
              </p>
            </div>
          </div>
          <span style={{
            padding: '4px 12px',
            borderRadius: '20px',
            fontSize: '12px',
            fontWeight: 700,
            background: posture.webCryptoSupported ? '#dcfce7' : '#fef2f2',
            color: posture.webCryptoSupported ? '#166534' : '#991b1b'
          }}>
            {posture.webCryptoSupported ? 'Web Crypto AES-256-GCM Active' : 'Web Crypto Unavailable'}
          </span>
        </div>

        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(220px, 1fr))', gap: '12px', marginBottom: '20px' }}>
          <div style={{ background: '#f8fcf8', padding: '12px 14px', borderRadius: '10px', border: '1px solid #e5eee7' }}>
            <span style={{ fontSize: '11px', color: '#627168', textTransform: 'uppercase', fontWeight: 700 }}>Cipher &amp; Integrity</span>
            <p style={{ margin: '4px 0 0', fontSize: '13px', color: '#17351f', fontWeight: 600 }}>{posture.cipher}</p>
          </div>
          <div style={{ background: '#f8fcf8', padding: '12px 14px', borderRadius: '10px', border: '1px solid #e5eee7' }}>
            <span style={{ fontSize: '11px', color: '#627168', textTransform: 'uppercase', fontWeight: 700 }}>Key Derivation</span>
            <p style={{ margin: '4px 0 0', fontSize: '13px', color: '#17351f', fontWeight: 600 }}>{posture.kdf}</p>
          </div>
          <div style={{ background: '#f8fcf8', padding: '12px 14px', borderRadius: '10px', border: '1px solid #e5eee7' }}>
            <span style={{ fontSize: '11px', color: '#627168', textTransform: 'uppercase', fontWeight: 700 }}>Database Access Control</span>
            <p style={{ margin: '4px 0 0', fontSize: '13px', color: '#17351f', fontWeight: 600 }}>{posture.databaseIsolation}</p>
          </div>
        </div>

        {/* Live Interactive AES-256-GCM Verification */}
        <form onSubmit={handleEncrypt} style={{ borderTop: '1px solid #f0f4f1', paddingTop: '18px', display: 'flex', flexDirection: 'column', gap: '12px' }}>
          <strong style={{ fontSize: '14px', color: '#17351f' }}>Live AES-256-GCM Encryption &amp; Integrity Test</strong>
          <div style={{ display: 'grid', gridTemplateColumns: 'repeat(auto-fit, minmax(220px, 1fr))', gap: '10px' }}>
            <div>
              <label style={{ display: 'block', fontSize: '12px', color: '#627168', marginBottom: '4px' }}>Sensitive Farm / 7-12 Data</label>
              <input
                type="text"
                value={sampleText}
                onChange={(e) => setSampleText(e.target.value)}
                style={{ width: '100%', padding: '10px 12px', borderRadius: '8px', border: '1px solid #d8e5da', fontSize: '13px' }}
              />
            </div>
            <div>
              <label style={{ display: 'block', fontSize: '12px', color: '#627168', marginBottom: '4px' }}>Encryption Passphrase</label>
              <input
                type="password"
                value={passphrase}
                onChange={(e) => setPassphrase(e.target.value)}
                style={{ width: '100%', padding: '10px 12px', borderRadius: '8px', border: '1px solid #d8e5da', fontSize: '13px' }}
              />
            </div>
          </div>

          <div style={{ display: 'flex', gap: '10px', flexWrap: 'wrap' }}>
            <button type="submit" disabled={busy} className="primary-btn" style={{ padding: '10px 16px', fontSize: '13px', display: 'inline-flex', alignItems: 'center', gap: '6px', minHeight: '44px' }}>
              <Lock size={15} /> Encrypt (AES-256-GCM)
            </button>
            {encryptedEnvelope && (
              <>
                <button type="button" onClick={handleDecrypt} disabled={busy} className="secondary-btn" style={{ padding: '10px 16px', fontSize: '13px', display: 'inline-flex', alignItems: 'center', gap: '6px', minHeight: '44px' }}>
                  <Unlock size={15} /> Decrypt &amp; Verify
                </button>
                <button type="button" onClick={handleTamperTest} disabled={busy} className="secondary-btn" style={{ padding: '10px 16px', fontSize: '13px', color: '#991b1b', borderColor: '#fecaca', minHeight: '44px' }}>
                  Test GCM Tamper Rejection
                </button>
              </>
            )}
          </div>

          {encryptedEnvelope && (
            <div style={{ background: '#f8fafc', padding: '12px', borderRadius: '10px', border: '1px solid #e2e8f0', fontSize: '12px', fontFamily: 'monospace', wordBreak: 'break-all', color: '#334155' }}>
              <div><strong>alg:</strong> {encryptedEnvelope.alg} | <strong>kdf:</strong> {encryptedEnvelope.kdf} ({encryptedEnvelope.iterations} iter)</div>
              <div><strong>iv (96-bit):</strong> {encryptedEnvelope.iv}</div>
              <div><strong>salt (128-bit):</strong> {encryptedEnvelope.salt}</div>
              <div><strong>ciphertext + GCM tag:</strong> {encryptedEnvelope.ciphertext}</div>
            </div>
          )}

          {decryptedText && (
            <div style={{ background: '#f0fdf4', padding: '10px 14px', borderRadius: '8px', border: '1px solid #bbf7d0', color: '#166534', fontSize: '13px' }}>
              <strong>Verified Decrypted Output:</strong> {decryptedText}
            </div>
          )}

          {cryptoError && (
            <div style={{ background: '#fef2f2', padding: '10px 14px', borderRadius: '8px', border: '1px solid #fecaca', color: '#991b1b', fontSize: '13px', display: 'flex', alignItems: 'center', gap: '8px' }}>
              <AlertCircle size={16} style={{ flexShrink: 0 }} />
              <span>{cryptoError}</span>
            </div>
          )}
        </form>
      </div>
    </div>
  );
};

export default Settings;