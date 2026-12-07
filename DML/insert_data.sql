INSERT INTO Service_Requests
(
    citizen_id,
    service_id,
    area_id,
    employee_id,
    request_date,
    description,
    status
)
VALUES
(
    1,
    1,
    1,
    NULL,
    CURRENT_DATE,
    'Temporary test request for deletion',
    'Pending'
);

INSERT INTO Citizens (full_name, phone, email, area_id)
VALUES ('Ahmet Demir', '05331234567', 'ahmet.demir@example.com', 1);

INSERT INTO Departments (department_name, phone)
VALUES ('Public Safety', '03921234567');

INSERT INTO Employees (full_name, phone, department_id)
VALUES ('Mustafa Kaya', '05339876543', 1);

INSERT INTO Services (service_name, description, department_id)
VALUES ('Street Lighting', 'Maintenance of public street lights', 3);

INSERT INTO Service_Requests
(citizen_id, service_id, area_id, employee_id, request_date, description, status)
VALUES
(1, 1, 1, NULL, CURRENT_DATE,
 'Street light not working near the main road', 'Pending');
