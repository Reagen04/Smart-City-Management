SELECT d.department_name, COUNT(sr.request_id) AS total_requests,
SUM(CASE WHEN sr.status = 'Completed' THEN 1 ELSE 0
  END) AS completed_requests,
SUM(CASE WHEN sr.status = 'Pending' THEN 1 ELSE 0
  END) AS pending_requests,
SUM(CASE WHEN sr.status = 'In Progress' THEN 1 ELSE 0
  END) AS ongoing_requests
FROM Departments d
JOIN Services s
  ON d.department_id = s.department_id
LEFT JOIN Service_Requests sr
  ON s.service_id = sr.service_id
GROUP BY d.department_id, d.department_name
ORDER BY completed_requests DESC;