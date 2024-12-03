SELECT 
  * 
FROM 
  miq_requests 
WHERE 
  type != 'ServiceTemplateProvisionRequest' 
  AND request_state = 'pending';