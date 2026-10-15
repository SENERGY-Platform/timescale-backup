FROM postgres:17.10-alpine3.24
LABEL org.opencontainers.image.source=https://github.com/SENERGY-Platform/timescale-backup
# date -d "N days ago" in backup.sh needs GNU date
RUN apk add --no-cache bash coreutils
# kB/s for pg_basebackup -r
ENV MAX_RATE=30000
WORKDIR /
COPY backup.sh /backup.sh
ENTRYPOINT ["/bin/bash", "./backup.sh"]
