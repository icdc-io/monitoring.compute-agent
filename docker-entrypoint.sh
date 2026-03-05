#!/bin/bash
set -eu

echo "Deploying custom queries..."

CUSTOM_QUERIES_DIR="/var/lib/zabbix/custom/queries"

if [ -d "$CUSTOM_QUERIES_DIR" ]; then
    # Copy only .sql files from mounted custom directory when present.
    cp -f "$CUSTOM_QUERIES_DIR"/*.sql /var/lib/zabbix/queries/ 2>/dev/null || true
fi

echo "Starting default entrypoint..."

# Run original entrypoint script
exec /usr/bin/docker-entrypoint.sh "$@"
