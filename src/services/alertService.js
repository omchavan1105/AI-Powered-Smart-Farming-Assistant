import { supabase } from '../lib/supabase';
import { alertGenerator } from './alertGenerator';

export const alertService = {
  /**
   * Fetch all alerts for a farmer from Supabase database
   */
  getFarmerAlerts: async (farmerId) => {
    if (!farmerId) return [];
    if (farmerId === 'demo-farmer-001') {
      try {
        const stored = localStorage.getItem('krishisetu_demo_alerts');
        if (stored) return JSON.parse(stored);
      } catch (e) {}
      const defaultAlerts = [
        {
          id: 'demo-alert-1',
          farmer_id: 'demo-farmer-001',
          alert_type: 'weather',
          priority: 'High',
          message: 'Heavy rain predicted in Pune region tomorrow. Postpone any planned pesticide spray.',
          is_read: false,
          created_at: new Date(Date.now() - 3600000 * 3).toISOString()
        },
        {
          id: 'demo-alert-2',
          farmer_id: 'demo-farmer-001',
          alert_type: 'market',
          priority: 'Medium',
          message: 'Tomato prices at Pune APMC reached ₹4,500/quintal (+8% change). Favorable sell window.',
          is_read: false,
          created_at: new Date(Date.now() - 3600000 * 12).toISOString()
        }
      ];
      try { localStorage.setItem('krishisetu_demo_alerts', JSON.stringify(defaultAlerts)); } catch (e) {}
      return defaultAlerts;
    }

    try {
      const { data, error } = await supabase
        .from('alerts')
        .select('*')
        .eq('farmer_id', farmerId)
        .order('created_at', { ascending: false });

      if (error) throw error;
      return data || [];
    } catch (err) {
      console.error("Error fetching farmer alerts from DB:", err);
      return [];
    }
  },

  /**
   * Insert a new alert for a farmer
   */
  createAlert: async (alertData) => {
    if (alertData.farmerId === 'demo-farmer-001') {
      const newAlert = {
        id: 'demo-alert-' + Date.now(),
        farmer_id: 'demo-farmer-001',
        alert_type: alertData.alertType || alertData.alert_type || 'general',
        priority: alertData.priority || 'Medium',
        message: alertData.message,
        is_read: false,
        created_at: new Date().toISOString()
      };
      try {
        const existing = JSON.parse(localStorage.getItem('krishisetu_demo_alerts') || '[]');
        existing.unshift(newAlert);
        localStorage.setItem('krishisetu_demo_alerts', JSON.stringify(existing));
      } catch (e) {}
      return newAlert;
    }

    const { data, error } = await supabase
      .from('alerts')
      .insert({
        farmer_id: alertData.farmerId,
        alert_type: alertData.alertType || alertData.alert_type || 'general',
        priority: alertData.priority || 'Medium',
        message: alertData.message,
        is_read: false
      })
      .select()
      .single();

    if (error) throw error;
    return data;
  },

  /**
   * Mark an alert as read
   */
  markAlertRead: async (alertId) => {
    if (alertId && alertId.startsWith('demo-alert-')) {
      try {
        const existing = JSON.parse(localStorage.getItem('krishisetu_demo_alerts') || '[]');
        const updated = existing.map(a => a.id === alertId ? { ...a, is_read: true } : a);
        localStorage.setItem('krishisetu_demo_alerts', JSON.stringify(updated));
        return updated.find(a => a.id === alertId);
      } catch (e) {}
      return { id: alertId, is_read: true };
    }

    const { data, error } = await supabase
      .from('alerts')
      .update({ is_read: true })
      .eq('id', alertId)
      .select()
      .single();

    if (error) throw error;
    return data;
  },

  /**
   * Generates dynamic actionable alerts from active weather, market, soil, and disease conditions
   */
  generateLiveAlerts: ({ weatherData, marketData, soilData, diseaseData, cropName }) => {
    const weatherAlerts = alertGenerator.fromWeather(weatherData);
    const diseaseAlerts = alertGenerator.fromDiseaseDetection(diseaseData, cropName);
    const marketAlerts = alertGenerator.fromMarketPrices(marketData);
    const soilAlerts = alertGenerator.fromSoilRecord(soilData);

    return [...diseaseAlerts, ...weatherAlerts, ...marketAlerts, ...soilAlerts];
  }
};
