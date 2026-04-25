#!/bin/bash
set -e

ENV_FILE="${ENV_FILE:-/opt/binaryca/.env}"

if [ -f "$ENV_FILE" ]; then
  set -a
  source "$ENV_FILE"
  set +a
else
  echo "ERROR: .env file not found at $ENV_FILE"
  exit 1
fi

DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_ROOT="${BACKUP_ROOT:-/opt/backups/binaryca}"
TMP_DIR="$BACKUP_ROOT/tmp_$DATE"
FINAL_ARCHIVE="$BACKUP_ROOT/binaryca_backup_$DATE.tar.gz"

POSTGRES_CONTAINER="${POSTGRES_CONTAINER:-binaryca-db}"
POSTGRES_USER="${POSTGRES_USER:-binaryca}"

N8N_DB="${N8N_DB:-binaryca_n8n_db}"
CORE_DB="${CORE_DB:-binaryca_core_db}"

mkdir -p "$TMP_DIR"

echo "Creating PostgreSQL backups..."

docker exec "$POSTGRES_CONTAINER" pg_dump -U "$POSTGRES_USER" "$N8N_DB" > "$TMP_DIR/${N8N_DB}.sql"
docker exec "$POSTGRES_CONTAINER" pg_dump -U "$POSTGRES_USER" "$CORE_DB" > "$TMP_DIR/${CORE_DB}.sql"

echo "Backing up /opt/binaryca..."

tar --exclude="/opt/binaryca/certbot" \
    -czf "$TMP_DIR/binaryca_files.tar.gz" \
    /opt/binaryca

echo "Creating final archive..."

cd "$BACKUP_ROOT"
tar -czf "$FINAL_ARCHIVE" "$(basename "$TMP_DIR")"

rm -rf "$TMP_DIR"

echo "Cleaning old backups..."

find "$BACKUP_ROOT" -name "binaryca_backup_*.tar.gz" -type f -mtime +7 -delete

echo "Backup finished:"
echo "$FINAL_ARCHIVE"
