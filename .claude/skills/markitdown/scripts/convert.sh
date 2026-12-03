#!/usr/bin/env bash
# Convert a document to Markdown with MarkItDown, cached by file content hash.
set -euo pipefail
src="${1:?usage: convert.sh <file>}"
[ -f "$src" ] || { echo "not found: $src" >&2; exit 1; }
command -v markitdown >/dev/null || pip install -q 'markitdown[pdf,docx,pptx,xlsx]'

cache=".md-cache"; mkdir -p "$cache"
hash=$(sha256sum "$src" | cut -c1-12)
base=$(basename "${src%.*}")
out="$cache/${base}.${hash}.md"

if [ ! -s "$out" ]; then
  markitdown "$src" -o "$out"
fi

lines=$(wc -l < "$out"); chars=$(wc -c < "$out")
echo "$out"
echo "lines=$lines chars=$chars approx_tokens=$((chars / 4))"
[ "$chars" -lt 200 ] && echo "WARNING: almost no text extracted (scanned PDF?). Read the original with the pages parameter instead." >&2
exit 0
