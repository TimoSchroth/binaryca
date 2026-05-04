#!/usr/bin/env bash
set -euo pipefail
source ./00-env.sh

echo "→ Health check (internal)"

docker exec "$PROXY_CONTAINER" sh -lc "
  curl -s -o /dev/null -w '%{http_code}\n' http://company:3100/api/health
"

echo "→ Health check (public)"

curl -k -s -o /dev/null -w '%{http_code}\n' https://$PUBLIC_HOST/api/health || true
