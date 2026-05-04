#!/usr/bin/env bash
set -euo pipefail
source ./00-env.sh

echo "→ Create DB if not exists: $DB_NAME"

docker exec -e PGPASSWORD="$DB_PASSWORD" "$DB_CONTAINER" \
  psql -U "$DB_USER" -d postgres -tc \
  "SELECT 1 FROM pg_database WHERE datname = '$DB_NAME'" \
  | grep -q 1 \
  || docker exec -e PGPASSWORD="$DB_PASSWORD" "$DB_CONTAINER" \
    psql -U "$DB_USER" -d postgres -c \
    "CREATE DATABASE $DB_NAME;"
