#!/bin/sh
# Build and validate sound-font-player locally, then put the licences and cheat sheet in the zip.
set -e
ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "$ROOT"
export PATH="$ROOT/scripts/shims:$PATH"
if [ -z "${HOME:-}" ]; then HOME="${USERPROFILE:-$ROOT}"; export HOME; fi

if [ -f scripts/fetch-sdk.sh ]; then
  sh scripts/fetch-sdk.sh
fi

sh sdk/tools/build.sh ../firmware/sf2-player
python3 scripts/package.py
node sdk/tools/vibe-check.mjs sdk/build/sf2-player.wasm \
  --manifest firmware/sf2-player/firmware.json --seconds 5
