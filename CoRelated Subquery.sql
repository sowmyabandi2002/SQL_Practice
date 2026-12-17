use it;
select * from employee;
-- return max salary in each department
select dept_id,max(salary) from employee
group by dept_id;

-- CoRealted subquery
-- find max salary of employee details from each department
select * from employee e1
where salary=(select max(salary )  from employee e2
where e2.dept_id = e1.dept_id);

-- return the minimum salary employee details in each department
select * from employee e1
where salary = (select min(salary) from employee e2
			    where e2.dept_id=e1.dept_id);

-- return the employee details those salary  is morethan their department avg salary
select * from employee e1
where salary > (select avg(salary) from employee e2
               where e2.dept_id =e1.dept_id);

--  views
