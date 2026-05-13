{{config(materialized='incremental',schema='bronze')}}
select * from {{source("source","yellow_tripdata")}}
{% if is_incremental() %}
    where tpep_pickup_datetime >= (select max(tpep_pickup_datetime) from {{ this }})
{% endif %}