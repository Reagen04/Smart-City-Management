SELECT ca.area_name,ca.city_name,
  COUNT(sr.request_id) AS total_requests,
  COUNT(DISTINCT sr.citizens_id) AS citizens_who_submitted_requests
FROM City_Areas ca
LEFT JOIN Service_Requests sr
  ON ca.area_id = sr.area_id
GROUP BY
ca.area_id, ca.area_name, ca.city_name
ORDER BY total_requests DESC;
