SELECT 
    st.name AS template_name, 
    AVG(EXTRACT(EPOCH FROM mr.fulfilled_on - mr.created_on)) AS avg_time_seconds
FROM 
    miq_requests AS mr
JOIN 
    service_templates AS st 
ON 
    mr.source_id = st.id 
WHERE 
    mr.type = 'ServiceTemplateProvisionRequest' 
    AND mr.fulfilled_on IS NOT NULL
    AND mr.created_on > date_trunc('hour', now()) - INTERVAL '1 hour'
GROUP BY 
    st.name;
