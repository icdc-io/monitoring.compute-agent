FROM zabbix/zabbix-agent2
RUN mkdir /var/lib/zabbix/queries
COPY content/queries /var/lib/zabbix/queries
