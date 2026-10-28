import { supabase } from '../lib/supabase';
import { generateSoilRecommendation, calculateSoilHealthScore } from './soilRecommendationEngine';

export const soilService = {
  saveSoilRecord: async (recordData) => {
    if (recordData.farmerId === 'demo-farmer-001') {
      const demoRecord = {
        id: 'demo-soil-' + Date.now(),
        farmer_id: 'demo-farmer-001',
        ph_level: parseFloat(recordData.ph),
        nitrogen: parseFloat(recordData.nitrogen),
        phosphorus: parseFloat(recordData.phosphorus),
        potassium: parseFloat(recordData.potassium),
        moisture_level: parseFloat(recordData.moisture),
        tested_at: new Date().toISOString()
      };
      try {
        localStorage.setItem('krishisetu_demo_soil', JSON.stringify(demoRecord));
        const history = JSON.parse(localStorage.getItem('krishisetu_demo_soil_history') || '[]');
        history.unshift(demoRecord);
        localStorage.setItem('krishisetu_demo_soil_history', JSON.stringify(history));
      } catch (e) {}
      return demoRecord;
    }

    const { data, error } = await supabase
      .from('soil_records')
      .insert({
        farmer_id: recordData.farmerId,
        ph_level: parseFloat(recordData.ph),
        nitrogen: parseFloat(recordData.nitrogen),
        phosphorus: parseFloat(recordData.phosphorus),
        potassium: parseFloat(recordData.potassium),
        moisture_level: parseFloat(recordData.moisture)
      })
      .select()
      .single();

    if (error) throw error;
    return data;
  },

  getLatestSoilRecord: async (farmerId) => {
    if (!farmerId) return null;
    if (farmerId === 'demo-farmer-001') {
      try {
        const stored = localStorage.getItem('krishisetu_demo_soil');
        if (stored) return JSON.parse(stored);
      } catch (e) {}
      return {
        id: 'demo-soil-1',
        farmer_id: 'demo-farmer-001',
        ph_level: 6.8,
        nitrogen: 140,
        phosphorus: 28,
        potassium: 195,
        moisture_level: 42,
        tested_at: new Date().toISOString()
      };
    }

    try {
      const { data, error } = await supabase
        .from('soil_records')
        .select('*')
        .eq('farmer_id', farmerId)
        .order('tested_at', { ascending: false })
        .limit(1)
        .single();

      if (error && error.code !== 'PGRST116') {
        console.error("Error fetching latest soil record:", error);
      }
      return data || null;
    } catch (err) {
      return null;
    }
  },

  getSoilHistory: async (farmerId) => {
    if (!farmerId) return [];
    if (farmerId === 'demo-farmer-001') {
      try {
        const history = localStorage.getItem('krishisetu_demo_soil_history');
        if (history) return JSON.parse(history);
      } catch (e) {}
      const latest = await soilService.getLatestSoilRecord(farmerId);
      return latest ? [latest] : [];
    }

    try {
      const { data, error } = await supabase
        .from('soil_records')
        .select('*')
        .eq('farmer_id', farmerId)
        .order('tested_at', { ascending: false });

      if (error) throw error;
      return data || [];
    } catch (err) {
      console.error("Error fetching soil history:", err);
      return [];
    }
  },

  /**
   * Evaluates soil data and generates ICAR-compliant recommendations
   */
  getSoilRecommendation: (soilData, cropName = 'General Crop') => {
    return generateSoilRecommendation(soilData, cropName);
  },

  /**
   * Computes health score from raw parameters
   */
  getHealthScore: (ph, nitrogen, phosphorus, potassium, moisture) => {
    return calculateSoilHealthScore(ph, nitrogen, phosphorus, potassium, moisture);
  }
};
