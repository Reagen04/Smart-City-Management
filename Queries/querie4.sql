SELECT sr.request_id, c.full_name AS citizen_name,
s.service_name, ca.area_name, ca.city_name, sr.request_date, sr.status
FROM Service_requests sr JOIN citizens c on sr.citizens_id = c.citizens_id
JOIN Services s ON sr.service_id = s.service_id
JOIN City_Areas ca ON sr.area_id = ca.area_id
ORDER BY sr.request_id;