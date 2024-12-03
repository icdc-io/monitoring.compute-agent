SELECT
  vm.name AS vm_name,
  vm.uid_ems AS vm_uid,
  sr.service_id AS service_id
FROM
  service_resources AS sr
  JOIN vms as vm ON sr.resource_id = vm.id
WHERE
  vm.id IN (
    SELECT
      resource_id
    FROM
      service_resources
    WHERE
      resource_type = 'VmOrTemplate'
  )
  AND vm.template = False
  AND vm.name NOT SIMILAR TO '(sys_%|okd%|orc%|ocp%|HostedEngine)' 
  AND (vm.ems_id IS NULL
  OR (vm.ems_id IS NULL AND vm.storage_id IS NOT NULL));