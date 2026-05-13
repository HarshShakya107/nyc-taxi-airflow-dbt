select distinct
hvfhs_license_num,
dispatching_base_num,
originating_base_num,
request_datetime,
on_scene_datetime,
pickup_datetime,
dropoff_datetime,
l.Borough as pickup_borough,
l.Zone as pickup_zone,
l.service_zone as pickup_service_zone,
pickup_location_id,
dl.Borough as dropoff_borough,
dl.Zone as dropoff_zone,
dl.service_zone as dropoff_service_zone,
dropoff_location_id,
trip_miles,
trip_time_minutes,
base_passenger_fare,
sales_tax,
tips,
driver_pay,
total_amount
from {{ref("clean_fhvhv_tripdata")}} c
left join {{ref("dim_location")}} l on c.pickup_location_id = l.LocationID
left join {{ref("dim_location")}} dl on c.dropoff_location_id = dl.LocationID