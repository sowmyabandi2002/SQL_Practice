create database IT;
use IT;
create table Department(
d_id varchar(20), 
d_Name varchar(20),
location varchar(20));

create table Employee(
ID varchar(20),
name varchar(20),
Dept_id varchar(20),
salary int);

insert into Department (d_id,d_Name,location)
 values
 ("D1","IT","AP"),
 ("D2","Sales","TG"),
 ("D3","HR","UP");
 
 insert into Employee (id,name,Dept_id,salary)
 values
 ("E1","A","D1",30),
 ("E2","B","D1",35),
 ("E3","C","D2",25),
 ("E5","D","D2",29),
 ("E6","E",Null,31);
 select* from Employee;
 select* from Department;
 
 -- return the employee datails with dept name who belongs to atleast one table
 select id,name,d_name from employee 
 inner join Department
 on employee.dept_id = Department.d_id;
 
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
 