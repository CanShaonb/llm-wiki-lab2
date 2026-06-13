# Lint Workflow

Use this for wiki health checks.

## Checks

- Files missing from `wiki/index.md`.
- Index links pointing to missing files.
- Pages without frontmatter.
- Pages with stale `updated` dates.
- Orphan pages with no inbound links.
- Missing source citations.
- Duplicate or overlapping concept pages.
- Contradictions not tracked in `wiki/contradictions.md`.
- Open questions that now have answers.
- Overgrown pages that should be split.

## Output

For small lint passes, update pages directly and append to `wiki/log.md`.

For substantial audits, create:

`wiki/analyses/YYYY-MM-DD Wiki Lint Report.md`

