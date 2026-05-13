{{config(materialized='incremental',schema='silver')}}
{% if is_incremental() %}
    with watermark as (
        select max(pickup_datetime) as max_ts from {{ this }}
    ),
    source as (
        select * from {{ ref("raw_green_tripdata") }}
        where lpep_pickup_datetime > (select max_ts from watermark)
    )
    {% else %}
    with source as (
        select * from {{ ref("raw_green_tripdata") }}
    )
{% endif %}
select distinct
trip_id,
VendorID as vendor_id,
lpep_pickup_datetime as pickup_datetime,
lpep_dropoff_datetime as dropoff_datetime,
passenger_count,
trip_distance,
timestampdiff(minute,lpep_pickup_datetime,lpep_dropoff_datetime) as trip_time_minutes,
RatecodeID as rate_code_id,
PULocationID as pickup_loacation_id,
DOLocationID as dropoff_location_id,
payment_type,
fare_amount as estimated_fare_amount,
{{real_value('fare_amount','payment_type')}} as fare_amount,
extra as estimated_extra_amount,
{{real_value('extra','payment_type')}} as extra,
mta_tax as estimated_mta_tax,
{{real_value('mta_tax','payment_type')}} as mta_tax,
tip_amount as estimated_tip_amount,
{{real_value('tip_amount','payment_type')}} as tip_amount,
tolls_amount as estimated_tolls_amount,
{{real_value('tolls_amount','payment_type')}} as tolls_amount,
improvement_surcharge as estimated_improvement_surcharge,
{{real_value('improvement_surcharge','payment_type')}} as improvement_surcharge,
congestion_surcharge as estimated_congestion_surcharge,
{{real_value('congestion_surcharge','payment_type')}} as congestion_surcharge,
total_amount as estimated_total_amount,
{{real_value('total_amount','payment_type')}} as total_amount,
'green' as taxi_type
from {{ref('raw_green_tripdata')}} where {{not_null(['VendorID','lpep_pickup_datetime','lpep_dropoff_datetime','passenger_count','trip_distance','RatecodeID','PULocationID','DOLocationID','payment_type','fare_amount','extra','mta_tax','tip_amount','tolls_amount','improvement_surcharge','congestion_surcharge','total_amount'])}}
and  {{valid_value(['trip_distance','fare_amount','extra','mta_tax','tip_amount','tolls_amount','improvement_surcharge','congestion_surcharge','total_amount'])}} and trip_distance > 0 and passenger_count > 0

