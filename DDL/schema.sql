
CREATE TABLE City_Areas
(
    area_id INTEGER GENERATED ALWAYS AS IDENTITY,
    area_name VARCHAR(100) NOT NULL,
    city_name VARCHAR(100) NOT NULL,
    CONSTRAINT pk_area_id PRIMARY KEY(area_id)
);

CREATE TABLE Citizens
(
    citizens_id INTEGER GENERATED ALWAYS AS IDENTITY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100) UNIQUE,
    area_id INTEGER NOT NULL,
    CONSTRAINT pk_citizen_id PRIMARY KEY(citizens_id),
    CONSTRAINT fk_area_id FOREIGN KEY(area_id)
        REFERENCES City_Areas(area_id)
);

CREATE TABLE Departments
(
    department_id INTEGER GENERATED ALWAYS AS IDENTITY,
    department_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    CONSTRAINT pk_department_id PRIMARY KEY(department_id)
);

CREATE TABLE Employees
(
    employee_id INTEGER GENERATED ALWAYS AS IDENTITY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    department_id INTEGER NOT NULL,
    CONSTRAINT pk_employee_id PRIMARY KEY(employee_id),
    CONSTRAINT fk_department_id FOREIGN KEY(department_id)
        REFERENCES Departments(department_id)
);

CREATE TABLE Services
(
    service_id INTEGER GENERATED ALWAYS AS IDENTITY,
    service_name VARCHAR(100) NOT NULL,
    description VARCHAR(225),
    department_id INTEGER NOT NULL,
    CONSTRAINT pk_service_id PRIMARY KEY(service_id),
    CONSTRAINT fk_department_id FOREIGN KEY(department_id)
        REFERENCES Departments(department_id)
);

CREATE TABLE Service_Requests
(
    request_id INTEGER GENERATED ALWAYS AS IDENTITY,
    citizens_id INTEGER NOT NULL,
    service_id INTEGER NOT NULL,
    area_id INTEGER NOT NULL,
    employee_id INTEGER,
    request_date DATE NOT NULL DEFAULT CURRENT_DATE,
    description VARCHAR(255),
    status VARCHAR(30) NOT NULL DEFAULT 'Pending'
        CHECK (status IN ('Pending', 'In Progress', 'Completed')),

    CONSTRAINT pk_request_id PRIMARY KEY(request_id),

    CONSTRAINT fk_citizen_id FOREIGN KEY(citizens_id)
        REFERENCES Citizens(citizens_id),

    CONSTRAINT fk_service_id FOREIGN KEY(service_id)
        REFERENCES Services(service_id),

    CONSTRAINT fk_area_id FOREIGN KEY(area_id)
        REFERENCES City_Areas(area_id),

    CONSTRAINT fk_employee_id FOREIGN KEY(employee_id)
        REFERENCES Employees(employee_id)
);
