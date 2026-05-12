# Compute Agent for Zabbix

A Docker-based Zabbix Agent 2 extension that monitors **Compute** service infrastructure by executing custom SQL queries against the ManageIQ PostgreSQL database and forwarding the results as metrics to a Zabbix server.

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Requirements](#requirements)
- [Getting Started](#getting-started)
  - [Build the Image](#build-the-image)
  - [Configure Database Access](#configure-database-access)
  - [Configure Zabbix Auto-registration](#configure-zabbix-auto-registration)
  - [Deploy on OpenShift](#deploy-on-openshift)
- [Monitored Metrics](#monitored-metrics)
- [Customizing Queries at Runtime](#customizing-queries-at-runtime)
- [Development](#development)
- [Project Structure](#project-structure)
- [License](#license)

---

## Overview

This agent is a thin Docker wrapper around the official **Zabbix Agent 2 6.4** image. It ships 20 pre-built SQL queries that are run against ManageIQ's `vmdb_production` database to expose application-level health and capacity metrics that are not available through standard OS or infrastructure monitoring.

## Features

- **Resource quotas** — CPU, memory, and storage allocation vs. quota per tenant/account
- **Queue health** — queue depth, overdue jobs, and stale pending requests
- **Backup & restore status** — tracks backup/restore state, phantom backups, and oVirt-specific failures
- **Service lifecycle** — orphaned VMs, services with deleted VMs, retirement errors, provisioning times
- **Network** — VPC counts, orphan ports
- **Activity** — active users, active DB connections, average provisioning duration by template
- **Runtime query hot-fix** — mount a volume to override any bundled SQL file without rebuilding the image

## Requirements

| Component | Version |
|-----------|---------|
| Docker / Podman | 20+ |
| Zabbix Server | 6.4 |
| ManageIQ PostgreSQL | `vmdb_production` database (read access) |
| OpenShift (for production deploy) | 4.x |

## Getting Started

### Build the Image

```bash
docker build \
  --build-arg CR_SERVER=docker.io \
  --build-arg BASE_IMAGE=zabbix/zabbix-agent2:6.4-alpine-latest \
  -t compute-agent:latest .
```

| Build Arg | Default | Description |
|-----------|---------|-------------|
| `CR_SERVER` | `docker.io` | Container registry mirror/proxy |
| `BASE_IMAGE` | `zabbix/zabbix-agent2:6.4-alpine-latest` | Base Zabbix Agent 2 image |

### Configure Database Access

The agent connects to ManageIQ's PostgreSQL database using a dedicated read-only `zabbix` user.

**1. Derive the password**

The password is an MD5 hash of the ManageIQ `pass_zabbix_monitor` secret:

```bash
ZBX_DB_PASSWORD=$(echo -n "$pass_zabbix_monitor" | md5sum | awk '{print $1}')
```

**2. Create the database user**

Open a `psql` session inside the Compute app's `postgres` container:

```bash
psql vmdb_production
```

```sql
CREATE USER zabbix WITH PASSWORD '<ZBX_DB_PASSWORD>';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO zabbix;
```

### Configure Zabbix Auto-registration

In the Zabbix web UI, create a **host auto-registration action** with the following settings:

| Field | Value |
|-------|-------|
| Host name like | `^compute-` |
| **Step 1** | Add host |
| **Step 2** | Add to host group: `Compute app` |
| **Step 3** | Link to template: `Compute app > Cloud Compute` |
| **Step 4** | Enable host |

### Deploy on OKD

From within the `Compute` project namespace:

```bash
oc process -f compute-agent.yml -p ZBX_DB_PASSWORD=$ZBX_DB_PASSWORD | oc apply -f -
```

## Monitored Metrics

| Query file | What it measures |
|---|---|
| `account_quotas.sql` | CPU / memory / storage quota vs. actual allocation per tenant |
| `account_vpcs.sql` | VPC count per account |
| `instances_count.sql` | VM count by purpose (system vs. customer) |
| `queue_length.sql` | Job count by queue name |
| `pending_requests.sql` | Pending provisioning requests and wait duration |
| `overdue_jobs.sql` | Queue items overdue by 1 hour or more |
| `stale_requests.sql` | Active requests running longer than 2 hours |
| `backups_by_state.sql` | Backup counts and duration by state |
| `restores_by_state.sql` | Restore operation counts by state |
| `phantom_backups.sql` | Backup records with no corresponding DB entry |
| `broken_backups_ovirt.sql` | Failed backups on oVirt infrastructure |
| `instance_groups_by_state.sql` | Service instances grouped by lifecycle state |
| `orphan_instances.sql` | VMs not linked to any service |
| `service_with_deleted_vm.sql` | Services whose underlying VM was deleted |
| `vpc_orphan_ports.sql` | Network ports with no device assignment |
| `retirement_error.sql` | Services stuck in error retirement state |
| `active_users.sql` | Users active in the last 5 minutes |
| `active_processes.sql` | Active PostgreSQL connections |
| `avg_provision_time.sql` | Average service provisioning time in the last hour |
| `avg_provision_time_by_template.sql` | Average provision time grouped by template |

## Customizing Queries at Runtime

To override a bundled SQL file without rebuilding the image, mount a directory of replacement `.sql` files to `/var/lib/zabbix/custom/queries`:

```bash
docker run \
  -v /path/to/my-queries:/var/lib/zabbix/custom/queries:ro \
  compute-agent:latest
```

At container startup the entrypoint copies every `.sql` file from the custom directory over the bundled ones, then starts the agent. Only files that are present in the custom directory are overridden; all other bundled queries remain unchanged.

## Development

### Pre-commit hooks

The repository uses [pre-commit](https://pre-commit.com) to enforce code hygiene before every commit. Install it once after cloning:

```bash
pip install pre-commit
pre-commit install
```

The following hooks run on every commit:

| Hook | What it does |
|------|-------------|
| `autoupdate-gitleaks` | Keeps the gitleaks hook pinned to its latest release |
| `end-of-file-fixer` | Ensures every file ends with a newline |
| `gitleaks` | Scans the git history for accidentally committed secrets |

To run all hooks manually against the full repository:

```bash
pre-commit run --all-files
```

> **Note:** The `gitleaks` hook reads its rule overrides from `.gitleaks.toml` when that file is present. Create it to suppress false positives specific to this project.

## Project Structure

```
compute-agent/
├── Dockerfile                          # Builds the agent image
├── docker-entrypoint.sh               # Handles query hot-fix and launches Zabbix Agent 2
├── LICENSE                            # MIT
├── README.md
└── content/
    └── queries/                        # SQL monitoring queries
```

## License

[MIT](LICENSE) — Copyright (c) 2026 IBA Group a.s.
