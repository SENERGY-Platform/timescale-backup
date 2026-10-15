#!/bin/bash
set -e

export END=$(date -I)

echo "Creating backup with max rate of ${MAX_RATE}"
pg_basebackup -Ft -z -D /backups/$END/$PGHOST -P -r $MAX_RATE

rm -rf /backups/$(date -I -d "$COPIES days ago")
