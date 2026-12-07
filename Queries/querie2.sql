SELECT
    SUM(CASE
        WHEN status = 'Completed' THEN 1
        ELSE 0
    END) AS completed_requests,

    SUM(CASE
        WHEN status = 'Pending' THEN 1
        ELSE 0
    END) AS pending_requests,

    SUM(CASE
        WHEN status = 'In Progress' THEN 1
        ELSE 0
    END) AS ongoing_requests

FROM Service_Requests;