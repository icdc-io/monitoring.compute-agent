-- active overdue requests
SELECT
    type,
    status,
    count(id)
FROM miq_requests
WHERE
    request_state = 'active' and
    created_on <= (NOW() - INTERVAL '2 hour');
GROUP BY
    type, status;
