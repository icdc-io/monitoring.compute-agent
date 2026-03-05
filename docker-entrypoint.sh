#!/bin/bash
set -eu

echo "DEBUG Deploying custom queries..."
sleep 30

CUSTOM_QUERIES_DIR="/var/lib/zabbix/custom/queries"

if [ -d "$CUSTOM_QUERIES_DIR" ]; then
    # Copy only .sql files from mounted custom directory when present.
    cp -f "$CUSTOM_QUERIES_DIR"/*.sql /var/lib/zabbix/queries/ 2>/dev/null || true
fi

echo "DEBUG Starting Zabbix agent..."
sleep 30

# Run original entrypoint script
exec /usr/bin/docker-entrypoint.sh "$@"
