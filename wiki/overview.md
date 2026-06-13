---
type: topic
status: active
created: 2026-06-07
updated: 2026-06-07
tags: [second-brain, llm-wiki]
sources: [Karpathy - LLM Wiki]
confidence: high
---

# Overview

This second brain is an Obsidian-compatible LLM Wiki.

The user provides sources and questions. The Agent maintains the compiled knowledge layer: summaries, entities, concepts, topics, analyses, contradictions, and indexes.

## Current Architecture

- Raw source layer: `raw/`
- Maintained wiki layer: `wiki/`
- Operating protocol: `AGENTS.md` and `system/`

## Current State

The system is initialized but has not yet ingested user sources.

## Key Hubs

- [[Second Brain]]
- [[LLM Wiki]]
- [[Compiled Knowledge]]
- [[synthesis]]
- [[questions]]
- [[contradictions]]

## Next Best Actions

1. Put a source into `raw/inbox/`.
2. Ask the Agent to ingest it.
3. Review the generated wiki pages.
4. Ask a follow-up question and file the answer into `wiki/analyses/` if it has durable value.

