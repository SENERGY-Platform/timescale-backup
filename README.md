# timescale-backup

Nightly physical backup of the SENERGY TimescaleDB with `pg_basebackup`, run as a Kubernetes CronJob.

Each run writes a compressed tar backup to `/backups/<date>/<PGHOST>` and deletes the backup from `COPIES` days ago.

| Variable | Meaning |
|---|---|
| `PGHOST`, `PGUSER`, `PGPASSWORD` | Connection, read by `pg_basebackup` |
| `MAX_RATE` | Transfer limit in kB/s (`pg_basebackup -r`), default `30000` |
| `COPIES` | Number of daily backups to keep |

The client major version must match the server (PostgreSQL 17).
