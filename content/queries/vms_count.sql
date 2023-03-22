SELECT COUNT(*) FROM vms WHERE template = false AND ems_id IS NOT null AND storage_id IS NOT null AND name NOT LIKE 'sys_cloudgw%' and name NOT LIKE 'okd%' AND name NOT LIKE 'ocp%';
