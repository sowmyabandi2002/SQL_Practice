-- select classic models
use classicmodels;
select * from employees;
select * from orders;
select * from employees;
select * from offices;
select * from payments;

-- find the each year total orders
select year(orderDate),count(*) as "Orders in a year" from orders
group by year(orderDate);

select month(orderDate),count(*) as Total_count from orders
where year(orderDate)=2003
group by month(orderDate)
order by Total_count desc;

-- get records which comment is null
select * from orders
where comments is null;

-- get records which has comments
select * from orders
where comments is not null;

-- get records which orders after 2004-05-01
select * from orders
where orderDate > "2004-05-01";

-- get 

