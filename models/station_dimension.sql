with bike as(
    select 
    distinct START_STATIO_ID as station_id,
    START_STATION_NAME,
    START_LAT as station_lat,
    START_LNG as station_lng

    from {{ source('demo', 'bike') }}
)
select * from bike