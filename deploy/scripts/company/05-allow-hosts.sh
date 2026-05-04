#!/usr/bin/env bash
set -euo pipefail
source ./00-env.sh

echo "→ Allow hostnames"

docker exec -it "$COMPANY_CONTAINER" sh -lc "
  cd /app
  pnpm paperclipai allowed-hostname $PUBLIC_HOST
  pnpm paperclipai allowed-hostname $INTERNAL_HOST
"
