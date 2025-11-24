SELECT 
  id, type, EXTRACT(EPOCH FROM (now() - created_on))/3600 AS duration_hours
FROM 
  miq_requests 
WHERE 
  type != 'ServiceTemplateProvisionRequest' 
  AND request_state = 'pending';