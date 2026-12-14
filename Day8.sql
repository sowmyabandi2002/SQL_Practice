-- 11-12-2026
use online_food_delivery_system;
select * from customers;
-- Find all customers whose account status is Active.
alter table customers rename column stauts to status;
select * from customers
where status ='Active';

SHOW COLUMNS FROM customers;
-- Find all restaurants whose status is Open.
select * from restaurants
where status = 'open';

-- Find all restaurants located in a particular city.
select* from restaurants 
where city = 'Hyderabad';

-- Find all menu items whose price is greater than ₹300.
select * from menu;
select * from menu
where price > 300;

-- Find all available vegetarian menu items.
show tables;
select * from menu
where is_veg=1;

-- Find all menu items whose preparation time is less than 20 minutes.
select * from menu
where minute(preparation_time) < 20;
show tables;
-- Find all delivery partners who are currently Available.
select * from delivery_partners
where status='Available';
-- Find all orders whose status is Delivered.
select * from orders
where order_status='Delivered';

-- Find all orders where the final amount is greater than ₹1,000.
select* from orders
where final_amount >1000;

-- Find all successful payments made using UPI or Credit Card.
select * from payments
where payment_method in ("UPI","Credit card") and payment_status="Success";

-- Find all ratings where the rating is 1 or 2 stars.
select * from ratings
where rating in(1,2);
show tables;

-- Find all customers whose first name starts with A, ignoring case.
select * from customers
where first_name like "A%";


-- DISTINCT
-- Display all unique customer cities.
select distinct(city) from customers;
-- Display all unique restaurant cities.
select distinct(city) from restaurants;
-- Display all unique food categories.
select distinct(category_name) from categories;
select * from delivery_partners;
-- Display all unique vehicle types used by delivery partners.
select distinct(vehicle_type) from delivery_partners;
-- Display all unique payment methods.
select distinct(payment_method) from payments;
select * from payments;