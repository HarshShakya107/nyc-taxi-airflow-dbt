{{config(materialized='incremental',schema='silver')}}
{% if is_incremental() %}
    with watermark as (
        select max(pickup_datetime) as max_ts from {{ this }}
    )
    ,source as (
        select * from {{ ref("raw_fhv_tripdata") }}
        where pickup_datetime > (select max_ts from watermark)
    )
{% else %}
    with source as (
        select * from {{ ref("raw_fhv_tripdata") }}
    )
{% endif %}
select distinct
trip_id,
dispatching_base_num,
pickup_datetime,
dropOff_datetime,
timestampdiff(minute,pickup_datetime,dropOff_datetime) as trip_time_minutes,
PUlocationID as pickup_location_id,
DOlocationID as dropoff_location_id,
Affiliated_base_number
from {{ref("raw_fhv_tripdata")}}
where {{not_null([
'dispatching_base_num',
'pickup_datetime',
'dropOff_datetime',
'PUlocationID',
'DOlocationID',
'Affiliated_base_number'
])}}
