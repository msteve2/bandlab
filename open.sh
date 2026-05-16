#!/usr/bin/env bash
set -euo pipefail

PORT="${1:-4173}"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
URL="http://localhost:${PORT}"

cd "$ROOT_DIR"

if command -v python3 >/dev/null 2>&1; then
  PY=python3
elif command -v python >/dev/null 2>&1; then
  PY=python
else
  echo "Python is required to run a local server." >&2
  exit 1
fi

echo "Starting VibeCode SEO Generator on ${URL}"
echo "Press Ctrl+C to stop."

if command -v xdg-open >/dev/null 2>&1; then
  "$PY" -m http.server "$PORT" >/tmp/vibecode-seo.log 2>&1 &
  SERVER_PID=$!
  trap 'kill "$SERVER_PID" 2>/dev/null || true' EXIT
  sleep 1
  xdg-open "$URL" >/dev/null 2>&1 || true
  wait "$SERVER_PID"
else
  exec "$PY" -m http.server "$PORT"
fi
