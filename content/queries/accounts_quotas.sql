SELECT
    account,
    MAX(CASE WHEN quota_name = 'cpu_allocated' THEN value END) AS cpu_allocated,
    MAX(CASE WHEN quota_name = 'mem_allocated' THEN value / (1024 * 1024 * 1024) END) AS mem_allocated,
    MAX(CASE WHEN quota_name = 'storage_allocated' THEN value / (1024 * 1024 * 1024) END) AS storage_allocated
FROM (
    SELECT tenants.name as account, tenant_quotas.name as quota_name, tenant_quotas.value
    FROM tenants
    JOIN tenant_quotas ON tenant_quotas.tenant_id = tenants.id
) AS subquery
GROUP BY
    account;
