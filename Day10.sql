use it;
-- return the employee datails with dept name who belongs to atleast one table, where salry >30
  select id,name,d_name from employee 
 inner join Department
 on employee.dept_id = Department.d_id
 where salary >30;
 
 -- return count of  every employee in department
 
 select d_name,count(*) from employee
 inner join Department
 on employee.dept_id = Department.d_id
 group by d_name;
 
 -- return employee details with dept name who belongs to some dept using equie join
 select id, name, d_name from employee, Department
 where employee.dept_id = Department.d_id;
 
  -- return employee details with dept name who belongs to some dept using natural join
 select id, name, d_name,salary from employee
natural join Department; 

-- rename d_id as dept_id
alter table department rename column d_id to dept_id;




-- select the ap location employees  datails

select id,name,Department.dept_id,d_name,location from employee
inner join department
on employee .dept_id =department.dept_id
where location ='AP';

-- Right join 
select id,name,Department.dept_id,d_name,location from department
right join employee
on employee .dept_id =department.dept_id
where location ='AP';

select * from department;
-- each department employee details
select department.Dept_id,d_name,id,name,salary,location from department
left join employee
on employee .dept_id =department.dept_id;

-- full join(left join union right join)
(select id,name,Department.dept_id,d_name,location from department
right join employee
on employee .dept_id =department.dept_id)
union
(select id,name,Department.dept_id,d_name,location from department
left join employee
on employee .dept_id =department.dept_id);