import { AGRI_KNOWLEDGE_BASE } from '../data/agriKnowledgeBase.js';

const STOPWORDS = new Set([
  'the', 'is', 'in', 'at', 'of', 'for', 'to', 'and', 'or', 'on', 'with', 'how', 'what', 'which',
  'can', 'do', 'my', 'i', 'should', 'when', 'why', 'please', 'tell', 'me', 'about', 'from', 'a', 'an',
  'काय', 'कसे', 'माझ्या', 'साठी', 'आहे', 'करावे', 'सांगा', 'आणि', 'किंवा', 'मध्ये', 'वर', 'मी', 'होते',
  'क्या', 'कैसे', 'मेरे', 'लिए', 'है', 'करें', 'बताएं', 'और', 'या', 'में', 'पर'
]);

function tokenize(text) {
  return String(text || '')
    .toLowerCase()
    .replace(/[^\p{L}\p{N}\s_-]+/gu, ' ')
    .split(/\s+/)
    .map(t => t.trim())
    .filter(t => t.length >= 2 && !STOPWORDS.has(t));
}

/**
 * Retrieves top-k reviewed agricultural knowledge chunks using lexical overlap,
 * keyword phrase matching, and optional topic/crop hints.
 */
export function retrieveAgriKnowledge(query, { topK = 3, topicHint = null, cropHint = null } = {}) {
  const cleanQuery = String(query || '').trim();
  if (!cleanQuery) {
    return { chunks: [], citations: [], isGrounded: false, topScore: 0 };
  }

  const queryLower = cleanQuery.toLowerCase();
  const tokens = tokenize(cleanQuery);

  const scored = AGRI_KNOWLEDGE_BASE.map((doc) => {
    let score = 0;

    // 1. Exact curated keyword / Marathi-Hindi-English phrase hits (high weight)
    for (const kw of doc.keywords) {
      const kwLower = kw.toLowerCase();
      if (queryLower.includes(kwLower)) {
        score += kwLower.includes(' ') ? 5.0 : 3.2;
      }
    }

    // 2. Title, topic & body token overlap
    const titleLower = doc.title.toLowerCase();
    const corpusLower = `${doc.title} ${doc.en} ${doc.mr}`.toLowerCase();

    for (const tok of tokens) {
      if (titleLower.includes(tok)) score += 1.6;
      else if (corpusLower.includes(tok)) score += 0.8;
    }

    // 3. Explicit contextual boosts (e.g., detected disease crop or selected topic)
    if (topicHint && doc.topic === topicHint) score += 1.5;
    if (cropHint && doc.crop && cropHint.toLowerCase().includes(doc.crop.toLowerCase())) {
      score += 2.2;
    }

    return { doc, score };
  })
    .filter(item => item.score >= 2.0)
    .sort((a, b) => b.score - a.score)
    .slice(0, topK);

  const topScore = scored.length > 0 ? Number(scored[0].score.toFixed(2)) : 0;
  const chunks = scored.map(({ doc, score }) => ({
    id: doc.id,
    topic: doc.topic,
    crop: doc.crop,
    title: doc.title,
    source: doc.source,
    en: doc.en,
    mr: doc.mr,
    relevanceScore: Number(score.toFixed(2))
  }));

  const citations = chunks.map(c => ({
    id: c.id,
    title: c.title,
    source: c.source,
    topic: c.topic,
    score: c.relevanceScore
  }));

  return {
    chunks,
    citations,
    isGrounded: chunks.length > 0 && topScore >= 3.0,
    topScore
  };
}
