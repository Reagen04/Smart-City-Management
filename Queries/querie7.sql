
SELECT
  ca.area_name,
  ca.city_name,
  COUNT(c.citizens_id) AS total_citizens
FROM City_Areas ca
LEFT JOIN Citizens c
  ON ca.area_id = c.area_id
GROUP BY
  ca.area_id,
  ca.area_name,
  ca.city_name
ORDER BY total_citizens DESC;
