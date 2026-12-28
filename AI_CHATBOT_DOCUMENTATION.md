# FarmAI — Agricultural RAG Chatbot Documentation

## Overview
**FarmAI** provides multilingual agricultural advisory (**English, Hindi, Marathi**) grounded in a curated knowledge base (`src/data/agriKnowledgeBase.js`) and backed by the **Google Gemini API** (`supabase/functions/farm_ai_chat/index.ts`).

## Architecture
1. **Authentication & Farmer Context:** `FarmAI` requires a valid Supabase Auth JWT. `farm_ai_chat` loads `farmer_profiles`, active `farmer_crops`, latest `soil_records`, and the last 20 `ai_messages` under PostgreSQL RLS.
2. **Reviewed Knowledge Corpus (`21` Curated Documents):**
   - Covers 6 core domains: **Disease**, **Soil**, **Irrigation**, **Fertilizer**, **Pest IPM**, and **Weather / Spraying**, plus crop guides (`Tomato`, `Potato`, `Corn`, `Soybean`, `Onion`).
   - Sources: ICAR-IIHR, ICAR-CPRI, ICAR-IIMR, ICAR-IISS, ICAR-NCIPM, ICAR-DOGR, MPKV Rahuri, IMD GKMS, and CIBRC safety rules.
3. **Bilingual Retrieval (`src/services/ragService.js` + server fallback):**
   - Combines English + Marathi Devanagari phrase/keyword matching with token overlap and optional crop/topic hints.
   - Outputs top-3 ranked documents (`citations` + `isGrounded` boolean). Out-of-scope queries (e.g. crypto prices or unverified dosages) do not trigger false grounding.
4. **Gemini Grounding & Uncertainty Rules:**
   - Primary endpoint: `https://generativelanguage.googleapis.com/v1beta/models/{model}:generateContent` (`gemini-3.5-flash-lite` fallback chain, `GEMINI_API_KEY` secret).
   - Server enforces a `15s` request timeout; client enforces a `25s` timeout and maps missing keys, quotas (`429`), and timeouts to user-safe errors.
   - **Verified Citations in UI:** [`src/pages/FarmAI.jsx`](src/pages/FarmAI.jsx) displays `[KB-...]` citation pills underneath assistant messages.

## Evaluation Summary (108 Reviewed Questions)
Evaluated via `node tests/evaluate_chatbot.mjs` across `tests/chatbot_eval_dataset.json` (`54 EN` + `54 MR`, 18 questions per topic):
- **Retrieval Recall@1:** `87.96%` (`95/108`)
- **Retrieval Recall@3:** `100.00%` (`108/108` across all 6 topics)
- **Grounded Coverage Rate:** `98.15%` (`106/108`)
- **Out-of-Scope Rejection:** `3/3`
- **Live Gemini Comparison (`Q001 EN`, `Q028 MR`, `Q091 EN`):** RAG-prompted calls cited `[KB-DIS-01]`, `[KB-SOIL-01]`, and `[KB-WTH-01]` (`3/3`), whereas baseline cited `0/3`.
