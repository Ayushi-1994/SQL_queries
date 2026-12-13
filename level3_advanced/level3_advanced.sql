-- Above Average Salary

SELECT *
FROM employees
WHERE salary >
(
    SELECT AVG(salary)
    FROM employees
);

--------------------------------------------------

-- CTE

WITH employee_cte AS
(
    SELECT *
    FROM employees
)
SELECT *
FROM employee_cte;

--------------------------------------------------

-- CASE

SELECT name,
       salary,
       CASE
           WHEN salary > 70000 THEN 'HIGH'
           WHEN salary > 50000 THEN 'MEDIUM'
           ELSE 'LOW'
       END AS category
FROM employees;

--------------------------------------------------

-- UNION

SELECT name
FROM permanent_employees

UNION

SELECT name
FROM contract_employees;
