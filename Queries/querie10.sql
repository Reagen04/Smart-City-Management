SELECT c.citizens_id, c.full_name, sr.request_id, s.service_name,
ca.area_name, sr.request_date, sr.status, sr.description
FROM Citizens c
JOIN Service_Requests sr
  ON c.citizens_id = sr.citizens_id
JOIN Services s
  ON sr.service_id = s.service_id
JOIN City_Areas ca
  ON sr.area_id = ca.area_id
WHERE UPPER(c.full_name) = UPPER('Mehmet Yilmaz')
ORDER BY sr.request_date DESC;