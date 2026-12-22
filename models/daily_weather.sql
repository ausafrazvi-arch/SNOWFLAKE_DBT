with daily_weather as(

    select * from {{ source('demo', 'weathertable') }}
    limit 10
)
select * from daily_weather