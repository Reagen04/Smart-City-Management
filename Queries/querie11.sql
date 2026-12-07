SELECT sr.request_id, c.full_name AS citizen_name, s.service_name,
d.department_name, sr.request_date,
CURRENT_DATE - sr.request_date AS days_waiting, sr.status
FROM Service_Requests sr
JOIN Citizens c
  ON sr.citizens_id = c.citizens_id
JOIN Services s
  ON sr.service_id = s.service_id
JOIN Departments d
  ON s.department_id = d.department_id
WHERE sr.status <> 'Completed'
  AND CURRENT_DATE - sr.request_date > 7
ORDER BY days_waiting DESC;