#!/bin/bash
set -e

export END=$(date -I)

echo "Creating backup with max rate of ${MAX_RATE}"
pg_basebackup -Ft -z -D /backups/$END/$PGHOST -P -r $MAX_RATE

# remove every backup that is COPIES days or older, so that one skipped run leaves nothing behind
cutoff=$(date -I -d "$COPIES days ago")
for d in /backups/????-??-??; do
  if [ -d "$d" ] && [[ ! "$(basename "$d")" > "$cutoff" ]]; then
    rm -rf "$d"
  fi
done
