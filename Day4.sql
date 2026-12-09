-- create datasets database
create database datasets;

-- select database
use datasets;
-- 1. check tips schema
desc tips;
-- 2. change sex column name to gender
alter table tips rename column sex to Gender;
-- 3. change gender, smoker colums datatype as enum
alter table tips modify column  gender enum("male","female");
alter table tips modify column  smoker enum("yes","no"), modify  column day varchar(20);

-- 4. convert total_bill and tip field datatype as float
alter table tips modify column total_bill float, modify column tip float;
-- 5. select all fields data
select * from tips;
-- 6. select total_bill and tips
select total_bill,tip from tips;
-- 7. select female records
select * from tips where gender = "female";
-- 8. select male records
select * from tips where gender = "male";
-- 9. select non-smoker female records
select * from tips where gender = "female" and smoker = "no";
-- 10. select male smoker records
select * from tips where gender = "male" and smoker = "yes";
-- 11. get record whose size either 2 or 4
select * from tips where size = 2 or size = 4;
-- 12. get record whose in either 2 ,3, 4 or 5
select * from tips where size = 2 or size = 3 or size = 4 or size = 5;
select * from tips where size in (2,3,4,5);
-- 13. get the records which is tip is morethen total_bill
select * from tips where tip > total_bill;
-- 14. find the sunday records
select * from tips where day = "sun";
-- Find total tip
select sum(tip) as "Total tip" from tips;
-- Find total records count
select count(*) as "Total Records" from tips;
-- find the female records count
select count(*) as "Total Female" from tips 
where gender ="Female";
-- Find the non smoker records count and their total tip
select count(*) as Non_smokers,sum(tip) as total_tip from tips
where smoker='no';
-- find smoker records with size 2(descending order as per the tip)
select * from tips 
where size = 2
order by tip desc;
-- get the top 3 total bill records
select * from tips
order by total_bill desc
limit 3;
-- get the top 2 male totalbill
select * from tips
where gender='male'
order by total_bill desc
limit 2;
-- get size 2 count
select count(*) from tips where size=2;

-- get the 2's 3's and 4's count
select size, count(*) from tips;



-- get the each size female records count

select size,count(*) as " Total female count" from tips
where gender = "Female"
group by size;

-- get each day total_bill for smokers (sort the records in descending order as per the total bill

select day,sum(total_bill) from tips
where smoker="yes"
group by day 
order by sum(total_bill) desc;
-- get the each size male female count
select size,count(*) from tips
group by size,gender;






