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
set -- chapters/00-*.md chapters/[0-9][0-9]-*.md chapters/appendix-*.md
chapters=$(printf '%s\n' "$@" | awk '!seen[$0]++')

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
