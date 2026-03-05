ARG CR_SERVER
ARG BASE_IMAGE

FROM ${CR_SERVER:-docker.io}/${BASE_IMAGE:-zabbix/zabbix-agent2:6.4-alpine-latest}

COPY content/queries /var/lib/zabbix/queries
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

RUN chmod +x /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
