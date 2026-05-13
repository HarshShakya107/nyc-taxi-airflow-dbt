{{config(materialized='incremental',schema='bronze')}}

select * from {{source("source","fhv_tripdata")}}

{% if is_incremental() %}
    where pickup_datetime >= (select max(pickup_datetime) from {{ this }})
{% endif %}