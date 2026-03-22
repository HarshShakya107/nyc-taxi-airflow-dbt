select 
hvfhs_license_num,
dispatching_base_num,
case 
    when originating_base_num is null then dispatching_base_num
    else originating_base_num end as originating_base_num,
request_datetime,
on_scene_datetime,
pickup_datetime,
dropoff_datetime,
PULocationID as pickup_location_id,
DOLocationID as dropoff_location_id,
trip_miles,
trip_time,
base_passenger_fare,
tolls,
bcf,
sales_tax,
congestion_surcharge,
airport_fee,
tips,
driver_pay,
round({{add_col_value(['base_passenger_fare','tolls','bcf','sales_tax','congestion_surcharge','airport_fee','tips','driver_pay'])}},2) as total_amount
from {{ref("raw_fhvhv_tripdata")}} 
where {{not_null([
'hvfhs_license_num',
'dispatching_base_num',
'request_datetime',
'on_scene_datetime',
'pickup_datetime',
'dropoff_datetime',
'PULocationID',
'DOLocationID',
'trip_miles',
'trip_time',
'base_passenger_fare',
'tolls',
'bcf',
'sales_tax',
'congestion_surcharge',
'airport_fee',
'tips',
'driver_pay'
])}} and 
{{valid_value([
'trip_miles',
'base_passenger_fare',
'tolls',
'bcf',
'sales_tax',
'congestion_surcharge',
'airport_fee',
'tips',
'driver_pay'
])}}