# Supabase Edge Functions Audit & FarmAI Gemini Restoration Report

**Supabase Project Ref:** `rbuunemjpktcggobyyit`  
**Audit & Verification Date:** 2026-12-18  
**Build & Test Verification:** `npm run test` (`24/24` passing) & `npm run build` (Vite + PWA built cleanly)

---

## 1. Edge Functions Audit Summary Table

> **Slug Note:** The deployed function slugs on `rbuunemjpktcggobyyit` are `farm_ai_chat`, `satbara_ocr` (not `satabara_ocr`), and `weather_api` (not `weather-api`; `/functions/v1/weather-api` returns HTTP `404`).

| Function | Local Status | Remote Deployment | Secrets | Runtime Status | Frontend Integration |
|---|---|---|---|---|---|
| `farm_ai_chat` | Exists at `supabase/functions/farm_ai_chat/index.ts`; restored to **Google Gemini API** (`v1beta generateContent`, zero OpenAI dependency) | Deployed & `ACTIVE` (`version: 21`, `verify_jwt: true`); matches local code | `GEMINI_API_KEY` configured & verified live (optional `GEMINI_MODEL`, default `gemini-3.5-flash-lite`) | **Working Live** — `401` on anon key; `200` real Gemini responses verified across EN, MR, HI, follow-up turns, general Q&A, farmer context, and `ai_messages` persistence | Connected via `src/services/aiService.js`, `src/services/aiErrorHelper.js`, and `src/pages/FarmAI.jsx` |
| `satbara_ocr` | Exists at `supabase/functions/satbara_ocr/index.ts` (untouched) | Deployed & `ACTIVE` (`version: 1`, `verify_jwt: true`); matches local code | `GEMINI_API_KEY` configured & verified live | **Working Live** — `401` on anon request; `200` on authenticated PNG non-7/12 guard (`gemini-3.5-flash-lite`); rejects invalid MIME cleanly | Connected via `src/services/landService.js` and `src/pages/LandRecords.jsx` |
| `weather_api` | Exists at `supabase/functions/weather_api/index.ts` (untouched) | Deployed & `ACTIVE` (`version: 11`, `verify_jwt: true`); matches local code | `OPENWEATHER_API_KEY` configured & verified live | **Working Live** — `200` live current weather (`Pune, IN`) & multi-day forecast; `400 {"error":"city not found"}` on invalid city | Connected via `src/services/weatherService.js` and `src/pages/Weather.jsx` |

---

## 2. Architecture & Root Cause Findings

### Why `farm_ai_chat` Was Failing Initially
- Deployed `farm_ai_chat` `v19` was missing line 1 (`import { serve } from "https://deno.land/std@0.168.0/http/server.ts"`), crashing every invocation with `HTTP 500 WORKER_ERROR` (`ReferenceError: serve is not defined`).
- The previous prompt forced overly narrow RAG-only refusals on general questions, and `aiService.js` swallowed non-2xx JSON error bodies (`error.context.json()`) behind generic messages.

### Final Google Gemini Architecture (`farm_ai_chat` v21)
- **Provider & Endpoint:** Official Google Gemini `v1beta` `generateContent` (`https://generativelanguage.googleapis.com/v1beta/models/{model}:generateContent` with `x-goog-api-key` header).
- **Model Strategy:** Configurable via optional `GEMINI_MODEL` secret; defaults to `gemini-3.5-flash-lite` (verified live) with ordered fallback `gemini-3.1-flash-lite` → `gemini-flash-lite-latest` → `gemini-3.6-flash` → `gemini-3.8-flash`.
- **Secrets:** Uses ONLY `GEMINI_API_KEY` from Supabase Edge Function Secrets (`Deno.env.get("GEMINI_API_KEY")`). Zero `OPENAI_API_KEY` dependency and zero API keys in `.env.local` or Vite `VITE_*` variables.
- **Auth, Context & Persistence:** Enforces caller JWT via `supabaseClient.auth.getUser()`, verifies/creates `ai_conversations` under farmer RLS, loads `farmer_profiles`, active `farmer_crops`, latest `soil_records`, and last 20 `ai_messages`, builds alternating Gemini `user`/`model` turns (`buildGeminiContents`), and persists both user and assistant messages in `ai_messages`.
- **Multilingual & Scope:** Supports English (`en`), Marathi (`mr`), and Hindi (`hi`), answering both agricultural questions (with farmer context & `[KB-...]` references when relevant) and general questions naturally, including multi-turn follow-ups.

---

## 3. Files Modified / Created

- `supabase/functions/farm_ai_chat/index.ts` — Restored Google Gemini `v1beta` `generateContent` integration, alternating turn builder, multilingual general + agricultural prompt, and structured error codes (`400`, `401`, `503`, `429`, `502`, `504`).
- `src/services/aiErrorHelper.js` (created) & `src/services/aiService.js` — Parses Edge Function JSON error bodies and formats clear Gemini/auth/quota/timeout error messages without OpenAI references.
- `src/pages/FarmAI.jsx` — Displays error responses visibly (`isError: true`) without auto-speaking them.
- `SUPABASE_OPENAI_SETUP.md` — Updated documentation for Gemini + OpenWeather Edge Function configuration.
- `tests/aiService.test.js` (created) — Unit tests for `formatSafeChatError` Gemini/auth/quota/timeout cases.

*(No database schema or RLS migrations were required; `satbara_ocr` and `weather_api` were left untouched.)*

---

## 4. Live Verification Results

Verified live against `https://rbuunemjpktcggobyyit.supabase.co/functions/v1/` after deploying `farm_ai_chat` (`v21`):

1. **Auth / JWT Guard:** `farm_ai_chat` with anon key only → `HTTP 401 UNAUTHORIZED`.
2. **English Agricultural + Profile Context (`en`):** `HTTP 200`, `model: gemini-3.5-flash-lite` — tailored advice referencing farmer's `Baramati`, `Medium Black soil`, `Drip`, and active `Rabi Onion` crop.
3. **Follow-up Continuity (`en`):** `HTTP 200`, `model: gemini-3.5-flash-lite` — accurately answered follow-up referencing thrips from turn 1 and `4.5-acre farm`.
4. **General Non-Agricultural Q&A (`en`):** `HTTP 200`, `model: gemini-3.5-flash-lite` — explained Rayleigh scattering naturally without forcing farm context.
5. **Marathi (`mr`):** `HTTP 200`, `model: gemini-3.5-flash-lite` — natural Marathi response on tomato blight.
6. **Hindi (`hi`):** `HTTP 200`, `model: gemini-3.5-flash-lite` — natural Hindi response on wheat sowing & soil prep.
7. **Conversation Persistence:** Queried `ai_messages` for the 3-turn English conversation → `6` messages persisted under farmer RLS.
8. **Other Edge Functions:** `satbara_ocr` (`v1`, `HTTP 200`, `model: gemini-3.5-flash-lite`) and `weather_api` (`v11`, `HTTP 200`, `Pune, IN`) both verified functional.
9. **Local Tests & Build:** `npm run test` (`24/24` passing) and `npm run build` passed.

---

## 5. Remaining Notes / Issues

- **Quick Demo Mode:** Users logged in via Quick Demo (`demo-farmer-001`) do not have a real Supabase Auth JWT and are intentionally prompted to sign in with an email account to use cloud Gemini features (`FarmAI` and `7/12 OCR`).
- **Gemini Model Lifecycle:** `gemini-3.5-flash-lite` is verified live today; if Google deprecates a preview tag in the future, set `GEMINI_MODEL` in Supabase Edge Function Secrets without needing code changes.
