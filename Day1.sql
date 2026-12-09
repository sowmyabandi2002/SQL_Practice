create database Movies;
use Movies;
create table telugu_movies(
id int,
movie_name varchar(30),
rating float,
geners varchar(10));

create table Actors(
Actor_id int,
Actor_name varchar(20),
Gender enum("Male","Female"),
Age tinyint,
Movie_id int);

describe telugu_movies;

-- alter
alter table Actors 
add column city varchar(10);
alter table Actors modify column Gender enum("M","F");
alter table Actors
add no_of_movies int;


alter table telugu_movies rename column id to Movie_id;
rename table telugu_movies to TM;

drop table Actors;
describe TM;
-- insert 
insert into TM values(1, "inside_out", 8.5, "animation"),
                      (2,"inside_out",8.8,"fiction"); 
select * from TM; 
insert into TM (Movie_id,movie_name,rating,geners) values (3,"Frozen",7.8,"Animation"),
                                                         (4,"Interstellar",8.9,"Fiction");
 select * from TM;   
 -- errors
 insert into TM (Movie_id,movie_name,rating,geners,Director) values (5,"Avatar",8.9,"Fiction","jim"); 
 insert into TM (Movie_id,movie_name,rating,geners) values (5,"Avatar",8,"Fictiongduwediojosopf"); 
 desc TM;
 
 


