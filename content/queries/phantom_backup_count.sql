SELECT COUNT(vm.name) FROM vms AS vm LEFT JOIN generic_objects AS go ON vm.name = go.name WHERE vm.template = true AND vm.name LIKE 'bkp_%' AND vm.storage_id IS NOT NULL;
