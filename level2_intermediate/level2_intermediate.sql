-- Inner Join

SELECT e.name,
       d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.id;

--------------------------------------------------

-- Left Join

SELECT e.name,
       d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.id;

--------------------------------------------------

-- Group By

SELECT department,
       COUNT(*)
FROM employees
GROUP BY department;

--------------------------------------------------

-- Average Salary

SELECT department,
       AVG(salary)
FROM employees
GROUP BY department;

--------------------------------------------------

-- Having

SELECT department,
       COUNT(*)
FROM employees
GROUP BY department
HAVING COUNT(*) > 5;
