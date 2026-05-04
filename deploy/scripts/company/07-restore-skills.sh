#!/usr/bin/env bash
set -euo pipefail
source ./00-env.sh

echo "→ Restore skills from backup: $SKILLS_BACKUP"

docker run --rm \
  -v "$PAPERCLIP_VOLUME":/paperclip \
  -v "$(dirname "$SKILLS_BACKUP")":/backup \
  alpine sh -lc "
    mkdir -p /paperclip/instances/default/skills
    tar -xzf /backup/$(basename "$SKILLS_BACKUP") -C /paperclip/instances/default/
    chown -R 1000:1000 /paperclip/instances/default/skills
"
