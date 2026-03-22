select 
dispatching_base_num,
pickup_datetime,
dropOff_datetime,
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