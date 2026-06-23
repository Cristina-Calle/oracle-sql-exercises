------------------------------------------------------------
-- FILE: 02_select_filters.sql
-- PROJECT: Oracle SQL Exercises
-- DESCRIPCION:
-- Consultas básicas tipo empresa (SELECT + WHERE + ORDER BY)
------------------------------------------------------------

------------------------------------------------------------
-- 1. VER TODOS LOS EMPLEADOS
------------------------------------------------------------

SELECT * FROM employees;

------------------------------------------------------------
-- 2. EMPLEADOS DEL DEPARTAMENTO IT
------------------------------------------------------------

SELECT 
    employee_name,
    department_id,
    salary
FROM employees
WHERE department_id = 1;

------------------------------------------------------------
-- 3. EMPLEADOS CON SALARIO MAYOR A 2500
------------------------------------------------------------

SELECT 
    employee_name,
    salary
FROM employees
WHERE salary > 2500
ORDER BY salary DESC;

------------------------------------------------------------
-- 4. EMPLEADOS ORDENADOS POR SALARIO (DESCENDENTE)
------------------------------------------------------------

SELECT 
    employee_name,
    department_id,
    salary
FROM employees
ORDER BY salary DESC;

------------------------------------------------------------
-- 5. EMPLEADOS CONTRATADOS DESPUÉS DE 2021
------------------------------------------------------------

SELECT 
    employee_name,
    hire_date
FROM employees
WHERE hire_date > TO_DATE('2021-01-01','YYYY-MM-DD')
ORDER BY hire_date DESC;

------------------------------------------------------------
-- 6. EMPLEADOS CON SALARIO ENTRE RANGO (CASO REAL HR)
------------------------------------------------------------

SELECT 
    employee_name,
    salary
FROM employees
WHERE salary BETWEEN 2000 AND 3000
ORDER BY salary;

------------------------------------------------------------
-- 7. SIMULACIÓN SOPORTE IT (FILTRO POR DEPARTAMENTO + SALARIO)
------------------------------------------------------------

SELECT 
    employee_name,
    department_id,
    salary
FROM employees
WHERE department_id = 1
AND salary > 2200;