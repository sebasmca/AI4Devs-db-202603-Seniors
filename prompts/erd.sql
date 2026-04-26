-- Generado a partir de prompts/erd.md (diagrama ER en Mermaid).
-- PostgreSQL: tablas en snake_case según entidades del ERD.

-- Raíz sin dependencias
CREATE TABLE company (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE interview_flow (
    id SERIAL PRIMARY KEY,
    description VARCHAR(500) NOT NULL
);

CREATE TABLE interview_type (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT
);

-- Depende de company
CREATE TABLE employee (
    id SERIAL PRIMARY KEY,
    company_id INTEGER NOT NULL REFERENCES company (id) ON UPDATE CASCADE ON DELETE RESTRICT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    role VARCHAR(100) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

-- Depende de interview_flow e interview_type
CREATE TABLE interview_step (
    id SERIAL PRIMARY KEY,
    interview_flow_id INTEGER NOT NULL REFERENCES interview_flow (id) ON UPDATE CASCADE ON DELETE CASCADE,
    interview_type_id INTEGER NOT NULL REFERENCES interview_type (id) ON UPDATE CASCADE ON DELETE RESTRICT,
    name VARCHAR(255) NOT NULL,
    order_index INTEGER NOT NULL
);

-- Depende de company e interview_flow (1:1 posición–flujo: un flujo solo asignado a una posición)
CREATE TABLE position (
    id SERIAL PRIMARY KEY,
    company_id INTEGER NOT NULL REFERENCES company (id) ON UPDATE CASCADE ON DELETE RESTRICT,
    interview_flow_id INTEGER NOT NULL UNIQUE REFERENCES interview_flow (id) ON UPDATE CASCADE ON DELETE RESTRICT,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) NOT NULL,
    is_visible BOOLEAN NOT NULL DEFAULT TRUE,
    location VARCHAR(255),
    job_description TEXT,
    requirements TEXT,
    responsibilities TEXT,
    salary_min NUMERIC(14, 2),
    salary_max NUMERIC(14, 2),
    employment_type VARCHAR(100),
    benefits TEXT,
    company_description TEXT,
    application_deadline DATE,
    contact_info VARCHAR(500)
);

CREATE TABLE candidate (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    address VARCHAR(500)
);

CREATE TABLE application (
    id SERIAL PRIMARY KEY,
    position_id INTEGER NOT NULL REFERENCES position (id) ON UPDATE CASCADE ON DELETE CASCADE,
    candidate_id INTEGER NOT NULL REFERENCES candidate (id) ON UPDATE CASCADE ON DELETE RESTRICT,
    application_date DATE NOT NULL,
    status VARCHAR(50) NOT NULL,
    notes TEXT
);

CREATE TABLE interview (
    id SERIAL PRIMARY KEY,
    application_id INTEGER NOT NULL REFERENCES application (id) ON UPDATE CASCADE ON DELETE CASCADE,
    interview_step_id INTEGER NOT NULL REFERENCES interview_step (id) ON UPDATE CASCADE ON DELETE RESTRICT,
    employee_id INTEGER NOT NULL REFERENCES employee (id) ON UPDATE CASCADE ON DELETE RESTRICT,
    interview_date DATE NOT NULL,
    result VARCHAR(100),
    score INTEGER,
    notes TEXT
);

CREATE INDEX idx_employee_company_id ON employee (company_id);
CREATE INDEX idx_interview_step_flow_id ON interview_step (interview_flow_id);
CREATE INDEX idx_interview_step_type_id ON interview_step (interview_type_id);
CREATE INDEX idx_position_company_id ON position (company_id);
CREATE INDEX idx_application_position_id ON application (position_id);
CREATE INDEX idx_application_candidate_id ON application (candidate_id);
CREATE INDEX idx_interview_application_id ON interview (application_id);
CREATE INDEX idx_interview_step_id ON interview (interview_step_id);
CREATE INDEX idx_interview_employee_id ON interview (employee_id);
