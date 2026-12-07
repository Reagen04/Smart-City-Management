UPDATE Service_Requests
SET status = 'In Progress'
WHERE request_id = 1;

UPDATE Service_Requests
SET employee_id = 3
WHERE request_id = 2;

DELETE FROM Service_Requests
WHERE description = 'Temporary test request for deletion';

UPDATE Citizens
SET phone = '05335556677'
WHERE citizen_id = 1;

UPDATE Citizens
SET email = 'tyla.email@example.com'
WHERE citizen_id = 2;

UPDATE Employees
SET department_id = 2
WHERE employee_id = 1;

UPDATE Services
SET description = 'Regular maintenance and repair of public roads'
WHERE service_id = 1;

UPDATE Service_Requests
SET status = 'Completed'
WHERE request_id = 3;

DELETE FROM Service_Requests
WHERE request_id = 1;

DELETE FROM Service_Requests
WHERE request_id = 2;

DELETE FROM Service_Requests
WHERE request_id = 4;

DELETE FROM Service_Requests
WHERE request_id = 5;

DELETE FROM Service_Requests
WHERE request_id = 6;

