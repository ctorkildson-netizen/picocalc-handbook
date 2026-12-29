#!/bin/sh
# Build the whole book as one EPUB, from the chapters in order.
# Usage: scripts/build-epub.sh [version]     e.g. scripts/build-epub.sh v0.1
set -eu
cd "$(dirname "$0")/.."

version="${1:-draft}"
out="build/picocalc-handbook-${version}.epub"
mkdir -p build

# Appendix C's chapter references are counted from the chapters as they stand.
python3 scripts/glossary.py >/dev/null

# Foreword, numbered chapters, then appendices: the file names sort that way.
# Each part's opening page goes before its first chapter.
set -- chapters/00-*.md chapters/[0-9][0-9]-*.md chapters/appendix-*.md
chapters=$(printf '%s\n' "$@" | awk '!seen[$0]++' | while read -r f; do
  case "$f" in
    chapters/01-*) echo chapters/part-1-*.md ;;
    chapters/07-*) echo chapters/part-2-*.md ;;
    chapters/13-*) echo chapters/part-3-*.md ;;
    chapters/19-*) echo chapters/part-4-*.md ;;
    chapters/25-*) echo chapters/part-5-*.md ;;
  esac
  echo "$f"
done)

# shellcheck disable=SC2086
pandoc metadata.yaml $chapters \
  --from markdown \
  --to epub3 \
  --resource-path=chapters:. \
  --toc --toc-depth=2 \
  --split-level=1 \
  --metadata date="$(date -u +%Y-%m-%d)" \
  --metadata identifier="picocalc-handbook-${version}" \
  --output "$out"

echo "$out"
