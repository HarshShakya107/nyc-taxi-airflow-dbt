{{config(materialized='view',schema='bronze')}}
select * from {{source('source','taxi_zone_lookup')}}