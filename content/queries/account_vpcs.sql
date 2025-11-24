select t.name, nr.name as vpc from tenants t
left outer join cloud_tenants ct ON (
    t.source_type = 'CloudTenant' AND
    t.source_id = ct.id
)
left outer join network_routers nr ON (
    nr.cloud_tenant_id = ct.id
)
where nr.id is not null
group by t.name;