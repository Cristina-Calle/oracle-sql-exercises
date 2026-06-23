------------------------------------------------------------
-- FILE: 03_joins_practice.sql
-- PROYECT: Oracle SQL Exercises
-- DESCRIPCIÓN:
-- Ejemplos de relaciones entre tablas utilizando INNER JOIN y LEFT JOIN en un entorno corporativo simulado.
--
-- Tablas utilizadas:
-- - employees
-- - departments
-- - projects
--
-- Objetivo:
-- Comprender cómo obtener información relacionada entre varias tablas mediante conceptos de bases de datos relacionales.
------------------------------------------------------------


------------------------------------------------------------
-- CONSULTA 1
-- INFORMACIÓN DE EMPLEADOS Y DEPARTAMENTOS
--
-- Obtiene la información de cada empleado junto con
-- el departamento al que pertenece.
------------------------------------------------------------

SELECT
    e.employee_id,
    e.employee_name,
    d.department_name,
    e.salary
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id;


------------------------------------------------------------
-- CONSULTA 2
-- EMPLEADOS ORDENADOS POR DEPARTAMENTO
--
-- Muestra los empleados agrupados lógicamente según
-- su departamento.
------------------------------------------------------------

SELECT
    e.employee_name,
    d.department_name,
    e.salary
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
ORDER BY d.department_name;


------------------------------------------------------------
-- CONSULTA 3
-- EMPLEADOS Y PROYECTOS ASOCIADOS
--
-- Obtiene los empleados junto con el proyecto
-- asignado a su departamento.
------------------------------------------------------------

SELECT
    e.employee_name,
    d.department_name,
    p.project_name
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
INNER JOIN projects p
    ON d.department_id = p.department_id;


------------------------------------------------------------
-- CONSULTA 4
-- INFORME COMPLETO DE EMPLEADOS
--
-- Genera un informe completo incluyendo:
-- - Nombre del empleado
-- - Departamento
-- - Proyecto
-- - Salario
-- - Fecha de contratación
------------------------------------------------------------

SELECT
    e.employee_name,
    d.department_name,
    p.project_name,
    e.salary,
    e.hire_date
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
INNER JOIN projects p
    ON d.department_id = p.department_id
ORDER BY e.salary DESC;


------------------------------------------------------------
-- CONSULTA 5
-- EJEMPLO DE LEFT JOIN
--
-- LEFT JOIN devuelve todos los departamentos,
-- incluso si no tienen proyectos asignados.
--
-- ¡¡¡¡Este tipo de consulta resulta útil para detectar
-- relaciones incompletas o datos pendientes de asignar!!!!!
------------------------------------------------------------

SELECT
    d.department_name,
    p.project_name
FROM departments d
LEFT JOIN projects p
    ON d.department_id = p.department_id;

