SELECT t.name, COUNT(nr.name) AS vpcs
FROM tenants t
LEFT OUTER JOIN cloud_tenants ct ON (
    t.source_type = 'CloudTenant' AND
    t.source_id = ct.id
)
LEFT OUTER JOIN network_routers nr ON (
    nr.cloud_tenant_id = ct.id
)
WHERE nr.id IS NOT NULL
GROUP BY t.name;