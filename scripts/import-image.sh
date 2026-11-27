#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 <image.tar.gz>" >&2
  exit 64
fi

ARCHIVE="$1"
if [ ! -f "$ARCHIVE" ]; then
  echo "Archive not found: $ARCHIVE" >&2
  exit 66
fi

echo "Loading $ARCHIVE"
gunzip -c "$ARCHIVE" | docker load
