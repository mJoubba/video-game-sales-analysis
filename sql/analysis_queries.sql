-- Top 10 best-selling games --
select
    game_name as name,
    platform,
    release_year,
    genre,
    global_sales
from games_sales
order by global_sales desc
limit 10;

-- Top best-selling genres --
select
    genre,
    sum(global_sales) as global_sales_per_genre
from games_sales
group by genre
order by global_sales_per_genre desc;

-- Top best-selling platforms --
select
    platform,
    sum(global_sales) as global_sales_per_platform
from games_sales
group by platform
order by global_sales_per_platform desc;

-- Sales per year --
select
    release_year as year,
    sum(global_sales) as sales_per_year
from games_sales
where release_year is not null
group by year
order by year asc;

-- Top best-selling publishers --
select
    publisher,
    sum(global_sales) as sales_per_publisher
from games_sales
group by publisher
order by sales_per_publisher desc;

-- Top best-selling per platform --
with platform_ranks as (
    select
        platform,
        genre,
        release_year,
        game_name as name,
        global_sales as sales,
        dense_rank() over (
            partition by platform
            order by global_sales desc
        ) as rank_per_platform
    from games_sales
)
select *
from platform_ranks
where rank_per_platform <= 3
order by platform, rank_per_platform;

-- Top best-selling per genre --
with genre_ranks as (
    select
        genre,
        platform,
        release_year,
        game_name as name,
        global_sales as sales,
        dense_rank() over (
            partition by genre
            order by global_sales desc
        ) as rank_per_genre
    from games_sales
)
select *
from genre_ranks
where rank_per_genre = 1
order by genre;

-- Top best-selling per year --
with year_ranks as (
    select
        release_year,
        genre,
        platform,
        game_name as name,
        global_sales as sales,
        dense_rank() over (
            partition by release_year
            order by global_sales desc
        ) as rank_per_year
    from games_sales
    where release_year is not null
)
select *
from year_ranks
where rank_per_year = 1
order by release_year asc;

-- Top best-selling per platform per year --
with platform_sales_per_year as (
    select
        release_year,
        platform,
        sum(global_sales) as total_sales
    from games_sales
    where release_year is not null
    group by release_year, platform
), year_ranks as (
    select
        release_year,
        platform,
        total_sales,
        dense_rank() over (
            partition by release_year
            order by total_sales desc
        ) as rank_per_year
    from platform_sales_per_year
)
select *
from year_ranks
where rank_per_year = 1
order by release_year asc;