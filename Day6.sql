use dataset;
select * from tips;
-- find total bill for size 2 and rounded to 2 decimal places
select size, round(sum(total_bill),2) from tips
 where size=2;
-- 2.find the total_bill,minimum,maximum and average bills of each size and return it as nearest integer
select size, round(sum(total_bill),0) as total_bill,
             round(min(total_bill),0),
             round(max(total_bill),0),
             round(avg(total_bill),0) from tips
group by size;
             
-- return the sizes total count which is more than 30
select size,count(size) as "total_count" from tips
group by size
having count(size)>30 ;

-- return the records count in descending order ,which is day wise total count is morethen 25
select size,count(*) as total_count from tips
group by size
having count(*) > 25;

-- return each size smoker as per 
select size,count(*) as total_count from tips 
where smoker='yes'
group by size
order by total_count desc;

-- if() functipon 
-- return records 
select smoker ,if(smoker ='yes',1,0) from tips;
select gender ,if(gender = 'male',1,0) from tips;

-- return unique values in day field
select distinct day from tips;
-- or 
select day from tips
group by day;

select distinct time from tips;

select time from tips
group by time;

-- CASE WHEN syntax
/* CASE WHEN condition THEN exp
        WHEN condition THEN exp 
        WHEN condition THEN exp 
        ELSE
        END*/
select total_bill,CASE WHEN total_bill <= 15 THEN 'LOW'
					WHEN 15 < total_bill <30 THEN 'Medium'
                    ELSE 'HIGH'
                    END from tips;
                    



