SELECT go.name,
  go.properties -> 'status' as status,
  EXTRACT(EPOCH FROM(now() - go.updated_at))/3600 as duration_hours
FROM generic_objects AS go
JOIN generic_object_definitions AS god ON go.generic_object_definition_id = god.id
WHERE god.name = 'Restore'
  AND go.properties -> 'status' NOT IN ('"undo_restored_vm"', '"save_restored_vm"');