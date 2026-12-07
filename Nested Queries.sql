
-- Find employees who earn more than the average salary.

SELECT first_name, salary
FROM employee
WHERE salary > (SELECT AVG(salary) FROM employee);


-- with JOIN- Show each employee's name with their total sales.

SELECT e.first_name, t.total
FROM employee e
JOIN (
    SELECT emp_id, SUM(total_sales) AS total
    FROM works_with
    GROUP BY emp_id
) t ON e.emp_id = t.emp_id;