#!/usr/bin/env bash
set -euo pipefail

ROOT="/Users/daydreamer/Library/Application Support/Genspark Claw/users/a45a738a-0efc-4728-a312-6163e0cbee44/workspace"
APP="$ROOT/external/pss-mgba"

cd "$APP"

if [ ! -f .env ]; then
  echo ".env missing in $APP" >&2
  exit 1
fi

if ! grep -q '^AI_API_KEY=.' .env; then
  echo "AI_API_KEY is not set in $APP/.env" >&2
  exit 1
fi

exec pnpm dev
