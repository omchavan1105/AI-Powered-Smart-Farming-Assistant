# KrishiSetu — AI-Powered Smart Farming Assistant
> **Diploma IT Final Year Engineering Project**  
> An integrated, multi-lingual agricultural intelligence platform connecting Indian farmers to real-time agronomic insights, computer-vision disease diagnosis, mandi market intelligence, and soil health management.

---

## 📑 Table of Contents
1. [Project Overview](#1-project-overview)
2. [Key Features](#2-key-features)
3. [System Architecture](#3-system-architecture)
4. [Technology Stack](#4-technology-stack)
5. [Prerequisites & Installation](#5-prerequisites--installation)
6. [Environment Variables](#6-environment-variables)
7. [Running the Application](#7-running-the-application)
8. [AI Microservice & Model Pipeline](#8-ai-microservice--model-pipeline)
9. [Database & Security (RLS)](#9-database--security-rls)
10. [Automated Testing Suite](#10-automated-testing-suite)
11. [Deployment Guide](#11-deployment-guide)
12. [Project Boundaries & MVP Limitations](#12-project-boundaries--mvp-limitations)

---

## 1. Project Overview
**KrishiSetu** bridges the gap between agricultural technology and ground reality for Indian farmers. The application is built in 3 native languages (**English, हिंदी, मराठी**) and brings together:
* Automated leaf disease detection using computer-vision ML models.
* Real-time weather integration with tailored spraying and irrigation agro-advisories.
* APMC Mandi commodity rates with data-driven Sell vs. Hold indications.
* ICAR-standard soil health testing and tailored fertilizer dosage calculators.
* Verified Central & State government agricultural welfare schemes.
* Multi-stream intelligent alert feeds and contextual AI chatbot copilot.

---

## 2. Key Features

| Module | Core Functionality |
|---|---|
| **🌾 Dashboard & Farm Copilot** | Daily priority guidance (*"What should I do today?"*), transparent Farm Health Score, 7-day action plan, and telemetry badges. |
| **🔍 Disease Detection** | Upload plant leaf photos for MobileNetV2 deep-learning classification, 60% confidence thresholding, longitudinal progress tracking, and cost-tiered treatments. |
| **🚜 My Farm** | Manage acreage, soil type, irrigation setup, village location, and active crop cycles. |
| **🌤️ Weather & Impact** | Live weather and forecast via Supabase Edge Function (`weather_api` → OpenWeatherMap) with deterministic spraying/irrigation advisories. |
| **📈 Mandi Market Prices** | Live AGMARKNET (`data.gov.in`) integration via `mandi_prices` Edge Function (`DATA_GOV_IN_API_KEY`) with Crop/State/District/Market/Date filters and transparent Cached DB (`market_prices`) fallback. |
| **🧪 Soil Health Analysis** | NPK, pH, and moisture evaluation with ICAR 0–100 benchmark scoring, fertilizer recommendations, and irrigation alerts. |
| **📄 7/12 OCR & Land Valuation** | Upload 7/12 (सातबारा उतारा) photo/PDF for multimodal OCR extraction, Ha/Acre/Guntha valuation, and AES-256-GCM encrypted vault storage. |
| **🔐 AES-256-GCM Security** | Client-side Web Crypto AES-256-GCM + PBKDF2-SHA256 encryption protecting sensitive 7/12 PII alongside Supabase Auth JWTs and PostgreSQL RLS. |
| **🤖 FarmAI Assistant** | Multilingual agricultural RAG chat & Web Speech voice assistant backed by Gemini (`farm_ai_chat`) with ICAR/MPKV source citations and history. |
| **🏛️ Government Schemes** | Filterable directory of PM-KISAN, PMFBY, KCC, SMAM, and state welfare schemes with verified `.gov.in` portal links. |
| **📊 Yield & Profit Estimator** | Rule-based ICAR crop yield, production cost, and net profit calculator based on acreage, crop variety, and growth stage. |
| **🔔 Smart Alert Center** | Multi-stream notifications for weather extremes, disease diagnoses, soil deficits, and market movements, plus 1-tap WhatsApp sharing. |
| **📱 PWA & Multilingual Engine** | Offline Service Worker caching (`vite-plugin-pwa`), offline status banner, and full UI/advisory support in English, Hindi, and Marathi. |

---

## 3. System Architecture

```mermaid
graph TD
    Client[React + Vite Frontend\nTailored CSS + Lucide Icons]
    
    subgraph Supabase Cloud
        Auth[Supabase Auth\nJWT Session Management]
        DB[(PostgreSQL Database\nRow Level Security Enabled)]
        Edge1[Edge Function:\nweather_api]
        Edge2[Edge Function:\nfarm_ai_chat]
    end

    subgraph AI/ML Microservice
        FastAPI[Python FastAPI Engine\nUvicorn Server :8000]
        Preprocessor[Image Preprocessor\n224x224 RGB Normalizer]
        Model[MobileNetV2 Model\ndisease_model.h5]
        Advisory[Agronomic Advisory Engine\nMultilingual EN/HI/MR]
    end

    subgraph External APIs
        WeatherAPI[OpenWeatherMap API]
        MandiData[Supabase market_prices / Baseline APMC]
    end

    Client -->|Auth & Database CRUD| DB
    Client -->|Authentication| Auth
    Client -->|Leaf Images| FastAPI
    FastAPI --> Preprocessor --> Model --> Advisory --> FastAPI
    Client -->|Invoke Functions| Edge1 & Edge2
    Edge1 --> WeatherAPI
    DB --> MandiData
```

---

## 4. Technology Stack

* **Frontend:** React 18, Vite 5, `vite-plugin-pwa`, React Router v7, Lucide Icons, Web Speech API, Context API (`LanguageContext`, `AuthContext`).
* **Styling:** Custom Vanilla CSS Design System (`src/styles.css`) + reusable UI component library (`src/components/ui/`) with mobile-first responsive layout.
* **Backend & Database:** Supabase (PostgreSQL 15, Supabase Auth, Row-Level Security, Deno Edge Functions).
* **AI / ML Microservice:** Python 3.11, FastAPI, Uvicorn, TensorFlow (MobileNetV2), Scikit-learn (fallback), NumPy, Pillow, Joblib.
* **External Integrations:** OpenWeatherMap (via Supabase `weather_api` Edge Function), Google Gemini (`gemini-3.8-flash` via Supabase `farm_ai_chat` Edge Function), WhatsApp deep-linking, Official Indian Government Welfare Portals.

---

## 5. Prerequisites & Installation

### Requirements
* **Node.js**: v18.0.0 or higher (`npm` v9+)
* **Python**: v3.10 or v3.11 (`pip` installed)
* **Git**

### Clone Repository
```bash
git clone https://github.com/omchavan1105/AI-Powered-Smart-Farming-Assistant.git
cd AI-Powered-Smart-Farming-Assistant
```

### Install Frontend Dependencies
```bash
npm install
```

### Install AI Service Dependencies
```bash
cd ai-service
pip install -r requirements.txt
cd ..
```

---

## 6. Environment Variables

Create `.env` in the root directory (refer to `.env.example`):
```env
# Frontend Client Configuration
VITE_SUPABASE_URL=https://rbuunemjpktcggobyyit.supabase.co
VITE_SUPABASE_ANON_KEY=sb_publishable_8BeTse6fclu0WEnt6T_zkA_W-2VMHDQ
VITE_AI_SERVICE_URL=http://localhost:8000

# Edge Function Secrets (Set on Supabase Dashboard / CLI)
# OPENWEATHER_API_KEY=your_openweather_key
# GEMINI_API_KEY=your_gemini_api_key
```

---

## 7. Running the Application

### 1. Start AI Microservice (Terminal 1)
```bash
cd ai-service
python main.py
# Running on http://localhost:8000 (Swagger docs at http://localhost:8000/docs)
```

### 2. Start Frontend Dev Server (Terminal 2)
```bash
npm run dev
# Running on http://localhost:5173
```

---

## 8. AI Microservice & Model Pipeline

The disease detection engine trains on the **PlantVillage Benchmark Dataset** covering 9 canonical classes:
1. `Tomato___Early_Blight` (*Alternaria solani*)
2. `Tomato___Late_Blight` (*Phytophthora infestans*)
3. `Tomato___Bacterial_Spot` (*Xanthomonas campestris*)
4. `Tomato___Healthy`
5. `Potato___Early_Blight` (*Alternaria solani*)
6. `Potato___Late_Blight` (*Phytophthora infestans*)
7. `Potato___Healthy`
8. `Corn___Common_Rust` (*Puccinia sorghi*)
9. `Corn___Healthy`

### Model Architecture & Evaluation Artifacts
* **Primary Model (`ai-service/models/disease_model.h5`)**: 9.63 MB (`v2.1.0-mobilenetv2`) TensorFlow MobileNetV2 transfer-learning classifier (ImageNet backbone + BatchNorm + GlobalAveragePooling2D + Dense classification head) with `CONFIDENCE_THRESHOLD = 0.60`, `MARGIN_THRESHOLD = 0.15`, and blank/dark visual quality checks for unknown-image protection, plus **AI Crop Detective** symptom-weather-RAG differential verification.
* **Fallback Model (`ai-service/models/saved_model.joblib`)**: 28-feature Calibrated ExtraTrees pipeline loaded only if TensorFlow is unavailable.
* **Evaluation Records (`v2.1.0-mobilenetv2`, Evaluated 2026-12-22)**:
  * [`ai-service/MODEL_EVALUATION.md`](ai-service/MODEL_EVALUATION.md) & [`ai-service/training_results.json`](ai-service/training_results.json): Evaluated on **1,668 independent held-out test images** from **11,119** deduplicated PlantVillage images (70/15/15 split; 14 duplicates excluded): **97.48%** test accuracy, **97.54%** weighted precision, **97.47%** weighted F1-score, **96.86%** macro F1-score, `100.00%` `Potato___Healthy` recall, and `86.67%` `Tomato___Early_Blight` recall.
  * Local checkpoint backups preserved as `disease_model_v1_backup.h5` & `disease_model_v2_backup.h5`.
  * Re-run `python ai-service/train.py` with the PlantVillage dataset under `ai-service/datasets/plantvillage` to retrain or regenerate metrics.

---

## 📖 Additional Documentation
* [`REAL_DATA_AUDIT.md`](REAL_DATA_AUDIT.md) — Live vs. Cached DB vs. Rule-Based vs. Unavailable provenance audit.
* [`AI_CHATBOT_DOCUMENTATION.md`](AI_CHATBOT_DOCUMENTATION.md) — FarmAI RAG knowledge base, retrieval engine, and 108-question EN/MR evaluation.
* [`SUPABASE_GEMINI_SETUP.md`](SUPABASE_GEMINI_SETUP.md) — Gemini API & Supabase Edge Function secret deployment steps.
* [`API_CONFIGURATION.md`](API_CONFIGURATION.md) — Complete environment variables, secrets, and endpoint map.

---

## 9. Database & Security (RLS)

All user-specific tables enforce strict **Row Level Security (RLS)**:
* `farmer_profiles`: Users can only view, insert, and update their own profile (`auth.uid() = id`).
* `farmer_crops`: Farmers can only manage their own crops (`auth.uid() = farmer_id`).
* `soil_records`: Private soil test records per farmer (`auth.uid() = farmer_id`).
* `disease_detections`: Private diagnosis history per farmer (`auth.uid() = farmer_id`).
* `ai_conversations` & `ai_messages`: Isolated chat history per user.
* `alerts` & `yield_predictions`: Farmer-isolated notifications and calculations.

---

## 10. Automated Testing Suite

### 1. Run AI Microservice Test Suite
```bash
pytest ai-service/tests/ -v
```
* Runs 18 tests across `ai-service/tests/test_api.py` and `ai-service/tests/test_inference.py`: `/health` (`model_version`), valid leaf predictions, multilingual outputs (EN/HI/MR), empty/unsupported/corrupt/`>10MB` file rejection, dark/blank unknown-image handling, low-confidence handling, and risk scoring.

### 2. Run Automated Frontend & RAG/Detective Tests
```bash
npm test
node tests/evaluate_chatbot.mjs
```
* Runs `20` unit/integration tests (`tests/*.test.js`) covering AES-256-GCM encryption/tamper detection, 7/12 land area/valuation, Farm Copilot, Farm Health Score, 7-Day Action Plan, Fusion Advisory, RAG retrieval, AI Crop Detective safety guards, AGMARKNET/Cached Market provenance, and Treatment Keys.
* Evaluates **108 reviewed English/Marathi agricultural questions** (`tests/chatbot_eval_dataset.json`): achieved **100.0% Recall@3** (`108/108`) and **87.96% Recall@1** (`95/108`) across Disease, Soil, Irrigation, Fertilizer, Pest, and Weather.

### 3. Run Production Frontend Build Test
```bash
npm run build
```

---

## 11. Deployment Guide

### Frontend Deployment (Vercel)
1. Link your GitHub repository to Vercel.
2. Build Command: `npm run build`
3. Output Directory: `dist`
4. Environment Variables: Add `VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY`, `VITE_AI_SERVICE_URL`.
5. SPA Routing: Handled automatically via [`vercel.json`](vercel.json).

### AI Microservice Deployment (Render / Railway / Docker)
* **Dockerfile**: Provided in [`ai-service/Dockerfile`](ai-service/Dockerfile).
* **Procfile**: Provided in [`ai-service/Procfile`](ai-service/Procfile).
* Set Port to `8000` or `$PORT`.

---

## 12. Project Boundaries & MVP Limitations
* **Weather**: Live OpenWeatherMap integration via Supabase Edge Function `weather_api` (`OPENWEATHER_API_KEY` verified active in Supabase Secrets); surfaces an honest error/retry UI if unreachable.
* **Market Prices**: Integrates official AGMARKNET daily mandi prices (`api.data.gov.in` resource `9ef84268-d588-465a-a308-a864a43d0070`) via Supabase Edge Function `mandi_prices` when `DATA_GOV_IN_API_KEY` is configured in Supabase Secrets; falls back cleanly to cached Supabase `market_prices` records (`Cached Historical DB`) or explicit `"Data Currently Unavailable"` — never presenting cached/historical prices as live.
* **Yield & Cost Estimator**: Uses deterministic regional ICAR benchmark averages ($\text{Acreage} \times \text{BenchmarkYield} \times \text{Rate}$) rather than a trained ML regression model.
* **FarmAI & 7/12 OCR**: Verified live via Supabase Edge Functions `farm_ai_chat` and `satbara_ocr` using `GEMINI_API_KEY` (`gemini-3.5-flash-lite`); requires an authenticated user session.
* **AES-256-GCM Vault Key Management**: Client-side Web Crypto PBKDF2-SHA256 (`100,000` iterations) + AES-256-GCM protects `survey_gat_no`, `khata_no`, and `owner_name`. Passphrases are never stored on servers; losing the passphrase makes encrypted PII unrecoverable.
* **Valuation Scope**: Official Maharashtra IGR Ready Reckoner scraping is not integrated; users either supply their local ₹/Acre Ready Reckoner rate or view an explicitly labeled approximate benchmark range.

---

## 👥 Development Team
* **Ayush**: Frontend / UI & Localization (Member 1)
* **Jay**: Backend / Database / Auth / Supabase (Member 2)
* **Om**: AI / ML / Computer Vision / Python FastAPI (Member 3)
* **Tejas**: External APIs / Integration / Testing / Deployment (Member 4)
