SELECT 
  vm.name,
  vm.id,
  vm.uid_ems
FROM vms vm
LEFT OUTER JOIN service_resources sr ON (
  sr.resource_type = 'VmOrTemplate' AND 
  sr.resource_id = vm.id
)
WHERE vm.template = False 
  AND ems_id IS NOT null
  AND storage_id IS NOT null
  AND vm.name NOT SIMILAR TO '(sys_%|okd%|orc%|ocp%|HostedEngine)'
  AND sr.resource_id IS NULL;