#!/usr/bin/env bash
# start.sh — Wix Automator portable v5.4 (Linux: Replit / z pane / desktop)
# Self-contained: bundled Node v22 + linux native modules. No install needed.
set -u
cd "$(dirname "$0")"

# 0. Load .env — but NEVER override a var already set in the environment
#    (so Replit's injected $PORT, or any user export, wins over .env).
if [ -f .env ]; then
  set -a
  while IFS='=' read -r key val; do
    case "$key" in ''|'#'*) continue ;; esac
    if [ -z "${!key:-}" ]; then
      eval "export $key=\"\$val\""
    fi
  done < .env
  set +a
fi

# 1. Bundled Node.js v22.14.0 (ABI 127 — matches shipped native modules).
NODE_EXE="$PWD/node-portable/bin/node"
if [ ! -x "$NODE_EXE" ]; then
  echo "[ERROR] node-portable/bin/node is missing — the zip is incomplete."
  echo "        Re-download and fully re-extract (do not skip node-portable)."
  exit 1
fi

# 2. Backend + database must be present.
if [ ! -f artifacts/api-server/dist/index.mjs ]; then
  echo "[ERROR] Backend (artifacts/api-server/dist/index.mjs) missing — zip incomplete."
  exit 1
fi
if [ ! -f db/custom.db ]; then
  echo "[ERROR] Database (db/custom.db) missing — zip incomplete."
  exit 1
fi

# 3. Resolve PORT (default 3000). Replit / z pane inject PORT via env; that wins.
: "${PORT:=3000}"

# 4. Database URL (forward slashes; file:// works on Linux).
export DATABASE_URL="file:$PWD/db/custom.db"
export NODE_ENV=production
# Bind all interfaces so Replit / z-pane side preview can proxy the port.
export HOSTNAME=0.0.0.0
export HOST=0.0.0.0

echo "============================================================"
echo "  Wix Automator - Portable v5.4 (Linux, self-contained)"
echo "  Node: $NODE_EXE ($("$NODE_EXE" --version))"
echo "  Open: http://localhost:$PORT/   (bound 0.0.0.0:$PORT)"
echo "  This terminal shows server logs. Ctrl+C to stop."
echo "============================================================"
echo
echo "[run] Starting..."
echo

# Best-effort browser open on desktop Linux (no-op on headless / Replit / z pane).
( sleep 3
  if [ -n "${DISPLAY:-}" ] && command -v xdg-open >/dev/null 2>&1; then
    xdg-open "http://localhost:$PORT/" >/dev/null 2>&1 || true
  fi
) &

cd artifacts/api-server
exec "$NODE_EXE" --enable-source-maps dist/index.mjs
