SELECT
    t.name as account,
    coalesce(cpu_q.value, 0) as cpu_quota,
    CEIL(coalesce(mem_q.value, 0) / (1024 * 1024 * 1024)) as mem_quota,
    CEIL(coalesce(storage_q.value, 0) / (1024 * 1024 * 1024)) as storage_quota,
    coalesce(resources.cpu_allocated, 0) as cpu_allocated,
    coalesce(resources.mem_allocated, 0) as mem_allocated,
    coalesce(resources.storage_allocated, 0) as storage_allocated,
    coalesce(resources.storage_provisioned, 0) as storage_provisioned, 
    coalesce(resources.vm_count, 0) as vm_count 
FROM tenants t
LEFT OUTER JOIN tenant_quotas cpu_q ON (cpu_q.tenant_id = t.id AND cpu_q.name = 'cpu_allocated')
LEFT OUTER JOIN tenant_quotas mem_q ON (mem_q.tenant_id = t.id AND mem_q.name = 'mem_allocated')
LEFT OUTER JOIN tenant_quotas storage_q ON (storage_q.tenant_id = t.id AND storage_q.name = 'storage_allocated')
LEFT OUTER JOIN
    (SELECT
        v.tenant_id,
        SUM(hw.cpu_total_cores) as cpu_allocated,
        CEIL(SUM(hw.memory_mb) / 1024) as mem_allocated,
	CEIL(SUM(d.size) / (1024 * 1024 * 1024)) as storage_allocated,
	CEIL(SUM(d.size_on_disk) / (1024 * 1024 * 1024)) as storage_provisioned,
	COUNT(v.id) as vm_count
    FROM vms v
    LEFT OUTER JOIN hardwares hw ON (hw.vm_or_template_id = v.id)
    LEFT OUTER JOIN disks d ON (d.hardware_id = hw.id)
    WHERE v.ems_id IS NOT NULL
        AND v.storage_id IS NOT NULL
        AND v.template = FALSE
        AND v.retired IS NULL
    GROUP BY v.tenant_id
    ) resources
    ON (resources.tenant_id = t.id)
WHERE t.divisible = TRUE;
