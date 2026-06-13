# Karpathy LLM Wiki Reference

Source: https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f

This reference records the implementation target for this repository.

## Core Pattern

The source proposes a persistent LLM-maintained wiki between raw documents and user queries. Instead of repeatedly retrieving raw chunks at question time, the LLM incrementally compiles knowledge into durable markdown pages: source summaries, entity pages, concept pages, comparisons, overview pages, contradictions, and syntheses.

## Implementation Commitments In This Repository

- Raw sources are immutable and live under `raw/`.
- The wiki is the maintained markdown layer under `wiki/`.
- `AGENTS.md` and `system/` are the schema/protocol layer.
- `wiki/index.md` is the content-oriented catalog.
- `wiki/log.md` is the append-only chronological record.
- Ingest, query, and lint are first-class workflows.
- Valuable answers should be filed back into the wiki instead of remaining only in chat.

## Notes

The gist is intentionally abstract. This repository turns it into a concrete Obsidian-compatible operating system for a personal second brain.
