SELECT queue_name, count(*)
FROM miq_queue
GROUP BY queue_name;