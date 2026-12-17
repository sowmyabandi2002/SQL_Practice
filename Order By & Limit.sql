-- 14-12-2026
use online_food_delivery_system;
-- ORDER BY 

-- Display restaurants from highest to lowest rating.
select * from restaurants
order by rating desc; 

-- Display menu items from cheapest to most expensive.
show tables;
select * from menu 
order by price;
 -- Display customers from newest to oldest registration date.
 select * from customers
 order by created_at desc;
 -- Display delivery partners from newest to oldest joining date.
 select * from delivery_partners
 order by joining_date desc;
 -- Display orders from highest to lowest final amount.
 select * from orders
 order by final_amount desc;
 -- Display payments from newest to oldest payment date.
 select * from payments
 order by payment_date desc;
 -- Display restaurants alphabetically by city and then restaurant name.
 select city,restaurant_name from restaurants
 order by city;
 -- Display customers alphabetically by their complete name using CONCAT().
 select concat(first_name,last_name) as Name from customers
 order by name;
 -- Display menu items from longest to shortest preparation time.
 select * from menu
 order by preparation_time desc;
 -- Display orders from highest to lowest discount amount.
 select * from orders
 order by discount desc;


--  LIMIT / TOP-N 
-- Find the 5 highest-rated restaurants.
select * from ratings
order by rating desc
limit 5;
-- Find the 10 most expensive menu items.
select * from menu
order by price desc
limit 10;
-- Find the 5 cheapest menu items.
select * from menu
order by price 
limit 5;
-- Find the 5 customers who registered most recently.
select * from customers
order by created_at desc
limit 5;
-- Find the 5 delivery partners who joined most recently.
select * from delivery_partners
order by joining_date
limit 5;
-- Find the 10 largest orders based on final amount.
select * from orders
order by final_amount desc
limit 10;
-- Find the 5 restaurants with the highest rating.
select * from restaurants
order by rating desc
limit 5;
-- Find the 10 largest successful payments
select * from payments
where payment_status ='success'
order by amount desc
limit 10;