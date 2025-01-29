SELECT 
    COALESCE(AVG(EXTRACT(EPOCH FROM fulfilled_on - created_on)), 0) AS avg_time_seconds
FROM 
    miq_requests
WHERE 
    type = 'ServiceTemplateProvisionRequest'
    AND fulfilled_on IS NOT NULL
    AND created_on > date_trunc('hour', now()) - INTERVAL '1 hour';
