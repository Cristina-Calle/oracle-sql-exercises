------------------------------------------------------------
-- FILE: 04_business_cases.sql
-- PROYECT: Oracle SQL Exercises
-- DESCRIPCIÓN:
-- Casos prácticos basados en peticiones reales de empresa simulando solicitudes de RRHH, IT y análisis de negocio.
------------------------------------------------------------


------------------------------------------------------------
-- CASO 1 (RRHH)
-- "Necesitamos saber qué empleados ganan más de 2500€"
------------------------------------------------------------

SELECT
    employee_name,
    salary
FROM employees
WHERE salary > 2500
ORDER BY salary DESC;


------------------------------------------------------------
-- CASO 2 (RRHH)
-- "Queremos ver empleados ordenados por antigüedad"
------------------------------------------------------------

SELECT
    employee_name,
    hire_date
FROM employees
ORDER BY hire_date ASC;


------------------------------------------------------------
-- CASO 3 (IT SUPPORT)
-- "Mostrar empleados del departamento IT con su salario"
------------------------------------------------------------

SELECT
    e.employee_name,
    d.department_name,
    e.salary
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
WHERE d.department_name = 'IT';


------------------------------------------------------------
-- CASO 4 (FINANZAS)
-- "Calcular salario medio por departamento"
------------------------------------------------------------

SELECT
    d.department_name,
    AVG(e.salary) AS average_salary
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
GROUP BY d.department_name
ORDER BY average_salary DESC;


------------------------------------------------------------
-- CASO 5 (MANAGEMENT)
-- "Listado completo de empleados con departamento y proyecto"
------------------------------------------------------------

SELECT
    e.employee_name,
    d.department_name,
    p.project_name,
    e.salary
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
JOIN projects p
    ON d.department_id = p.department_id
ORDER BY d.department_name;


------------------------------------------------------------
-- CASO 6 (CONTROL DE DATOS)
-- "Detectar empleados con salario bajo (posible revisión)"
------------------------------------------------------------

SELECT
    employee_name,
    salary
FROM employees
WHERE salary < 2000
ORDER BY salary ASC;


