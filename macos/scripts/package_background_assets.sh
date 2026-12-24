#!/bin/bash
set -euo pipefail

# Packages all non-empty Hojaty asset packs (quran_*, book_*, hojaty_rag)
# into Apple-Hosted Background Assets (.aar archives) via `xcrun ba-package`.
#
# Usage:
#   ./macos/scripts/package_background_assets.sh                 # Package all packs
#   ./macos/scripts/package_background_assets.sh quran_hafs      # Package a single pack
#   ./macos/scripts/package_background_assets.sh --dry-run       # Generate manifests only

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
OUT_DIR="$REPO_ROOT/build/macos/background_assets"
MANIFEST_DIR="$OUT_DIR/manifests"

DRY_RUN=false
FILTER_PACK=""

for arg in "$@"; do
  case "$arg" in
    --dry-run)
      DRY_RUN=true
      ;;
    *)
      FILTER_PACK="$arg"
      ;;
  esac
done

mkdir -p "$OUT_DIR" "$MANIFEST_DIR"

count=0
cd "$REPO_ROOT"

for dir in "$REPO_ROOT"/android/quran_* "$REPO_ROOT"/android/book_* "$REPO_ROOT"/android/hojaty_rag; do
  [ -d "$dir" ] || continue
  pack_name="$(basename "$dir")"

  if [ -n "$FILTER_PACK" ] && [ "$pack_name" != "$FILTER_PACK" ]; then
    continue
  fi

  src_rel="android/$pack_name/src/main/assets"
  src_abs="$REPO_ROOT/$src_rel"

  if [ ! -d "$src_abs" ] || [ -z "$(ls -A "$src_abs" 2>/dev/null)" ]; then
    echo "Skipping empty/missing pack: $pack_name"
    continue
  fi

  manifest_path="$MANIFEST_DIR/${pack_name}.json"
  archive_path="$OUT_DIR/${pack_name}.aar"
  pack_id_suffix="$(printf '%s' "$pack_name" | tr '[:upper:]_' '[:lower:].')"
  apple_asset_pack_id="com.wolfdev.hojaty.pack.${pack_id_suffix}"

  cat > "$manifest_path" <<EOF
{
  "assetPackID": "$apple_asset_pack_id",
  "downloadPolicy": {
    "onDemand": {}
  },
  "fileSelectors": [
    {
      "directorySource": "$src_rel",
      "directoryDestination": "$pack_name"
    }
  ],
  "platforms": [
    "macOS"
  ]
}
EOF

  if [ "$DRY_RUN" = true ]; then
    echo "[dry-run] Manifest generated: $manifest_path"
  else
    rm -f "$archive_path"
    echo "Packaging $pack_name -> $archive_path"
    xcrun ba-package package "$manifest_path" --output-path "$archive_path"
  fi
  count=$((count + 1))
done

echo "Processed $count macOS Apple-Hosted Background Asset pack(s) in $OUT_DIR"
