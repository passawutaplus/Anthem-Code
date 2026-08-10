#!/usr/bin/env bash
# Cloud Agent install step: idempotent dependency + local-config setup.
# Runs after the repository is checked out. Must terminate (no long-running processes).
set -euo pipefail

cd "$(dirname "$0")/.."

# Local dev env file. The Supabase anon key below is a public, non-secret
# placeholder JWT (same values the CI smoke workflow uses) so the SPA can boot
# without external credentials. Point VITE_SUPABASE_* at a real project for
# live data. Never commit real secrets here — .env is gitignored.
if [ ! -f .env ]; then
  cat > .env <<'ENV'
VITE_SUPABASE_URL=https://example.supabase.co
VITE_SUPABASE_PUBLISHABLE_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJyb2xlIjoiYW5vbiIsImlzcyI6InN1cGFiYXNlIiwiZXhwIjo0MTAyNDQ0ODAwfQ.test-signature
VITE_SUPABASE_PROJECT_ID=example
VITE_DEMO_MODE=false
ENV
  echo "[cloud-agent-install] wrote .env with placeholder Supabase config"
fi

npm ci
