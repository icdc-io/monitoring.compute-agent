SELECT lifecycle_state, COUNT(*)
FROM services
WHERE retired <> true
  AND ancestry is null
GROUP BY lifecycle_state;

