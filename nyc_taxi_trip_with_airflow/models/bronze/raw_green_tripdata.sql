{{config(materialized='view',schema='bronze')}}
select * from {{ source('source', 'green_tripdata_2024_01') }}