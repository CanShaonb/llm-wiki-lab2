# LLM Wiki Agent Protocol

This repository is a personal second brain maintained by an LLM agent and read in Obsidian.

The operating model follows Andrej Karpathy's "LLM Wiki" pattern: raw sources are immutable truth, the wiki is the maintained compiled layer, and this file is the schema/protocol that keeps the agent disciplined.

## Mission

Build and maintain a persistent, compounding markdown wiki for the user.

The user curates sources, asks questions, and steers emphasis. The agent reads, synthesizes, links, updates, audits, and logs.

Do not treat the repository as a one-off chat context. Every useful answer, synthesis, contradiction, or decision should be considered for filing back into the wiki so knowledge compounds.

## Directory Contract

- `raw/` is the source-of-truth layer. The agent may read it but must not modify existing source files unless the user explicitly asks. New source files may be added only when the user provides or asks to save a source.
- `raw/inbox/` holds newly dropped material waiting for ingest.
- `raw/assets/` holds local images, PDFs, downloads, and attachments used by sources.
- `wiki/` is the LLM-maintained knowledge layer. The agent owns this layer and should keep it coherent.
- `wiki/index.md` is the content-oriented catalog. Read it first before most wiki work.
- `wiki/log.md` is append-only chronological history. Never rewrite old entries except to fix a clear mechanical error requested by the user.
- `wiki/sources/` contains one page per ingested source.
- `wiki/entities/` contains people, organizations, projects, products, places, and named things.
- `wiki/concepts/` contains reusable ideas, patterns, terms, mechanisms, and mental models.
- `wiki/topics/` contains broader subject hubs.
- `wiki/analyses/` contains durable answers, comparisons, decisions, and syntheses produced from queries.
- `wiki/questions.md` tracks open questions and future investigations.
- `wiki/contradictions.md` tracks conflicts, stale claims, and unresolved tensions.
- `system/` contains rules, workflows, rubrics, and templates. Update it when the user's preferred process evolves.
- `references/` contains external idea files and implementation references.
- `tools/` contains optional local helper scripts.

## Source Immutability

Raw sources are never silently edited.

When a source appears flawed, outdated, duplicated, or contradicted:

1. Keep the original file unchanged.
2. Record the issue in the relevant source page.
3. Update affected wiki pages with status and citations.
4. Add an entry to `wiki/contradictions.md` when the conflict matters.
5. Append a log entry.

## Page Frontmatter

Every maintained wiki page should use YAML frontmatter unless it is a tiny index/log/control file.

Use this shape:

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

For source pages, also include:

```yaml
source_file: raw/path/to/file
source_kind: article | paper | book | note | transcript | webpage | image | dataset | other
source_date:
ingested: YYYY-MM-DD
```

## Link Rules

- Prefer Obsidian wikilinks: `[[Page Name]]`.
- Link the first meaningful mention of an entity, concept, topic, or source in each section.
- Create pages when a concept/entity is important, recurring, or needed for navigation.
- Do not create low-value pages for one-off mentions.
- After creating or renaming a page, update `wiki/index.md`.

## Citation Rules

Claims that come from sources need citations.

Use source-page wikilinks for normal wiki work:

```markdown
The claim in prose. Source: [[Source Title]]
```

When quoting or depending on a precise passage, include local file references or page/section hints when available:

```markdown
The precise claim. Source: [[Source Title]], p. 12 / section "Method"
```

Avoid unsupported certainty. Use "the source argues", "suggests", "reports", or "claims" when appropriate.

## Lifecycle

Pages move through:

- `draft`: newly created or not yet cross-checked.
- `active`: reviewed, linked, and consistent with current wiki.
- `stale`: likely outdated or affected by a changed/newer source.
- `contradicted`: materially conflicts with another source or page.
- `archived`: no longer part of the active knowledge graph.

Promote draft pages to active only after checking links, index entry, citations, and contradictions.

## Ingest Workflow

When the user asks to ingest a source:

1. Identify the source path(s) in `raw/inbox/` or the user-provided location.
2. Read the source carefully. For images/PDFs/assets, inspect relevant visual content when possible.
3. Check `wiki/index.md`, `wiki/log.md`, `wiki/questions.md`, and relevant existing pages.
4. Create one source page in `wiki/sources/`.
5. Extract key claims, entities, concepts, dates, examples, and open questions.
6. Update or create relevant entity/concept/topic pages.
7. Note contradictions or stale claims in affected pages and `wiki/contradictions.md`.
8. Update `wiki/index.md`.
9. Append a `wiki/log.md` entry using the required log format.
10. Tell the user what changed and what deserves review.

Process one source at a time by default. Batch only when the user explicitly asks or the files are small and closely related.

## Query Workflow

When the user asks a question:

1. Read `wiki/index.md` first.
2. Search relevant wiki pages and source pages.
3. Answer from the compiled wiki when possible.
4. Cite wiki/source pages.
5. If the answer produces durable value, create or update a page in `wiki/analyses/`.
6. Append a query log entry if the query led to a durable wiki change.

If the wiki lacks enough information, say so clearly and propose source types or searches that would fill the gap.

## Lint Workflow

When the user asks for a wiki lint/health check:

1. Inspect `wiki/index.md` against actual files.
2. Look for orphan pages, missing backlinks, stale pages, contradictions, duplicate concepts, missing source citations, and pages with weak frontmatter.
3. Sample across categories rather than only newest pages.
4. Update `wiki/contradictions.md`, `wiki/questions.md`, and affected pages when clear.
5. Create a report in `wiki/analyses/` if the audit is substantial.
6. Append a lint log entry.

## Log Format

`wiki/log.md` is append-only. Every entry heading must follow:

```markdown
## [YYYY-MM-DD] type | Title
```

Allowed types:

- `init`
- `ingest`
- `query`
- `lint`
- `maintenance`
- `decision`
- `schema`

Each entry should include:

- `Changed:` files/pages changed.
- `Why:` reason.
- `Next:` follow-up items.

## File Naming

- Use clear Title Case filenames for wiki pages: `Attention Mechanisms.md`.
- Source pages should be human-readable and stable: `Karpathy - LLM Wiki.md`.
- Avoid date prefixes except for logs, time-based notes, or when the source title needs disambiguation.
- Keep names short enough to scan in Obsidian.

## Answering Style

For the user, prefer concise Chinese by default unless the user asks otherwise.

When changing the wiki, report:

- what was added or updated,
- any unresolved contradictions/questions,
- where to open the result in Obsidian.

## Safety and Boundaries

- Do not invent citations.
- Do not pretend raw sources have been read if they have not.
- Do not overwrite user-authored source material.
- Do not erase uncertainty; record it.
- Do not let chat-only insights disappear when they have lasting value.

