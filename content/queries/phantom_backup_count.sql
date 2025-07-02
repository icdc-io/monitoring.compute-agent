SELECT COUNT(vm.name) FROM vms AS vm WHERE vm.template = true AND vm.name LIKE 'bkp_%' AND vm.storage_id IS NOT NULL AND vm.name NOT IN (SELECT name FROM generic_objects WHERE name LIKE 'bkp_%');
