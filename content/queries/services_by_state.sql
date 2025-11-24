SELECT lifecycle_state, COUNT(*) as services
FROM services
WHERE retired <> true
  AND ancestry is null
GROUP BY lifecycle_state;

