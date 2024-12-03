SELECT 
  name, 
  uid_ems 
FROM 
  vms 
WHERE 
  id NOT IN (
    SELECT 
      resource_id 
    FROM 
      service_resources AS sr 
    WHERE 
      sr.resource_type = 'VmOrTemplate'
  ) 
  AND template = False 
  AND name NOT SIMILAR TO '(sys_%|okd%|orc%|ocp%|HostedEngine)';