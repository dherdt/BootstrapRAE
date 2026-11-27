#!/usr/bin/env bash
set -euo pipefail

: "${OPENCODE_SERVER_USERNAME:=opencode}"
: "${OPENCODE_SERVER_PASSWORD:?OPENCODE_SERVER_PASSWORD is not set}"

curl -fsS -u "${OPENCODE_SERVER_USERNAME}:${OPENCODE_SERVER_PASSWORD}" \
  http://127.0.0.1:4096/ >/dev/null
