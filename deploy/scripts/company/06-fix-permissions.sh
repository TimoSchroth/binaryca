#!/usr/bin/env bash
set -euo pipefail
source ./00-env.sh

echo "→ Fix permissions"

docker exec "$COMPANY_CONTAINER" sh -lc "
  chown -R 1000:1000 /paperclip
"

