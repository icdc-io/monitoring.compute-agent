#!/bin/sh
set -eu

CUSTOM_QUERIES_DIR="/var/lib/zabbix/custom/queries"
QUERIES_DIR="/var/lib/zabbix/queries"

if [ -d "$CUSTOM_QUERIES_DIR" ]; then
    mkdir -p "$QUERIES_DIR"
    # Copy only .sql files from mounted custom directory when present.
    find "$CUSTOM_QUERIES_DIR" -maxdepth 1 -type f -name '*.sql' -exec cp -f {} "$QUERIES_DIR"/ \;
fi

# Run original entrypoint script
exec /usr/bin/docker-entrypoint.sh "$@"
