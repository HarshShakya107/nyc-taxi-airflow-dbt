{{config(materialized='view',schema='bronze')}}
select * from {{source('source','fhvhv_tripdata_2024_01')}}