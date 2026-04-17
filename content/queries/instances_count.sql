SELECT 
  CASE
    WHEN name SIMILAR TO '(sys_%|okd%|orc%|ocp%|HostedEngine)' THEN 'system'
    ELSE 'customer'
  END AS purpose,
  COUNT(*)
FROM vms
WHERE template = false
  AND ems_id IS NOT null
  AND storage_id IS NOT null
GROUP BY purpose;
