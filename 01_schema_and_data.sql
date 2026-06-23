------------------------------------------------------------
-- FILE: 01_schema_and_data.sql
-- PROJECT: Oracle SQL Exercises
-- AUTOR: Cristina Calle
-- DESCRIPCIÓN:
-- Creación de tablas base para simulación de entorno HR
-- Incluye empleados y departamentos
------------------------------------------------------------


------------------------------------------------------------
-- LIMPIEZA DE TABLAS (si existen)
------------------------------------------------------------

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE employees';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE departments';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

------------------------------------------------------------
-- CREACIÓN DE TABLA DEPARTMENTS
------------------------------------------------------------

CREATE TABLE departments (
    department_id NUMBER PRIMARY KEY,
    department_name VARCHAR2(50) NOT NULL
);

------------------------------------------------------------
-- CREACIÓN DE TABLA EMPLOYEES
------------------------------------------------------------

CREATE TABLE employees (
    employee_id NUMBER PRIMARY KEY,
    employee_name VARCHAR2(50) NOT NULL,
    department_id NUMBER,
    salary NUMBER(10,2),
    hire_date DATE,
    
    CONSTRAINT fk_department
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);

------------------------------------------------------------
-- CREACIÓN DE TABLA PROJECTS
------------------------------------------------------------
CREATE TABLE projects (
    project_id NUMBER PRIMARY KEY,
    project_name VARCHAR2(100),
    department_id NUMBER,
    
    CONSTRAINT fk_project_department
    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);


------------------------------------------------------------
-- INSERT DATA: DEPARTMENTS
------------------------------------------------------------

INSERT INTO departments VALUES (1, 'IT');
INSERT INTO departments VALUES (2, 'HR');
INSERT INTO departments VALUES (3, 'Finance');
INSERT INTO departments VALUES (4, 'Sales');

------------------------------------------------------------
-- INSERT DATA: EMPLOYEES
------------------------------------------------------------

INSERT INTO employees VALUES (1, 'Ana Torres', 1, 2500, TO_DATE('2022-01-10','YYYY-MM-DD'));
INSERT INTO employees VALUES (2, 'Luis Martín', 2, 1800, TO_DATE('2021-05-12','YYYY-MM-DD'));
INSERT INTO employees VALUES (3, 'Marta López', 1, 3200, TO_DATE('2020-03-01','YYYY-MM-DD'));
INSERT INTO employees VALUES (4, 'Pedro García', 3, 2700, TO_DATE('2019-07-22','YYYY-MM-DD'));
INSERT INTO employees VALUES (5, 'Laura Sánchez', 1, 2100, TO_DATE('2023-09-15','YYYY-MM-DD'));
INSERT INTO employees VALUES (6, 'David Ruiz', 4, 2000, TO_DATE('2022-11-03','YYYY-MM-DD'));


------------------------------------------------------------
-- INSERT DATA: PROJECTS
------------------------------------------------------------
INSERT INTO projects VALUES (1, 'Cloud Migration', 1);
INSERT INTO projects VALUES (2, 'HR System Upgrade', 2);
INSERT INTO projects VALUES (3, 'Financial Reporting Tool', 3);
INSERT INTO projects VALUES (4, 'CRM Implementation', 4);

------------------------------------------------------------
-- CONFIRMACION
------------------------------------------------------------

COMMIT;