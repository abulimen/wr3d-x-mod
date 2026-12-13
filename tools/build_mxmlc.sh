#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
SRC_DIR="$REPO_DIR/src"
ASSETS_SWC="$REPO_DIR/libs/Game_assets.swc"
OUT_SWF="$REPO_DIR/build/Game.swf"

# 1. Locate Apache Flex / AIR mxmlc compiler
MXMLC=""
if [[ -n "${FLEX_HOME:-}" && -x "$FLEX_HOME/bin/mxmlc" ]]; then
  MXMLC="$FLEX_HOME/bin/mxmlc"
elif [[ -x "$HOME/sdk/apache-flex-sdk/bin/mxmlc" ]]; then
  MXMLC="$HOME/sdk/apache-flex-sdk/bin/mxmlc"
elif command -v mxmlc >/dev/null 2>&1; then
  MXMLC="$(command -v mxmlc)"
else
  echo "ERROR: mxmlc not found." >&2
  echo "Install Apache Flex SDK and set FLEX_HOME, place it at \$HOME/sdk/apache-flex-sdk, or add mxmlc to PATH." >&2
  exit 1
fi

# 2. Locate airglobal.swc (JPEXS Flatpak or Flex/AIR SDK)
AIR_SWC=""
for candidate in \
  "${AIR_GLOBAL_SWC:-}" \
  "${FFDEC_HOME:-}/flashlib/airglobal.swc" \
  "/var/lib/flatpak/app/com.jpexs.decompiler.flash/current/active/files/bin/flashlib/airglobal.swc" \
  "${FLEX_HOME:-}/frameworks/libs/air/airglobal.swc" \
  "$HOME/sdk/apache-flex-sdk/frameworks/libs/air/airglobal.swc"; do
  if [[ -n "$candidate" && -f "$candidate" ]]; then
    AIR_SWC="$candidate"
    break
  fi
done

if [[ -z "$AIR_SWC" ]]; then
  echo "ERROR: airglobal.swc not found. Set AIR_GLOBAL_SWC or FFDEC_HOME." >&2
  exit 1
fi

# 3. Verify assets SWC exists
if [[ ! -f "$ASSETS_SWC" ]]; then
  echo "ERROR: $ASSETS_SWC not found. Build it first with BuildAssetsSwc." >&2
  exit 1
fi

mkdir -p "$(dirname "$OUT_SWF")"

echo "Building $OUT_SWF"
echo "  mxmlc:      $MXMLC"
echo "  airglobal:  $AIR_SWC"
echo "  assets swc: $ASSETS_SWC"
echo "  source:     $SRC_DIR"

"$MXMLC" \
  -load-config= \
  -debug=true \
  -strict=true \
  -use-direct-blit=true \
  -use-network=false \
  -static-link-runtime-shared-libraries=true \
  -swf-version=34 \
  -default-frame-rate=15 \
  -default-size 600 400 \
  -default-background-color=0x000000 \
  -source-path="$SRC_DIR" \
  -external-library-path="$AIR_SWC" \
  -include-libraries="$ASSETS_SWC" \
  -output="$OUT_SWF" \
  "$SRC_DIR/Game_fla/MainTimeline.as"

echo "Build complete: $OUT_SWF"
