SELECT
    ROUND(AVG(service_requests), 2) AS average_requests_per_service
FROM (
    SELECT
        s.service_id,
        COUNT(sr.request_id) AS service_requests
    FROM Services s
    LEFT JOIN Service_Requests sr
        ON s.service_id = sr.service_id
    GROUP BY s.service_id
) AS service_totals;
