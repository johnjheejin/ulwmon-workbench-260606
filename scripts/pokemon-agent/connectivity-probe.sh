#!/usr/bin/env bash
set -euo pipefail

BASE_URL="${MGBA_HTTP_BASE_URL:-http://127.0.0.1:5000}"

echo "[probe] base url: $BASE_URL"
python3 - <<'PY'
import os, urllib.request
base=os.environ.get('MGBA_HTTP_BASE_URL','http://127.0.0.1:5000')
paths=['/core/currentframe','/core/getgamecode','/core/getgametitle','/mgba-http/button/getall']
for path in paths:
    with urllib.request.urlopen(base+path, timeout=3) as r:
        body=r.read(200).decode('utf-8','replace')
        print(f'{path} -> {r.status} :: {body}')
PY
