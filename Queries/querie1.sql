SELECT
    sr.request_id,
    c.full_name AS citizen_name,
    s.service_name,
    sr.request_date,
    CURRENT_DATE - sr.request_date AS days_waiting,
    sr.status
FROM Service_Requests sr
JOIN Citizens c
    ON sr.citizens_id = c.citizens_id
JOIN Services s
    ON sr.service_id = s.service_id
WHERE sr.status <> 'Completed'
ORDER BY days_waiting DESC;







































