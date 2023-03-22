SELECT COUNT (*) FROM miq_queue WHERE deliver_on <= (NOW() - INTERVAL '1 hour');
