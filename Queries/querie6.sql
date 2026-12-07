SELECT sr.request_id, c.full_name AS citizen_name, s.service_name,
e.full_name AS employee_name, d.department_name, sr.request_date, sr.status
FROM Service_Requests sr
JOIN Citizens c
  ON sr.citizens_id = c.citizens_id
JOIN Services s
  ON sr.service_id = s.service_id
LEFT JOIN Employees e
  ON sr.employee_id = e.employee_id
LEFT JOIN Departments d
  ON e.department_id = d.department_id
ORDER BY sr.request_id;