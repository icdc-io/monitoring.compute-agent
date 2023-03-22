SELECT COUNT(*) FROM network_ports WHERE mac_address != 'router' AND mac_address != 'unknown' AND device_id IS NULL;
