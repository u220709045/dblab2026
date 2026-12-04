select * from denormalized;

load data infile "/var/lib/mysql-files/denormalized.csv"
into table denormalized
columns terminated by ';'
lines terminated by '\n'
ignore 1 lines;

show variables like "secure_file_priv";

SET GLOBAL local_infile = 1 ;


select * from denormalized;

select distinct movie_id, title, ranking, rating, year, votes, duration, oscars, budget
from denormalized;

insert into movies 
select distinct movie_id, title, ranking, rating, year, votes, duration, oscars, budget
from denormalized;

select * from movies;