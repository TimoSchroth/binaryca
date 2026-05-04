#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ENV_FILE="$SCRIPT_DIR/../.env"

set -a
source "$ENV_FILE"
set +a

export COMPANY_CONTAINER="binaryca-company"
export DB_CONTAINER="binaryca-db"
export PROXY_CONTAINER="binaryca-proxy"

export DB_NAME="${PAPERCLIP_DB}"
export DB_USER="${POSTGRES_USER}"
export DB_PASSWORD="${POSTGRES_PASSWORD}"

export PAPERCLIP_INSTANCE="${PAPERCLIP_HOME:-/paperclip/instances/default}"
export PAPERCLIP_VOLUME="binaryca_company_data"

export PUBLIC_HOST="$(echo "$PAPERCLIP_PUBLIC_URL" | sed -E 's#^https?://##; s#/.*$##')"
export INTERNAL_HOST="company"

export SKILLS_BACKUP="$(ls -t "$(dirname "$0")/backups"/skills-backup-*.tar.gz | head -1)"

: "${DB_NAME:?PAPERCLIP_DB fehlt}"
: "${DB_USER:?POSTGRES_USER fehlt}"
: "${DB_PASSWORD:?POSTGRES_PASSWORD fehlt}"
: "${PUBLIC_HOST:?PAPERCLIP_PUBLIC_URL fehlt}"
