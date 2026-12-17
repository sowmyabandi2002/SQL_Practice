use classicmodels;
show tables;
select * from customers;
select * from employees;
select * from offices;
select * from orderdetails;
select * from orders;
select * from payments;

-- get the customer details who places an order 
select distinct(c.customernumber),c.customername from customers c
inner join orders o
on c.customerNumber = o.customerNumber;

-- return the customer datails who didn't placed order
select distinct(c.customernumber),c.customername from customers c
right join orders o
on c.customerNumber = o.customerNumber; 

-- get every customer order number
select distinct c.customernumber,c.customername,o.ordernumber from  customers c
left join orders o
on c.customerNumber = o.customerNumber
where ordernumber is null; 

-- each customer orders count
select distinct c.customernumber,c.customername,count(o.ordernumber) as total from  customers c
left join orders o
on c.customerNumber = o.customerNumber
group by c.customernumber
order by total ;


