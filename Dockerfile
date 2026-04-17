ARG CR_SERVER
ARG BASE_IMAGE

FROM ${CR_SERVER:-docker.io}/${BASE_IMAGE:-zabbix/zabbix-agent2:6.4-alpine-latest}

COPY content/queries /var/lib/zabbix/queries
COPY --chmod=0755 docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["/sbin/tini", "--", "/usr/local/bin/docker-entrypoint.sh"]
# NOTE: we have to specify default command as well, as we redefined entrypoint
CMD ["/usr/sbin/zabbix_agent2", "--foreground", "-c", "/etc/zabbix/zabbix_agent2.conf"]