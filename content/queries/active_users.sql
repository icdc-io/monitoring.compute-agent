SELECT COUNT(*) FROM users WHERE updated_on >= now() - interval '5 minutes';
