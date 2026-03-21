{{config(materialized='view',schema='bronze')}}
select * from {{source("source","yellow_tripdata_2024_01")}}