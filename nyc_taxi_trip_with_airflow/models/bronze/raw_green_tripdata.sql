{{config(materialized='incremental',schema='bronze')}}
select * from {{ source('source', 'green_tripdata') }}
{% if is_incremental()%}
    where lpep_pickup_datetime >= (select max(lpep_pickup_datetime) from {{ this }})
{% endif %}