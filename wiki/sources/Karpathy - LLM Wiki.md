---
type: source
status: active
created: 2026-06-07
updated: 2026-06-07
tags: [llm-wiki, second-brain, reference]
sources: []
confidence: high
source_file: references/Karpathy LLM Wiki Reference.md
source_kind: webpage
source_date: 2026-04-04
ingested: 2026-06-07
---

# Karpathy - LLM Wiki

Source URL: https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f

## Summary

The source describes a pattern for building personal knowledge bases with LLMs. The key move is to maintain a persistent wiki between raw sources and user questions. The LLM reads new sources, extracts important information, updates existing pages, creates new entity/concept/topic pages, flags contradictions, and keeps the index/log current.

## Key Claims

- Retrieval-only workflows rediscover knowledge repeatedly instead of accumulating it.
- A persistent wiki lets synthesis compound over time.
- Raw sources, wiki pages, and schema/protocol should be separate layers.
- Ingest, query, and lint are the core operations.
- `index.md` and `log.md` are essential navigation and memory files.
- Obsidian works well as the reading and graph interface.

## Implications For This Repository

- `raw/` is treated as immutable source truth.
- `wiki/` is treated as LLM-maintained compiled knowledge.
- `AGENTS.md` is the schema that keeps future Agent sessions consistent.
- Durable query answers should be filed into `wiki/analyses/`.

## Links

- [[LLM Wiki]]
- [[Compiled Knowledge]]
- [[Second Brain]]
