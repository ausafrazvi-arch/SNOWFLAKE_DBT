with cte as (
    select 
    started_at,
    DATE(started_at) as date_started_at,
    hour(started_at) as hour_started_at,
    case
    when dayname(started_at) in ('Sat','Sun')
    then 'Weekend'
    else 'Businessday'
    end as day_type,
    case 
    when month(started_at) in (12,1,2)
    then 'Winter'
    when month(started_at) in (3,4,5)
    then 'Spring'
    when month(started_at) in (6,7,8)
    then 'Summer'
    else 'Autumn'
    end as station_of_year

    from {{ source('demo', 'bike') }}
)
select * from cte