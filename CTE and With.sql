/*Find the employees who earn less than the average salary for their sex (M or F).

Show these columns: first_name, last_name, sex, salary, and the average salary*/

with sex_avg AS(
select sex, AVG(salary)as average_salary from employee 
group by sex)
select first_name, last_name, e.sex, salary,s.average_salary
from employee e 
join sex_avg s on e.sex = s.sex
where e.salary < s.average_salary;

/*Find the total sales made by each supervisor's team. For example, 
 Michael Scott supervises Angela, Kelly and Stanley, so add up 
 the sales of the people under him.*/
/*Show the supervisor's first_name, last_name, and the team's 
 total sales, sorted from highest to lowest.*/

with employee_sales AS(
	select emp_id, SUM(total_sales) as emp_sales_total
	from works_with ww 
	group by emp_id
),
team_sales AS(
	select e.super_id, sum(es.emp_sales_total) as team_total_sales
	from employee e
	join employee_sales es   on e.emp_id = es.emp_id 
	group by e.super_id 
)
select first_name, last_name,ts.team_total_sales
from team_sales ts
join employee e on e.emp_id   = ts.super_id
order by ts.team_total_sales desc; 



WITH employee_sales AS (
    SELECT emp_id, SUM(total_sales) AS sales
    FROM works_with
    GROUP BY emp_id
),
branch_sales AS (
    SELECT e.branch_id, SUM(es.sales) AS total_sales
    FROM employee_sales es
    JOIN employee e ON es.emp_id = e.emp_id
    GROUP BY e.branch_id
)
SELECT b.branch_name, bs.total_sales
FROM branch_sales bs
JOIN branch b ON bs.branch_id = b.branch_id
ORDER BY bs.total_sales DESC;


