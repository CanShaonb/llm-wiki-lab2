# Raw Sources

This directory is the immutable source-of-truth layer.

## Rules

- Existing source files are read-only for the Agent.
- Do not edit, summarize in place, rename, or delete raw sources unless the user explicitly asks.
- Put new unprocessed files in `raw/inbox/`.
- Put downloaded images, PDFs, and attachments in `raw/assets/`.
- After ingest, the source may stay in `raw/inbox/` or be moved by the user to a more permanent raw subfolder. The wiki source page should keep a stable `source_file` reference.

## Suggested Subfolders

- `raw/inbox/`: new files waiting for ingest.
- `raw/articles/`: clipped articles and web pages.
- `raw/books/`: book notes and chapter exports.
- `raw/papers/`: academic papers.
- `raw/transcripts/`: meeting, podcast, call, and video transcripts.
- `raw/assets/`: local images and attachments.

