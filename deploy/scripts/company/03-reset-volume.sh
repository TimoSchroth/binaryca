#!/usr/bin/env bash
set -euo pipefail
source ./00-env.sh

echo "→ Reset paperclip volume"

docker run --rm \
  -v "$PAPERCLIP_VOLUME":/paperclip \
  alpine sh -lc "
    rm -rf /paperclip/instances/default/*
    mkdir -p /paperclip/instances/default
"
