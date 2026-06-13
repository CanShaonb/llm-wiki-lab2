# Wiki Schema

This file expands the repository protocol in `AGENTS.md`.

## Page Types

- `source`: A page that summarizes one raw source.
- `entity`: A named person, organization, project, product, place, or object.
- `concept`: A reusable idea, method, term, mechanism, or mental model.
- `topic`: A broad hub that organizes multiple pages.
- `analysis`: A durable answer, comparison, decision, or synthesis.
- `map`: A navigation page or structured graph of relationships.
- `note`: A small maintained note that does not fit the above.

## Required Fields

All maintained wiki pages should include:

- `type`
- `status`
- `created`
- `updated`
- `tags`
- `sources`
- `confidence`

## Confidence

- `high`: directly supported by strong sources and cross-checked.
- `medium`: supported but incomplete or based on limited sources.
- `low`: provisional, inferred, or awaiting stronger sources.

## Status

- `draft`: useful but not fully linked/reviewed.
- `active`: current and integrated.
- `stale`: may be outdated.
- `contradicted`: materially conflicts with another page/source.
- `archived`: preserved but not active.

## Indexing

Every active page should appear in `wiki/index.md` under exactly one primary category.

Pages may also be linked from topic hubs, maps, analyses, and related sections.

