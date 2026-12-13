-- Create Index

CREATE INDEX idx_employee_name
ON employees(name);

--------------------------------------------------

-- Create Composite Index

CREATE INDEX idx_department_salary
ON employees(department, salary);

--------------------------------------------------

-- Query that benefits from index

SELECT *
FROM employees
WHERE name = 'Piyush';

--------------------------------------------------

-- Query using multiple indexed columns

SELECT *
FROM employees
WHERE department = 'IT'
AND salary > 50000;

--------------------------------------------------

-- Explain Query Plan

EXPLAIN
SELECT *
FROM employees
WHERE name = 'Piyush';

--------------------------------------------------

-- Count Employees

SELECT COUNT(*)
FROM employees;

--------------------------------------------------

-- Avoid Select *

SELECT id,
       name,
       salary
FROM employees;

--------------------------------------------------

-- Pagination

SELECT *
FROM employees
ORDER BY id
LIMIT 10 OFFSET 0;

--------------------------------------------------

-- Exists

SELECT *
FROM departments d
WHERE EXISTS
(
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.id
);

--------------------------------------------------

-- Not Exists

SELECT *
FROM departments d
WHERE NOT EXISTS
(
    SELECT 1
    FROM employees e
    WHERE e.department_id = d.id
);

--------------------------------------------------

-- Top Employee Per Department

WITH ranked_employees AS
(
    SELECT *,
           ROW_NUMBER() OVER
           (
               PARTITION BY department
               ORDER BY salary DESC
           ) AS rn
    FROM employees
)
SELECT *
FROM ranked_employees
WHERE rn = 1;
