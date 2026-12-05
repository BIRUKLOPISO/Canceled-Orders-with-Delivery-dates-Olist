-- How many employees?
select COUNT(emp_id)
from employee e ; 

-- How many Supervisors?
select COUNT(super_id)
from employee e ; 

-- Number of male employees born after 1960

select COUNT(emp_id)
from employee e 
where sex = 'M'  and e.birth_day > '1960-01-01';


-- Finding the average
select AVG(salary)
from employee;

select AVG(salary)
from employee
where sex = 'M';

-- Finding the sum
select SUM(salary)
from employee;

-- How many males and females
select COUNT(sex),sex
from employee e
group by sex;

-- Find the total sales of each salesman

select SUM(total_sales),ww.emp_id
from works_with ww
group by emp_id;

-- Find how much each clinent spent 
select SUM(total_sales),ww.client_id 
from works_with ww
group by ww.client_id;

select * from employee e;