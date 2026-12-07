SELECT s.service_name, COUNT(sr.request_id) AS total_requests
FROM Services s
LEFT JOIN Service_Requests sr
  ON s.service_id = sr.service_id
GROUP BY s.service_id, s.service_name
ORDER BY total_requests DESC;
