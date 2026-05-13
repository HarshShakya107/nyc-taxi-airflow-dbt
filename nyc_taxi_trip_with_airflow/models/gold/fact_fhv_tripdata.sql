select distinct
dispatching_base_num,
pickup_datetime,
dropOff_datetime,
trip_time_minutes,
pickup_location_id,
dropoff_location_id,
Affiliated_base_number
from {{ref("clean_fhv_tripdata")}}