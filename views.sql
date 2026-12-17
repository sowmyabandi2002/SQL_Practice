-- 	VIEWS
use it;
-- CReate a view with it employee
create view it_employee as
select * from employee 
where Dept_id ='d1';

-- select it employee details
select * from it_employee;
update it_employee set salary=40 where id='e1';
set sql_safe_updates = 0;
select * from employee;

-- create a view with Each department employee count,max salary, min salary
create view department_details as 
select dept_id,count(*) as total_count,max(salary) as maximum_salary,min(salary) as minimum_salary from employee
group by dept_id;

select * from department_details;
