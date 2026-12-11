import React, { createContext, useState, useContext, useEffect } from 'react';
import { supabase } from '../lib/supabase';

const AuthContext = createContext();

export const DEMO_USER = {
  id: 'demo-farmer-001',
  email: 'ramesh.farmer@krishisetu.in',
  user_metadata: {
    full_name: 'Ramesh Patil'
  }
};

export const DEMO_PROFILE = {
  id: 'demo-farmer-001',
  full_name: 'Ramesh Patil',
  village: 'Baramati',
  district: 'Pune',
  state: 'Maharashtra',
  farm_size_acres: 5,
  soil_type: 'Medium Black',
  isDemo: true
};

export const AuthProvider = ({ children }) => {
  const [user, setUser] = useState(null);
  const [profile, setProfile] = useState(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    // 1. Check if demo session is saved in localStorage
    try {
      const savedUser = localStorage.getItem('krishisetu_demo_user');
      const savedProfile = localStorage.getItem('krishisetu_demo_profile');
      if (savedUser && savedProfile) {
        setUser(JSON.parse(savedUser));
        setProfile(JSON.parse(savedProfile));
        setLoading(false);
        return;
      }
    } catch (e) {
      console.warn("Error reading demo auth storage:", e);
    }

    // 2. Check active Supabase sessions
    supabase.auth.getSession().then(({ data: { session } }) => {
      setUser(session?.user ?? null);
      if (session?.user) {
        fetchProfile(session.user.id);
      } else {
        setLoading(false);
      }
    }).catch(err => {
      console.warn("Supabase connection offline or unreachable:", err);
      setLoading(false);
    });

    // 3. Listen for changes on auth state
    const { data: { subscription } } = supabase.auth.onAuthStateChange((_event, session) => {
      if (localStorage.getItem('krishisetu_demo_user')) return;
      setUser(session?.user ?? null);
      if (session?.user) {
        fetchProfile(session.user.id);
      } else {
        setProfile(null);
        setLoading(false);
      }
    });

    return () => subscription.unsubscribe();
  }, []);

  const fetchProfile = async (userId) => {
    if (!userId || userId === DEMO_USER.id) {
      try {
        const saved = localStorage.getItem('krishisetu_demo_profile');
        if (saved) {
          setProfile(JSON.parse(saved));
          setLoading(false);
          return;
        }
      } catch (e) {}
      setProfile(DEMO_PROFILE);
      setLoading(false);
      return;
    }

    try {
      const { data, error } = await supabase
        .from('farmer_profiles')
        .select('*')
        .eq('id', userId)
        .single();
      
      if (error && error.code !== 'PGRST116') {
        console.error('Error fetching profile:', error);
      }
      
      setProfile(data);
    } catch (err) {
      console.error('Error fetching profile:', err);
    } finally {
      setLoading(false);
    }
  };

  const loginAsDemo = (customProfile = null) => {
    const userToSet = DEMO_USER;
    const profileToSet = customProfile || DEMO_PROFILE;
    setUser(userToSet);
    setProfile(profileToSet);
    try {
      localStorage.setItem('krishisetu_demo_user', JSON.stringify(userToSet));
      localStorage.setItem('krishisetu_demo_profile', JSON.stringify(profileToSet));
    } catch (e) {
      console.warn("Storage error saving demo auth:", e);
    }
    setLoading(false);
  };

  const saveDemoProfile = (updatedProfile) => {
    const newProfile = { ...(profile || DEMO_PROFILE), ...updatedProfile };
    setProfile(newProfile);
    try {
      localStorage.setItem('krishisetu_demo_profile', JSON.stringify(newProfile));
    } catch (e) {
      console.warn("Storage error updating demo profile:", e);
    }
  };

  const login = async (email, password) => {
    // If user enters demo email or 'demo', allow instant demo login
    if (email.toLowerCase().includes('demo') || email.toLowerCase() === 'test@example.com') {
      loginAsDemo();
      return { user: DEMO_USER, session: { access_token: 'demo-token' } };
    }
    try {
      localStorage.removeItem('krishisetu_demo_user');
      localStorage.removeItem('krishisetu_demo_profile');
    } catch (e) {}

    const { data, error } = await supabase.auth.signInWithPassword({ email: email.trim(), password });
    if (error) throw error;
    if (data?.user) {
      setUser(data.user);
      await fetchProfile(data.user.id);
    }
    return data;
  };

  const signup = async (email, password, fullName) => {
    if (email.toLowerCase().includes('demo')) {
      loginAsDemo({ ...DEMO_PROFILE, full_name: fullName || 'Demo Farmer' });
      return { user: DEMO_USER, session: { access_token: 'demo-token' } };
    }
    try {
      localStorage.removeItem('krishisetu_demo_user');
      localStorage.removeItem('krishisetu_demo_profile');
    } catch (e) {}

    const { data, error } = await supabase.auth.signUp({
      email: email.trim(),
      password,
      options: {
        data: {
          full_name: (fullName || '').trim(),
        }
      }
    });
    if (error) throw error;
    if (data?.session && data?.user) {
      setUser(data.user);
      await fetchProfile(data.user.id);
    }
    return data;
  };

  const logout = async () => {
    try {
      localStorage.removeItem('krishisetu_demo_user');
      localStorage.removeItem('krishisetu_demo_profile');
    } catch (e) {}
    setUser(null);
    setProfile(null);
    try {
      await supabase.auth.signOut();
    } catch (err) {
      console.warn("Supabase signOut error:", err);
    }
  };

  return (
    <AuthContext.Provider value={{ user, profile, loading, login, signup, logout, fetchProfile, loginAsDemo, saveDemoProfile }}>
      {!loading && children}
    </AuthContext.Provider>
  );
};

export const useAuth = () => useContext(AuthContext);
