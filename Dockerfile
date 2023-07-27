FROM zabbix/zabbix-agent2:6.0-centos-latest
RUN mkdir /var/lib/zabbix/queries
COPY content/queries /var/lib/zabbix/queries
