-- check size of dataset --
select count(*)
from games_sales;
-- size = 16598

-- check min and max year --
select
    min(release_year),
    max(release_year)
from games_sales;
-- min = 1980 and max = 2020 --

-- check release years --
select distinct release_year
from games_sales
order by release_year asc;
-- there is null year --

-- check how many null years --
select count(*)
from games_sales
where release_year is null;
-- 271 null years --

-- check how many genre --
select count(distinct genre)
from games_sales;
-- 12 genres --

-- check how many platforms --
select count(distinct platform)
from games_sales;
-- 31 platforms --

-- check top publishers --
select
    publisher,
    count(*) as nb_games
from games_sales
group by publisher
order by nb_games desc
limit 10;

-- check sales --
select
    min(global_sales) as min_sales,
    max(global_sales) as max_sales,
    round(avg(global_sales), 2) as avg_sales
from games_sales;
-- min_sales = 0.01, max_sales = 82.74 and avg_sales = 0.54 --