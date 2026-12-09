-- school database
create database school; 
-- select database
use school; 
-- students table
-- parent table because it is having primary key
create table students(
id int auto_increment,
name varchar(20) not null,
age tinyint check(age >5),
class tinyint,
location varchar(30) default "india", 
primary key(id)); 

-- marks Table
create table Marks (
std_id int ,
sub1 tinyint unsigned,
sub2 tinyint unsigned,
sub3 tinyint unsigned,
percentage float(4,2),
foreign key(std_id) references students(id) 
);

desc students; 
desc marks;

-- inserting records 
insert into students(name,age,class,location)
            values("Deepa",10,5,"Bhel"),
                   ("Tahaseen",8,4,"HYD"), 
                   ("Gangothri",15,10,"Jntu"),
                   ("Sarika",13,8,"HYD"),
                   ("Sushritha",13,8,"HYD"),
                   ("vasavi",14,9,"Hyd");
                   
insert into students values(-1, 'sowmya',15,10,'hyd');

select * from students; 
insert into marks(std_id,sub1,sub2,sub3,percentage)
            values(1,75,80,80,80.0),
                  (2,78,79,80,79.0); 
insert into marks(std_id,sub1,sub2,sub3,percentage)
            values(1,75,80,80,80.0),
                  (20,78,79,80,79.0);
insert into marks(std_id,sub1,sub2,sub3,percentage)
            values(1,100,100,100,100.0); 
alter table marks modify percentage float(5,2);
                  
-- computed column 
Alter table marks modify percentage float (5,2)
 Generated always as ((sub1+sub2+sub3)/3) stored;
 
 -- update command operations
 use school;
 select * from students; 
 -- get class 8 data 
 select * from students
 where class=8; 
 
 -- update student id 2 of age by 1 
 select * from Students
 where id=2; 
 
 update Students set age = age+1
 where id =2; 
 -- update 8 class students age by 1 year 
 select * from Students 
 where class=8; 
 
 update Students set age = age+1
 where class=8;
 
 set sql_safe_updates = 0;
 
 -- Promote all students to next class
 update Students set class=class+1;
 
 select * from students; 
 
 -- DELETE Command 
 select * from Students 
 where id=-1; 
 -- deleting record with id =-1
 delete from Students
 where id =-1;
 
 
 
 -- Date 8-12-26 
 -- creating new table with already existing table
 -- creating 9th class table
 create table Class_9 as 
 select * from students
 where class=9;
 select * from class_9;
 
 -- create class 5 students table with  id,name,age
 create table class_5 as
 select id,name,age from students
 where class=5;
 
 select * from class_5;
  
-- union operator

 
 

            


