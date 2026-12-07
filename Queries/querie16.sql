SELECT c.citizens_id, c.full_name, COUNT(sr.request_id) AS total_requests
FROM Citizens c
JOIN Service_Requests sr
  ON c.citizens_id = sr.citizens_id
GROUP BY c.citizens_id, c.full_name
HAVING COUNT(sr.request_id) > (
  SELECT AVG(request_total)
  FROM (
    SELECT COUNT(*) AS request_total
    FROM Service_Requests
    GROUP BY citizens_id
  ) AS citizen_totals
)
ORDER BY total_requests DESC;