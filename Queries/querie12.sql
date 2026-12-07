SELECT s.service_id, s.service_name, d.department_name,
COUNT(sr.request_id) AS total_requests
FROM Services s
JOIN Departments d
  ON s.department_id = d.department_id
LEFT JOIN Service_Requests sr
  ON s.service_id = sr.service_id
GROUP BY
s.service_id, s.service_name, d.department_name
ORDER BY total_requests DESC;
