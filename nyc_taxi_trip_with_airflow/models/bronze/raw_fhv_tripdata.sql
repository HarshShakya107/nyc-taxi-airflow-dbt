{{config(materialized='view',schema='bronze')}}
select * from {{source("source","fhv_tripdata_2024_01")}}