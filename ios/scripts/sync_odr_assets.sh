#!/bin/bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
ODR_ROOT="$REPO_ROOT/ios/ODR"

mkdir -p "$ODR_ROOT"

count=0
for dir in "$REPO_ROOT"/android/quran_* "$REPO_ROOT"/android/book_* "$REPO_ROOT"/android/hojaty_rag; do
  [ -d "$dir" ] || continue
  pack_name="$(basename "$dir")"
  src="$dir/src/main/assets"

  # Skip missing or empty asset packs (e.g. book_adhkar)
  if [ ! -d "$src" ] || [ -z "$(ls -A "$src" 2>/dev/null)" ]; then
    echo "Skipping empty/missing pack: $pack_name"
    continue
  fi

  dst="$ODR_ROOT/$pack_name"
  rm -rf "$dst"

  # Prefer APFS copy-on-write clone (zero extra disk space on macOS APFS)
  if cp -cR "$src" "$dst" 2>/dev/null; then
    :
  else
    cp -R "$src" "$dst"
  fi
  count=$((count + 1))
done

echo "Synced $count ODR asset packs into $ODR_ROOT"

