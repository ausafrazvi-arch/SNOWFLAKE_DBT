with trips as(
    select 
    ride_id,
    rideable_type,
    started_at as trip_date,
    START_STATIO_ID as start_station_id,
    end_station_id,
    member_csual as member_casual,
    timestampdiff(second, started_at, ended_at)

    from {{ source('demo', 'bike') }}
)
select * from trips