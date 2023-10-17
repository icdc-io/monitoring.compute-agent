# Compute Agent for Zabbix

Compute agent send specific application metrics to Zabbix server.

## Configure autoregistration

In Zabbix create host auto-registration action with host pattern `^compute-` and steps:

- Add host
- Add to host group: `Compute app`
- Link to template: `Compute app > Cloud Compute`
- Enable host

## Configure access to database

Prepare password for `zabbix` monitoring user:

1. Take password value from `pass_zabbix_monitor` item
2. Generate md5sum from it to generate `ZBX_DB_PASSWORD` value which will be also used in `ConfigMap` in Compute.

```
echo -n "$pass_zabbix_monitor" | md5sum
```

Run psql in `postgres` container of Compute app:

```
psql vmdb_production
```

```sql
CREATE USER zabbix WITH PASSWORD '$ZBX_DB_PASSWORD';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO zabbix;
```

## Deploy in Openshift

Go to `Compute` project and run:

```bash
oc process -f compute-agent.yml -p ZBX_DB_PASSWORD=$ZBX_DB_PASSWORD | oc apply -f -
```
