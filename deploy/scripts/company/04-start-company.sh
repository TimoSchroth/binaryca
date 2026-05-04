#!/usr/bin/env bash
set -euo pipefail
source ./00-env.sh

echo "→ Start container"
docker start "$COMPANY_CONTAINER"
sleep 5
