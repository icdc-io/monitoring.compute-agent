SELECT COUNT(go.name) FROM generic_objects AS go
	JOIN generic_object_definitions AS god ON go.generic_object_definition_id = god.id 
        JOIN vms as vm ON vm.name = go.name 
	WHERE vm.template = true 
		AND vm.storage_id IS NOT NULL 
		AND vm.ems_id IS NOT NULL 
		AND god.name = 'Backup' 
		AND go.properties -> 'error' = 'true';
