#!/usr/bin/env bash
set -euo pipefail

ROOT="/Users/daydreamer/Library/Application Support/Genspark Claw/users/a45a738a-0efc-4728-a312-6163e0cbee44/workspace"
BIN="$ROOT/external/pss-mgba/.local-tools/mgba-http/mGBA-http"

if [ ! -x "$BIN" ]; then
  echo "mGBA-http binary not found or not executable: $BIN" >&2
  exit 1
fi

exec "$BIN"
