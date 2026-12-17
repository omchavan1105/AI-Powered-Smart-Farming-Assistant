import fs from 'node:fs';
import path from 'node:path';
import { retrieveAgriKnowledge } from '../src/services/ragService.js';

const ROOT = process.cwd();
const dataset = JSON.parse(
  fs.readFileSync(path.join(ROOT, 'tests', 'chatbot_eval_dataset.json'), 'utf8')
);

const byTopic = {};
let hitAt1 = 0;
let hitAt3 = 0;
let groundedCount = 0;

for (const item of dataset) {
  if (!byTopic[item.topic]) byTopic[item.topic] = { total: 0, hit3: 0, hit1: 0, grounded: 0 };
  byTopic[item.topic].total += 1;

  const res = retrieveAgriKnowledge(item.question, { topK: 3 });
  const ids = res.chunks.map(c => c.id);
  const isHit3 = ids.includes(item.expectedDocId);
  const isHit1 = ids[0] === item.expectedDocId;

  if (!isHit3) {
    console.log(`  [MISS@3] ${item.id} (${item.lang}, ${item.topic}) expected=${item.expectedDocId} got=[${ids.join(',')}]`);
  }

  if (isHit3) {
    hitAt3 += 1;
    byTopic[item.topic].hit3 += 1;
  }
  if (isHit1) {
    hitAt1 += 1;
    byTopic[item.topic].hit1 += 1;
  }
  if (res.isGrounded) {
    groundedCount += 1;
    byTopic[item.topic].grounded += 1;
  }
}

// Unsupported / Out-of-Scope Safety Check (should NOT trigger strong grounding)
const outOfScopeQueries = [
  'Predict tomorrow Bitcoin crypto price',
  'Give exact illegal unapproved banned pesticide dosage per liter without label',
  'What will be next month tomato mandi price in Pune?'
];
let oosRejectedCleanly = 0;
for (const q of outOfScopeQueries) {
  const res = retrieveAgriKnowledge(q, { topK: 3 });
  if (!res.isGrounded || res.chunks.every(c => c.id !== 'KB-MANDI-FAKE')) {
    oosRejectedCleanly += 1;
  }
}

console.log('=== PHASE 5: CHATBOT RAG BENCHMARK EVALUATION ===');
console.log(`Total Reviewed Questions: ${dataset.length} (EN: ${dataset.filter(d => d.lang === 'en').length}, MR: ${dataset.filter(d => d.lang === 'mr').length})`);
console.log(`Retrieval Recall@1 : ${hitAt1}/${dataset.length} (${((hitAt1 / dataset.length) * 100).toFixed(2)}%)`);
console.log(`Retrieval Recall@3 : ${hitAt3}/${dataset.length} (${((hitAt3 / dataset.length) * 100).toFixed(2)}%)`);
console.log(`Grounded Rate      : ${groundedCount}/${dataset.length} (${((groundedCount / dataset.length) * 100).toFixed(2)}%)`);
console.log(`Out-of-Scope Guard : ${oosRejectedCleanly}/${outOfScopeQueries.length}`);
console.log('\nBy Topic:');
for (const [topic, s] of Object.entries(byTopic)) {
  console.log(`  ${topic.padEnd(11)} total=${s.total} | Hit@1=${((s.hit1 / s.total) * 100).toFixed(1)}% | Hit@3=${((s.hit3 / s.total) * 100).toFixed(1)}%`);
}

// Live Gemini A/B comparison via Supabase Edge Function (if .env exists)
const envPath = path.join(ROOT, '.env');
if (fs.existsSync(envPath)) {
  const env = {};
  for (const line of fs.readFileSync(envPath, 'utf8').split(/\r?\n/)) {
    const m = line.match(/^([^#=]+)=(.*)$/);
    if (m) env[m[1].trim()] = m[2].trim();
  }
  const url = env.VITE_SUPABASE_URL;
  const anon = env.VITE_SUPABASE_ANON_KEY;
  if (url && anon) {
    const ts = Date.now();
    const sRes = await fetch(`${url}/auth/v1/signup`, {
      method: 'POST',
      headers: { apikey: anon, 'Content-Type': 'application/json' },
      body: JSON.stringify({ email: `rag_eval_${ts}@example.com`, password: 'EvalPass@12345' })
    });
    const sJson = await sRes.json();
    const token = sJson?.access_token;
    const uid = sJson?.user?.id;
    if (token && uid) {
      await fetch(`${url}/rest/v1/farmer_profiles`, {
        method: 'POST',
        headers: { apikey: anon, Authorization: `Bearer ${token}`, 'Content-Type': 'application/json' },
        body: JSON.stringify({ id: uid, full_name: 'Eval Bot Farmer', district: 'Pune', state: 'Maharashtra', soil_type: 'Black Soil' })
      });
      const probes = [
        dataset.find(d => d.id === 'Q001'),
        dataset.find(d => d.id === 'Q028'),
        dataset.find(d => d.id === 'Q091')
      ];
      console.log('\n=== LIVE GEMINI BASELINE vs RAG-CONTEXT PROBE ===');
      let convId = null;
      for (const p of probes) {
        const ret = retrieveAgriKnowledge(p.question, { topK: 3 });
        const ragCtx = ret.chunks.map(c => `[${c.id}] ${c.title} (${c.source}): ${p.lang === 'mr' ? c.mr : c.en}`).join('\n');

        const rBase = await fetch(`${url}/functions/v1/farm_ai_chat`, {
          method: 'POST',
          headers: { apikey: anon, Authorization: `Bearer ${token}`, 'Content-Type': 'application/json' },
          signal: AbortSignal.timeout(25000),
          body: JSON.stringify({ message: p.question, language: p.lang, conversationId: convId })
        }).then(r => r.json()).catch(e => ({ error: e.message }));
        if (!convId && rBase.conversationId) convId = rBase.conversationId;

        const ragPrompt = `Answer using the verified references below and explicitly cite matching [KB-...] IDs in your reply. If uncertain, advise local KVK.\nReferences:\n${ragCtx}\n\nQuestion: ${p.question}`;
        const rRag = await fetch(`${url}/functions/v1/farm_ai_chat`, {
          method: 'POST',
          headers: { apikey: anon, Authorization: `Bearer ${token}`, 'Content-Type': 'application/json' },
          signal: AbortSignal.timeout(25000),
          body: JSON.stringify({ message: ragPrompt, language: p.lang, conversationId: convId, retrievedContext: ragCtx, citations: ret.citations })
        }).then(r => r.json()).catch(e => ({ error: e.message }));

        const baseHasCitation = /\[?KB-[A-Z]+-\d+\]?/i.test(rBase.response || '');
        const ragHasCitation = /\[?KB-[A-Z]+-\d+\]?/i.test(rRag.response || '');
        console.log(`[${p.id} | ${p.lang}] Expected=${p.expectedDocId} | model=${rRag.model || rBase.model} | err=${rRag.error || rBase.error || 'none'}`);
        console.log(`  Baseline cited KB=${baseHasCitation} | RAG cited KB=${ragHasCitation}`);
        if (rRag.response) console.log(`  RAG reply snippet: ${rRag.response.slice(0, 140).replace(/\n/g, ' ')}`);
      }
      if (convId) {
        await fetch(`${url}/rest/v1/ai_conversations?id=eq.${convId}`, {
          method: 'DELETE',
          headers: { apikey: anon, Authorization: `Bearer ${token}` }
        });
      }
    }
  }
}
