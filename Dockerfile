# FROM docker.io/zabbix/zabbix-agent2:6.2-ol-latest
FROM zabbix/zabbix/zabbix-build-base
COPY content/queries /var/lib/zabbix/queries
