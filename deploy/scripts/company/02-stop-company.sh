#!/usr/bin/env bash
set -euo pipefail
source ./00-env.sh

echo "→ Stop container"
docker stop "$COMPANY_CONTAINER" || true
