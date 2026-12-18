use movie_db;
SELECT producer_country_id as cid, producer_country_name
FROM denormalized 
union 
SELECT star_country_id as cid, star_country_name
FROM denormalized 
union
SELECT director_country_id as cid, director_country_name
FROM denormalized
order by cid;

insert into countries(country_id, country_name)
SELECT producer_country_id as cid, producer_country_name
FROM denormalized 
union 
SELECT star_country_id as cid, star_country_name
FROM denormalized 
union
SELECT director_country_id as cid, director_country_name
FROM denormalized
order by cid;

select*from countries;