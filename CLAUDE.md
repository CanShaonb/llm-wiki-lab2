# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

This is **not a software project** — it's a personal Markdown knowledge base ("LLM Wiki") maintained by an LLM agent and read in Obsidian, following Andrej Karpathy's "LLM Wiki" pattern. There is no build/lint/test process; the work is reading, synthesizing, and writing Markdown files according to a strict protocol.

**Read [AGENTS.md](AGENTS.md) in full before doing any work here** — it is the authoritative operating protocol (ingestion, querying, linting, citation rules, frontmatter schema, log format). The summary below highlights the most load-bearing rules; AGENTS.md is the source of truth if anything conflicts.

## Directory contract

- `raw/` — source-of-truth layer, **immutable**. Read-only; never modify existing files unless the user explicitly asks. New sources land in `raw/inbox/` (drop zone) and `raw/assets/` (images/PDFs/attachments).
- `wiki/` — the LLM-maintained knowledge layer (the only layer the agent "owns" and should keep coherent):
  - `wiki/index.md` — content catalog; **read first** before most wiki work.
  - `wiki/log.md` — append-only chronological history; never rewrite old entries except to fix a clear mechanical error the user requests.
  - `wiki/sources/` — one page per ingested source.
  - `wiki/entities/`, `wiki/concepts/`, `wiki/topics/` — people/orgs/projects vs. reusable ideas/patterns vs. broader subject hubs.
  - `wiki/analyses/` — durable answers, comparisons, decisions, syntheses produced from queries.
  - `wiki/questions.md` — open questions/future investigations.
  - `wiki/contradictions.md` — conflicts, stale claims, unresolved tensions.
- `system/` — rules, workflows, rubrics, templates; update when the user's process evolves.
- `references/` — external idea files / implementation references.
- `tools/` — optional local helper scripts.

## Source immutability

Raw sources are never silently edited. If a source looks flawed/outdated/contradicted: keep the original unchanged, record the issue on its source page, update affected wiki pages with status + citations, log it in `wiki/contradictions.md` if it matters, and append a `wiki/log.md` entry.

## Page frontmatter

Every maintained wiki page (except tiny index/log/control files) needs YAML frontmatter:

```yaml
---
type: source | entity | concept | topic | analysis | map | note
status: draft | active | stale | contradicted | archived
created: YYYY-MM-DD
updated: YYYY-MM-DD
tags: []
sources: []
confidence: low | medium | high
---
```

Source pages additionally need: `source_file`, `source_kind`, `source_date`, `ingested`.

Pages move `draft → active → stale/contradicted → archived`; promote to `active` only after checking links, index entry, citations, and contradictions.

## Linking & citation

- Use Obsidian wikilinks `[[Page Name]]`; link the first meaningful mention of an entity/concept/topic/source per section.
- Only create pages for important/recurring/navigation-worthy items — no low-value one-off pages.
- After creating/renaming a page, update `wiki/index.md`.
- Cite claims with `Source: [[Source Title]]`, adding page/section hints when quoting precisely. Hedge uncertainty ("the source argues/suggests/reports") rather than asserting unsupported certainty. Never invent citations.

## Core workflows (see AGENTS.md for full steps)

- **Ingest** a source: read it fully → check `index.md`/`log.md`/`questions.md`/related pages → create one source page → extract claims/entities/concepts → update related entity/concept/topic pages → note contradictions → update index → append log entry → report to user. Process one source at a time unless told to batch.
- **Query**: read `wiki/index.md` first, answer from the compiled wiki with citations, and — if the answer has durable value — file it into `wiki/analyses/` and log it. If the wiki lacks info, say so and suggest what sources would fill the gap.
- **Lint/health check**: compare `index.md` against actual files, look for orphans/missing backlinks/stale pages/contradictions/duplicate concepts/weak frontmatter, sample across categories (not just newest), update `contradictions.md`/`questions.md`/affected pages, optionally write a report to `wiki/analyses/`, and log it.

## Log format

`wiki/log.md` is append-only. Each entry:

```markdown
## [YYYY-MM-DD] type | Title
```

Allowed `type`: `init`, `ingest`, `query`, `lint`, `maintenance`, `decision`, `schema`. Include `Changed:`, `Why:`, `Next:` lines.

## File naming

Title Case for wiki pages (`Attention Mechanisms.md`); human-readable stable names for source pages (`Karpathy - LLM Wiki.md`); avoid date prefixes except for logs/time-based notes/disambiguation.

## Answering style

Default to concise Chinese for the user unless they ask otherwise. When changing the wiki, report what was added/updated, any unresolved contradictions/questions, and where to open the result in Obsidian.

## Boundaries

Do not invent citations, do not claim to have read sources you haven't, do not overwrite user-authored source material, do not erase uncertainty (record it instead), and don't let valuable chat-only insights disappear without filing them back into the wiki.
