#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

if [ -f .env ]; then
  set -a
  # shellcheck disable=SC1091
  source .env
  set +a
fi

IMAGE="${IMAGE_NAME:-rea-opencode}:${IMAGE_TAG:-latest}"
OUT="${1:-${IMAGE_NAME:-rea-opencode}-${IMAGE_TAG:-latest}.tar.gz}"

if ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
  echo "Image $IMAGE not found. Run: docker compose build" >&2
  exit 1
fi

echo "Exporting $IMAGE -> $OUT"
docker save "$IMAGE" | gzip -9 > "$OUT"
echo "Done: $(du -h "$OUT" | cut -f1)  $OUT"
