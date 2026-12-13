-- Select all employees

SELECT *
FROM employees;

--------------------------------------------------

-- Select specific columns

SELECT id,
       name
FROM employees;

--------------------------------------------------

-- Filter rows

SELECT *
FROM employees
WHERE salary > 50000;

--------------------------------------------------

-- Distinct values

SELECT DISTINCT department
FROM employees;

--------------------------------------------------

-- Sort data

SELECT *
FROM employees
ORDER BY salary DESC;

--------------------------------------------------

-- Limit records

SELECT *
FROM employees
LIMIT 5;

--------------------------------------------------

-- IN operator

SELECT *
FROM employees
WHERE department IN ('IT', 'HR');

--------------------------------------------------

-- BETWEEN

SELECT *
FROM employees
WHERE salary BETWEEN 50000 AND 80000;

--------------------------------------------------

-- LIKE

SELECT *
FROM employees
WHERE name LIKE 'P%';

--------------------------------------------------

-- NULL values

SELECT *
FROM employees
WHERE manager_id IS NULL;
