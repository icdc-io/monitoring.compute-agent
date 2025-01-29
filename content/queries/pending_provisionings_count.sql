SELECT 
  COUNT(id) 
FROM 
  miq_requests 
WHERE 
  type = 'ServiceTemplateProvisionRequest' 
  AND request_state != 'finished' 
  AND status = 'Ok' 
  AND updated_on > date_trunc('hour', now()) - INTERVAL '2 hour';
