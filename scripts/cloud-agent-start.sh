#!/usr/bin/env bash
# Cloud Agent start step: per-boot reconciliation. Idempotent; returns after setup.
set -euo pipefail

cd "$(dirname "$0")/.."

# vite.config.ts places the dependency-optimizer cache at
# <repo-parent>/.vite-cache/anthem-code (a leftover from the original monorepo
# layout). When the repo is checked out at the filesystem root's child (e.g.
# /workspace), that parent is not writable, so ensure the cache dir exists and
# is owned by the current user before the dev server starts.
cache_root="$(cd .. && pwd)/.vite-cache"
cache_dir="${cache_root}/anthem-code"
if ! mkdir -p "$cache_dir" 2>/dev/null; then
  sudo mkdir -p "$cache_dir"
  sudo chown -R "$(id -u):$(id -g)" "$cache_root"
fi
echo "[cloud-agent-start] vite cache ready at $cache_dir"
