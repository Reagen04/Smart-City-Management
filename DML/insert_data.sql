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

INSERT INTO City_Areas (area_name, city_name)
VALUES
('Küçük Kaymaklı', 'Lefkoşa'),
('Bellapais', 'Girne'),
('Dumlupınar', 'Gazimağusa');

INSERT INTO Citizens
(full_name, phone, email, area_id)
VALUES
('Mehmet Yildiz', '05334445566',
 'mehmet.yildiz@example.com', 1),

('Ayse Demir', '05336667788',
 'ayse.demir@example.com', 2),

('Emre Kaya', '05338889900',
 'emre.kaya@example.com', 3);

INSERT INTO Employees
(full_name, phone, department_id)
VALUES
('Ali Ozkan', '05331112233', 1),

('Fatma Arslan', '05332223344', 2),

('Can Yilmaz', '05333334455', 3);

INSERT INTO Services
(service_name, description, department_id)
VALUES
('Road Cleaning',
 'Cleaning and maintenance of public roads', 1),

('Public Transport',
 'Management of public transportation services', 2),

('Water Supply',
 'Management of water distribution services', 4);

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
(1, 2, 1, NULL, CURRENT_DATE,
 'Public transport delay reported', 'Pending'),

(2, 3, 2, 4, CURRENT_DATE,
 'Water supply interruption', 'In Progress'),

(3, 1, 3, 5, CURRENT_DATE,
 'Road cleaning required', 'Pending');
