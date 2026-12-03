---
name: markitdown
description: Convert PDF, Word, PowerPoint, Excel, HTML, CSV, EPUB and other documents to Markdown with Microsoft MarkItDown before reading them, to save tokens. Use whenever you need to read, summarize, search or quote a PDF or Office file — do NOT open the PDF directly with Read (that loads page images and costs far more tokens).
---

# MarkItDown: read documents as Markdown

Reading a PDF directly loads every page as an image, which costs a lot of tokens.
Converting it to Markdown first usually costs much less and keeps headings, lists and tables.

## Workflow

1. Convert (cached — re-running on an unchanged file is instant):
   ```bash
   bash .claude/skills/markitdown/scripts/convert.sh <file>
   ```
   It prints the output path (`.md-cache/<name>.md`) plus line and rough token counts.
2. Read only what you need from the `.md` file:
   - Small (< ~2,000 lines): read it whole.
   - Large: `grep -n` for keywords or headings first, then read just those line ranges with `offset`/`limit`.
3. Only fall back to reading the original PDF (with `pages`) when the Markdown is empty or garbled
   — e.g. scanned/image-only PDFs, or when a chart/figure itself must be seen.

## Notes

- Install if missing: `pip install 'markitdown[pdf,docx,pptx,xlsx]'`
- Scanned PDFs have no text layer; the script warns when output is nearly empty.
- `.md-cache/` is git-ignored; never commit converted documents.
