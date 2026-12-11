import React, { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { useLanguage } from '../context/LanguageContext';
import { useAuth } from '../context/AuthContext';
import { Loader2 } from 'lucide-react';

const Auth = () => {
  const { t } = useLanguage();
  const { login, signup, loginAsDemo } = useAuth();
  const navigate = useNavigate();
  const [isLogin, setIsLogin] = useState(true);
  
  const [fullName, setFullName] = useState('');
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [confirmPassword, setConfirmPassword] = useState('');
  
  const [error, setError] = useState('');
  const [success, setSuccess] = useState('');
  const [loading, setLoading] = useState(false);

  const validateEmail = (email) => {
    return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
  };

  const validateForm = () => {
    setError('');
    setSuccess('');

    if (!email.trim()) {
      setError(t('auth.errorEmailRequired'));
      return false;
    }
    if (!validateEmail(email)) {
      setError(t('auth.errorEmailInvalid'));
      return false;
    }
    if (!password) {
      setError(t('auth.errorPasswordRequired'));
      return false;
    }
    if (password.length < 6) {
      setError(t('auth.errorPasswordShort'));
      return false;
    }

    if (!isLogin) {
      if (!fullName.trim()) {
        setError(t('auth.errorNameRequired'));
        return false;
      }
      if (password !== confirmPassword) {
        setError(t('auth.errorPasswordMismatch'));
        return false;
      }
    }

    return true;
  };

  const handleLoginSubmit = async (e) => {
    e.preventDefault();
    if (!validateForm()) return;

    setLoading(true);
    try {
      await login(email, password);
    } catch (err) {
      console.error("Login Error:", err);
      const msg = err.message || '';
      if (msg.includes('fetch failed') || msg.includes('Failed to fetch') || msg.includes('NetworkError') || err.name === 'AuthRetryableFetchError') {
        setError(t('auth.dbOffline'));
      } else if (msg.includes('Invalid login credentials')) {
        setError(`${t('auth.errorInvalidCredentials')} (If you are a new user, click "${t('auth.noAccount')}" below to Sign Up first.)`);
      } else if (msg.includes('Email not confirmed')) {
        setError(t('auth.errorEmailNotConfirmed'));
      } else {
        setError(msg || t('auth.errorLoginFailed'));
      }
    } finally {
      setLoading(false);
    }
  };

  const handleSignupSubmit = async (e) => {
    e.preventDefault();
    if (!validateForm()) return;

    setLoading(true);
    try {
      const data = await signup(email, password, fullName);
      
      if (data && data.user) {
        if (data.session) {
          // Auto-login successful — AuthContext will handle redirect
          setSuccess(t('auth.successSignup'));
        } else {
          // Email confirmation might be required
          setSuccess(t('auth.successCheckEmail'));
        }
      }
    } catch (err) {
      console.error("Signup Error:", err);
      const msg = err.message || '';
      if (msg.includes('fetch failed') || msg.includes('Failed to fetch') || msg.includes('NetworkError') || err.name === 'AuthRetryableFetchError') {
        setError(t('auth.dbOffline'));
      } else if (msg.includes('already registered') || msg.includes('already exists')) {
        setError(t('auth.errorEmailExists'));
      } else {
        setError(msg || t('auth.errorSignupFailed'));
      }
    } finally {
      setLoading(false);
    }
  };

  const switchMode = () => {
    setIsLogin(!isLogin);
    setError('');
    setSuccess('');
  };

  return (
    <div style={{ display: 'flex', justifyContent: 'center', alignItems: 'center', minHeight: '100vh', background: '#f8fcf8', padding: '20px' }}>
      <div style={{ background: 'white', padding: '36px 32px', borderRadius: '16px', boxShadow: '0 10px 30px rgba(0,0,0,0.06)', width: '100%', maxWidth: '420px', border: '1px solid #e8f0e9' }}>
        
        {/* Logo */}
        <div style={{ textAlign: 'center', marginBottom: '8px' }}>
          <div style={{ width: '52px', height: '52px', background: '#e7f5e9', borderRadius: '14px', display: 'inline-flex', justifyContent: 'center', alignItems: 'center', fontSize: '28px', marginBottom: '8px' }}>🌿</div>
          <h2 style={{ margin: '0 0 4px 0', color: '#166534', fontFamily: 'Manrope, sans-serif', fontSize: '24px', fontWeight: '700' }}>KrishiSetu</h2>
          <p style={{ margin: 0, color: '#667b6e', fontSize: '13px' }}>AI-Powered Smart Farming Assistant</p>
        </div>

        {/* Quick 1-Click Demo Login Button */}
        <div style={{ margin: '22px 0 16px 0', padding: '14px', background: '#f0fdf4', border: '1px solid #bbf7d0', borderRadius: '12px' }}>
          <button
            type="button"
            onClick={() => loginAsDemo()}
            style={{
              width: '100%',
              padding: '12px 16px',
              background: 'linear-gradient(135deg, #166534 0%, #15803d 100%)',
              color: 'white',
              border: 'none',
              borderRadius: '10px',
              cursor: 'pointer',
              fontWeight: '600',
              fontSize: '15px',
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              gap: '8px',
              boxShadow: '0 3px 10px rgba(22, 101, 52, 0.25)',
              transition: 'all 0.2s ease'
            }}
          >
            <span>🌾</span> {t('auth.demoLogin')}
          </button>
          <div style={{ textAlign: 'center', fontSize: '12px', color: '#15803d', marginTop: '7px', fontWeight: '500' }}>
            {t('auth.demoSubtitle')}
          </div>
        </div>

        {/* Divider */}
        <div style={{ display: 'flex', alignItems: 'center', margin: '18px 0', gap: '10px' }}>
          <div style={{ flex: 1, height: '1px', background: '#e2ece4' }} />
          <span style={{ fontSize: '11px', color: '#88988e', fontWeight: 700, letterSpacing: '0.5px' }}>{t('auth.orDivider')}</span>
          <div style={{ flex: 1, height: '1px', background: '#e2ece4' }} />
        </div>

        <h3 style={{ textAlign: 'center', marginBottom: '18px', color: '#374151', fontWeight: '600', fontSize: '15px' }}>
          {isLogin ? t('auth.signIn') : t('auth.signUp')}
        </h3>
        
        {error && (
          <div style={{ color: '#991b1b', marginBottom: '15px', textAlign: 'center', fontSize: '13px', padding: '12px 14px', background: '#fef2f2', borderRadius: '10px', border: '1px solid #fecaca', lineHeight: 1.45 }}>
            <div>{error}</div>
            <button 
              type="button" 
              onClick={() => loginAsDemo()}
              style={{ marginTop: '10px', background: '#166534', color: 'white', border: 'none', padding: '7px 16px', borderRadius: '8px', fontSize: '13px', cursor: 'pointer', fontWeight: 600 }}
            >
              🌾 {t('auth.demoLogin')}
            </button>
          </div>
        )}

        {success && (
          <div style={{ color: '#166534', marginBottom: '15px', textAlign: 'center', fontSize: '14px', padding: '12px 15px', background: '#f0fdf4', borderRadius: '10px', border: '1px solid #bbf7d0', lineHeight: 1.4 }}>
            {success}
          </div>
        )}
        
        {isLogin ? (
          <form onSubmit={handleLoginSubmit} style={{ display: 'flex', flexDirection: 'column', gap: '15px' }}>
            <input type="email" placeholder={t('auth.email')} value={email} onChange={e => setEmail(e.target.value)} style={{ padding: '12px 15px', borderRadius: '10px', border: '1px solid #d8e5da', fontSize: '15px', outline: 'none', transition: 'border-color 0.2s' }} onFocus={e => e.target.style.borderColor = '#15803d'} onBlur={e => e.target.style.borderColor = '#d8e5da'} />
            <input type="password" placeholder={t('auth.password')} value={password} onChange={e => setPassword(e.target.value)} style={{ padding: '12px 15px', borderRadius: '10px', border: '1px solid #d8e5da', fontSize: '15px', outline: 'none', transition: 'border-color 0.2s' }} onFocus={e => e.target.style.borderColor = '#15803d'} onBlur={e => e.target.style.borderColor = '#d8e5da'} />
            
            <button type="submit" className="primary-btn" disabled={loading} style={{ marginTop: '5px', opacity: loading ? 0.7 : 1, display: 'flex', justifyContent: 'center', alignItems: 'center', gap: '8px', padding: '13px' }}>
              {loading && <Loader2 size={18} style={{ animation: 'spin 1s linear infinite' }} />}
              {loading ? t('auth.processing') : t('auth.signIn')}
            </button>
          </form>
        ) : (
          <form onSubmit={handleSignupSubmit} style={{ display: 'flex', flexDirection: 'column', gap: '15px' }}>
            <input type="text" placeholder={t('auth.fullName')} value={fullName} onChange={e => setFullName(e.target.value)} style={{ padding: '12px 15px', borderRadius: '10px', border: '1px solid #d8e5da', fontSize: '15px', outline: 'none', transition: 'border-color 0.2s' }} onFocus={e => e.target.style.borderColor = '#15803d'} onBlur={e => e.target.style.borderColor = '#d8e5da'} />
            <input type="email" placeholder={t('auth.email')} value={email} onChange={e => setEmail(e.target.value)} style={{ padding: '12px 15px', borderRadius: '10px', border: '1px solid #d8e5da', fontSize: '15px', outline: 'none', transition: 'border-color 0.2s' }} onFocus={e => e.target.style.borderColor = '#15803d'} onBlur={e => e.target.style.borderColor = '#d8e5da'} />
            <input type="password" placeholder={t('auth.password')} value={password} onChange={e => setPassword(e.target.value)} style={{ padding: '12px 15px', borderRadius: '10px', border: '1px solid #d8e5da', fontSize: '15px', outline: 'none', transition: 'border-color 0.2s' }} onFocus={e => e.target.style.borderColor = '#15803d'} onBlur={e => e.target.style.borderColor = '#d8e5da'} />
            <input type="password" placeholder={t('auth.confirmPassword')} value={confirmPassword} onChange={e => setConfirmPassword(e.target.value)} style={{ padding: '12px 15px', borderRadius: '10px', border: '1px solid #d8e5da', fontSize: '15px', outline: 'none', transition: 'border-color 0.2s' }} onFocus={e => e.target.style.borderColor = '#15803d'} onBlur={e => e.target.style.borderColor = '#d8e5da'} />
            
            <p style={{ margin: 0, fontSize: '12px', color: '#718278' }}>{t('auth.passwordHint')}</p>

            <button type="submit" className="primary-btn" disabled={loading} style={{ marginTop: '5px', opacity: loading ? 0.7 : 1, display: 'flex', justifyContent: 'center', alignItems: 'center', gap: '8px', padding: '13px' }}>
              {loading && <Loader2 size={18} style={{ animation: 'spin 1s linear infinite' }} />}
              {loading ? t('auth.processing') : t('auth.signUp')}
            </button>
          </form>
        )}
        
        <div style={{ marginTop: '20px', textAlign: 'center' }}>
          <button onClick={switchMode} type="button" style={{ background: 'none', border: 'none', color: '#166534', cursor: 'pointer', textDecoration: 'underline', fontSize: '14px' }}>
            {isLogin ? t('auth.noAccount') : t('auth.hasAccount')}
          </button>
        </div>
      </div>
    </div>
  );
};

export default Auth;
