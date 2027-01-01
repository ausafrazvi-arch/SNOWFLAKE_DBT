{{ config(materialized='view') }}

with cte as (
    select 
    started_at,
    DATE(started_at) as date_started_at,
    hour(started_at) as hour_started_at,
    {{day_type('started_at')}} as day_type,
    {{function1('started_at')}} as station_of_year

    from {{ source('demo', 'bike') }}
)
select * from cte