-- Row Number

SELECT *,
       ROW_NUMBER()
       OVER(
           PARTITION BY department
           ORDER BY salary DESC
       ) AS rn
FROM employees;

--------------------------------------------------

-- Rank

SELECT *,
       RANK()
       OVER(
           ORDER BY salary DESC
       ) AS rank_num
FROM employees;

--------------------------------------------------

-- Dense Rank

SELECT *,
       DENSE_RANK()
       OVER(
           ORDER BY salary DESC
       ) AS rank_num
FROM employees;

--------------------------------------------------

-- Lag

SELECT employee_id,
       salary,
       LAG(salary)
       OVER(
           ORDER BY employee_id
       ) AS previous_salary
FROM employees;

--------------------------------------------------

-- Lead

SELECT employee_id,
       salary,
       LEAD(salary)
       OVER(
           ORDER BY employee_id
       ) AS next_salary
FROM employees;
