# Real Data Audit Report

## 1. Weather Module
- **File**: `src/services/weatherService.js`
- **Issue**: Contains `DEMO_CURRENT_WEATHER` and `DEMO_FORECAST`. If the Edge Function fails or the API key is missing, it silently returns this mock data to the UI with an `isDemo: true` flag.
- **Action Needed**: Remove demo weather data. Return an error state. UI must handle this and show "Live weather data unavailable."

## 2. Market / Mandi Prices
- **File**: `src/services/marketService.js`
- **Issue**: Contains a hardcoded array of `isDemo: true` fallback market data (7 baseline APMC snapshot items).
- **Action Needed**: Remove hardcoded market prices. Implement an Edge Function to fetch real data from a reliable API (like Agmarknet/Data.gov.in open API) and display "Live market data unavailable" on failure. 

## 3. Crop Intelligence
- **File**: `src/services/cropService.js`
- **Issue**: Implements a "Static catalog fallback for crop specifications". The knowledge is hardcoded strings.
- **Action Needed**: Design a structured data layer (in Supabase or dedicated knowledge JSON) that contains authoritative crop information (ICAR-based) and remove demo descriptions.

## 4. Disease Detection
- **File**: `src/services/diseaseService.js`
- **Issue**: While it connects to a real FastAPI microservice, it lacks confidence thresholding. It does gracefully fail but the UI doesn't enforce thresholding.
- **Action Needed**: Implement confidence thresholding. If confidence is below a reasonable threshold (e.g., 60%), return "Unable to confidently identify the disease. Please upload a clear image of the affected leaf." instead of a low-confidence prediction. 

## 5. FarmAI Assistant
- **File**: `src/services/aiService.js`
- **Issue**: Contains a hardcoded multilingual `AGRI_KNOWLEDGE_BASE` (English, Hindi, Marathi) as a fallback if the Supabase Edge Function is offline.
- **Action Needed**: Remove the localized mock knowledge base. Ensure that the AI responds based on actual farmer context (which is already partly implemented in the Edge Function). If unavailable, show "FarmAI is temporarily unavailable."

## 6. Yield Prediction
- **File**: `src/services/yieldService.js`
- **Issue**: Yield is calculated using an arbitrary deterministic formula (`expectedYieldKg = Math.round(farmSize * basePerAcre)`). 
- **Action Needed**: Since a real ML model does not exist yet, remove the fake calculation and return a clear status: "Yield prediction model is not yet available."

## 7. Smart Recommendations & Alerts
- **File**: `src/services/alertGenerator.js` (and others)
- **Issue**: Currently tied to demo weather data and mock yield predictions.
- **Action Needed**: Must only generate alerts based on REAL context (weather, soil, actual disease). Remove any static fallback recommendations.

## 8. Supabase & Error Handling
- **Issue**: Need to ensure all Edge Functions correctly return HTTP 400/500 errors so the client can present honest "Unavailable" messages instead of masking failures with fake data.
