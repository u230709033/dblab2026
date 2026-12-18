use movie_db;
insert into countries(country_id,country_name)
select producer_country_id as cid, producer_country_name
from denormalized
union 
select star_country_id as cid,star_country_name
from denormalized
union
select director_country_id as cid,director_country_name
from denormalized
order by cid;

select*from countries;


select *
from proteins;


explain select*from proteins where pid like "%TH%";

create index idx1 on proteins(pid);