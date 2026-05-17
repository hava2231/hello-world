#!/bin/bash
set -euo pipefail

# Only run in remote Claude Code on the web environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# Start Docker daemon if not already running
if ! docker info &>/dev/null 2>&1; then
  dockerd --host=unix:///var/run/docker.sock &>/tmp/dockerd.log &
  # Wait for Docker to be ready (up to 30s)
  for i in $(seq 1 30); do
    if docker info &>/dev/null 2>&1; then
      break
    fi
    sleep 1
  done
fi

# Start agenticmail (starts Stalwart mail server + API)
agenticmail start &>/tmp/agenticmail-start.log || true

# Wait for the API to be healthy (up to 30s)
for i in $(seq 1 30); do
  if curl -sf http://127.0.0.1:3829/health &>/dev/null; then
    break
  fi
  sleep 1
done
