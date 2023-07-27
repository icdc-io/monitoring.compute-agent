FROM docker.io/zabbix/zabbix-agent2:ol-latest
COPY content/queries /var/lib/zabbix/queries
