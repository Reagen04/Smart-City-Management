SELECT TO_CHAR(request_date, 'Month YYYY') AS request_month,
COUNT(request_id) AS total_requests
FROM Service_Requests
GROUP BY TO_CHAR(request_date, 'Month YYYY'),
EXTRACT(YEAR FROM request_date), EXTRACT(MONTH FROM request_date)
ORDER BY
EXTRACT(YEAR FROM request_date), EXTRACT(MONTH FROM request_date);

