#!/usr/bin/env bash
set -euo pipefail

umask 022

: "${OPENCODE_SERVER_PASSWORD:?OPENCODE_SERVER_PASSWORD must be set. See .env.example.}"

export OPENCODE_SERVER_USERNAME="${OPENCODE_SERVER_USERNAME:-opencode}"
export HOME="${HOME:-/home/node}"
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-/home/node/.config}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-/home/node/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-/home/node/.local/state}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-/home/node/.cache}"
export REA_BROWSER_EXECUTABLE="${REA_BROWSER_EXECUTABLE:-/usr/bin/chromium}"
export REA_BROWSER_NO_SANDBOX="${REA_BROWSER_NO_SANDBOX:-true}"

# Seed an empty workspace (named volume or bind mount) with the starter project.
if [ -d /workspace ] && [ -z "$(find /workspace -mindepth 1 -maxdepth 1 -print -quit 2>/dev/null)" ]; then
  echo "Seeding empty /workspace from /opt/rea-starter ..."
  cp -a /opt/rea-starter/. /workspace/
fi

cd /workspace

if [ ! -d .git ] && [ "${GIT_INIT:-true}" = "true" ]; then
  git init -q
fi

if [ -d .git ]; then
  [ -n "${GIT_AUTHOR_NAME:-}" ] && git config user.name "${GIT_AUTHOR_NAME}"
  [ -n "${GIT_AUTHOR_EMAIL:-}" ] && git config user.email "${GIT_AUTHOR_EMAIL}"
fi

echo "OpenCode Web: http://0.0.0.0:4096/  (HTTP basic auth user: ${OPENCODE_SERVER_USERNAME})"
echo "Workspace:    /workspace"

exec opencode web --hostname 0.0.0.0 --port 4096 "$@"
