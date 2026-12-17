use it;
select * from employee;
-- return it department from employees
show tables;
select * from department
where d_name = "IT";

-- return employees whose salary is greater than average salary of employees
select * from employee 
where salary > (select avg(salary) from employee); 

-- return the department whose total count is more than the d2 department employee count 
select * from department;
select dept_id,count(*) from employee
group by dept_id
having count(*) >
(select count(*) from employee
where dept_id = 'd2');

-- return the departments whose average salary is more than 30k
select dept_id,avg(salary) from employee
group by dept_id
having avg(salary)> 30;

-- Derived table or temporary Table


-- return employee details those who are belongs to e1 dept,(along with dept name)

select * from employee;
select * from department;
 select id,name,d_name from employee as emp
 inner join Department as dep
 on emp.dept_id = Dep.dept_id
 where dep.dept_id= (select dept_id from employee where id ="e1");
 
 -- return employee details those who are belongs to e1 dept,(along with dept name) except e1 
 select id,name,dept_id from employee e
 where dept_id =(select dept_id from employee where id ="E1" ) and id != "E1";
 
 -- return max salary employee datails
 select max(salary) from employee;
 select * from employee
 where salary = (select max(salary) from employee);
 
 -- return employee details those employee salary > any one of sales(d2) department employee
 select * from employee
 where salary > any(select salary from employee where dept_id="d2"); 
 -- return employee details those employee salary > any one of sales(d2) department employee
  select * from employee
 where salary > any(select salary from employee where dept_id="d2") and dept_id!='d2';
 -- return the sales(d2) employee
 select * from employee
 where dept_id='d2';
 
 -- mulitirow subquery
 select * from employee
 where dept_id in (select dept_id from employee where dept_id="d2");
 -- return employee details whose salary > all of d2 employees salary
 select * from employee 
 where salary > all(select salary  from employee where dept_id="d2");
 
 -- Classic models
 use classicmodels;
 select * from customers;
 select * from orders;
-- return the customers who placed order
select * from customers
where customernumber in (select customernumber from orders);

select * from orderdetails;
select * from orders;
-- Return the customer details those who placed order of product code="S10_1678"
-- NESTED SUBQUERY
select * from customers where customernumber in 
(select customernumber from orders where ordernumber in
(select ordernumber from orderdetails where productcode ="S10_1678"));