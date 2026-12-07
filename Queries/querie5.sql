
SELECT request_id, citizens_id, service_id, request_date, description, status
FROM Service_Requests
WHERE status = 'Pending'
ORDER BY request_date DESC;