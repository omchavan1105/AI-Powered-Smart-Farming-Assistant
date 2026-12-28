import { supabase } from '../lib/supabase';

export const cropService = {
  // Farmer Crops CRUD (Supabase database with Demo/Offline fallback)
  getFarmerCrops: async (farmerId) => {
    if (!farmerId) return [];
    if (farmerId === 'demo-farmer-001') {
      try {
        const stored = localStorage.getItem('krishisetu_demo_crops');
        if (stored) return JSON.parse(stored);
      } catch (e) {}
      const defaultCrops = [
        { id: 'demo-crop-1', farmer_id: 'demo-farmer-001', crop_name: 'Soybean', season: 'Kharif', sowing_date: '2026-06-15', expected_harvest_date: '2026-10-15', status: 'active' },
        { id: 'demo-crop-2', farmer_id: 'demo-farmer-001', crop_name: 'Tomato', season: 'Rabi', sowing_date: '2026-09-01', expected_harvest_date: '2026-12-20', status: 'active' }
      ];
      try { localStorage.setItem('krishisetu_demo_crops', JSON.stringify(defaultCrops)); } catch (e) {}
      return defaultCrops;
    }

    try {
      const { data, error } = await supabase
        .from('farmer_crops')
        .select('*')
        .eq('farmer_id', farmerId)
        .order('created_at', { ascending: false });
      
      if (error) {
        console.error("Error fetching farmer crops:", error);
        return [];
      }
      return data || [];
    } catch (e) {
      console.warn("DB offline fetching crops:", e);
      return [];
    }
  },

  addFarmerCrop: async (cropData) => {
    if (cropData.farmerId === 'demo-farmer-001') {
      const newCrop = {
        id: 'demo-crop-' + Date.now(),
        farmer_id: 'demo-farmer-001',
        crop_name: cropData.cropName,
        season: cropData.season,
        sowing_date: cropData.sowingDate || null,
        expected_harvest_date: cropData.expectedHarvestDate || null,
        status: cropData.status || 'active',
        created_at: new Date().toISOString()
      };
      try {
        const existing = JSON.parse(localStorage.getItem('krishisetu_demo_crops') || '[]');
        existing.unshift(newCrop);
        localStorage.setItem('krishisetu_demo_crops', JSON.stringify(existing));
      } catch (e) {}
      return newCrop;
    }

    const { data, error } = await supabase
      .from('farmer_crops')
      .insert({
        farmer_id: cropData.farmerId,
        crop_name: cropData.cropName,
        season: cropData.season,
        sowing_date: cropData.sowingDate || null,
        expected_harvest_date: cropData.expectedHarvestDate || null,
        status: cropData.status || 'active'
      })
      .select()
      .single();

    if (error) throw error;
    return data;
  },

  updateFarmerCrop: async (cropId, updates) => {
    if (cropId.startsWith('demo-crop-')) {
      try {
        const existing = JSON.parse(localStorage.getItem('krishisetu_demo_crops') || '[]');
        const updated = existing.map(c => c.id === cropId ? { ...c, ...updates } : c);
        localStorage.setItem('krishisetu_demo_crops', JSON.stringify(updated));
        return updated.find(c => c.id === cropId);
      } catch (e) {}
    }

    const { data, error } = await supabase
      .from('farmer_crops')
      .update(updates)
      .eq('id', cropId)
      .select()
      .single();

    if (error) throw error;
    return data;
  },

  deleteFarmerCrop: async (cropId) => {
    if (cropId.startsWith('demo-crop-')) {
      try {
        const existing = JSON.parse(localStorage.getItem('krishisetu_demo_crops') || '[]');
        const filtered = existing.filter(c => c.id !== cropId);
        localStorage.setItem('krishisetu_demo_crops', JSON.stringify(filtered));
      } catch (e) {}
      return true;
    }

    const { error } = await supabase
      .from('farmer_crops')
      .delete()
      .eq('id', cropId);

    if (error) throw error;
    return true;
  }
};
