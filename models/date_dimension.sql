{{ config(materialized='view') }}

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
    {{function1('started_at')}} as station_of_year

    from {{ source('demo', 'bike') }}
)
select * from cte