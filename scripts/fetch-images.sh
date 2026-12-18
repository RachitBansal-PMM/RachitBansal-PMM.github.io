#!/usr/bin/env bash
# Downloads every image in scripts/images.txt into assets/ unless the file already exists.
# Format of images.txt: <path under assets/> <source URL>
set -euo pipefail
cd "$(dirname "$0")/.."
missing=0
while read -r local url; do
  [ -z "${local:-}" ] && continue
  dest="assets/$local"
  if [ -f "$dest" ]; then continue; fi
  mkdir -p "$(dirname "$dest")"
  if curl -fsSL --retry 3 -o "$dest" "$url"; then
    echo "fetched $dest"
  else
    echo "WARNING: could not fetch $url" >&2
    missing=$((missing + 1))
  fi
done < scripts/images.txt
echo "done ($missing missing)"
