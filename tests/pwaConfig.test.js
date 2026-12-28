import { describe, it } from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';

function readPngDimensions(filePath) {
  const buf = fs.readFileSync(filePath);
  // PNG header signature (8 bytes) + IHDR chunk length (4) + 'IHDR' (4) + width (4 BE) + height (4 BE)
  assert.equal(buf.subarray(0, 8).toString('hex'), '89504e470d0a1a0a', `${filePath} must be valid PNG`);
  return {
    width: buf.readUInt32BE(16),
    height: buf.readUInt32BE(20),
  };
}

describe('Removed Modules Verification (Crop Intelligence & Season Advisor)', () => {
  it('removes CropIntelligence and SeasonAdvisor pages, routes, and sidebar items', () => {
    assert.equal(fs.existsSync(path.resolve('src/pages/CropIntelligence.jsx')), false);
    assert.equal(fs.existsSync(path.resolve('src/pages/SeasonAdvisor.jsx')), false);

    const appSource = fs.readFileSync(path.resolve('src/App.jsx'), 'utf8');
    const sidebarSource = fs.readFileSync(path.resolve('src/components/Sidebar.jsx'), 'utf8');

    assert.equal(/CropIntelligence|crop-intelligence/i.test(appSource), false);
    assert.equal(/SeasonAdvisor|season-advisor/i.test(appSource), false);
    assert.equal(/CropIntelligence|crop-intelligence/i.test(sidebarSource), false);
    assert.equal(/SeasonAdvisor|season-advisor/i.test(sidebarSource), false);
  });

  it('keeps core farmer crops CRUD in cropService without legacy mock recommendations', () => {
    const cropSvc = fs.readFileSync(path.resolve('src/services/cropService.js'), 'utf8');
    assert.equal(/getFarmerCrops/.test(cropSvc), true);
    assert.equal(/addFarmerCrop/.test(cropSvc), true);
    assert.equal(/deleteFarmerCrop/.test(cropSvc), true);
    assert.equal(/getRecommendations|getCropDetails/.test(cropSvc), false);
  });
});

describe('PWA Manifest, Icons, and Service Worker Configuration', () => {
  it('has valid 192x192 and 512x512 standard and maskable PNG icons plus offline page', () => {
    assert.deepEqual(readPngDimensions(path.resolve('public/pwa-192x192.png')), { width: 192, height: 192 });
    assert.deepEqual(readPngDimensions(path.resolve('public/pwa-512x512.png')), { width: 512, height: 512 });
    assert.deepEqual(readPngDimensions(path.resolve('public/pwa-maskable-192x192.png')), { width: 192, height: 192 });
    assert.deepEqual(readPngDimensions(path.resolve('public/pwa-maskable-512x512.png')), { width: 512, height: 512 });
    assert.deepEqual(readPngDimensions(path.resolve('public/apple-touch-icon.png')), { width: 180, height: 180 });
    assert.equal(fs.existsSync(path.resolve('public/favicon.ico')), true);
    assert.equal(fs.existsSync(path.resolve('public/offline.html')), true);
  });

  it('configures AI Smart Farming Assistant manifest & NetworkOnly protections in sw.js', () => {
    const viteCfg = fs.readFileSync(path.resolve('vite.config.js'), 'utf8');
    assert.match(viteCfg, /name:\s*["']AI Smart Farming Assistant["']/);
    assert.match(viteCfg, /short_name:\s*["']Smart Farming["']/);
    assert.match(viteCfg, /display:\s*["']standalone["']/);
    assert.match(viteCfg, /start_url:\s*["']\/["']/);
    assert.match(viteCfg, /scope:\s*["']\/["']/);
    assert.match(viteCfg, /purpose:\s*["']maskable["']/);

    const swSrc = fs.readFileSync(path.resolve('src/sw.js'), 'utf8');
    assert.match(swSrc, /\.supabase\.co/);
    assert.match(swSrc, /NetworkOnly/);
    assert.match(swSrc, /offline\.html/);
    assert.match(swSrc, /api\.data\.gov\.in/);
    assert.match(swSrc, /api\.openweathermap\.org/);
    assert.match(swSrc, /generativelanguage\.googleapis\.com/);
  });
});
