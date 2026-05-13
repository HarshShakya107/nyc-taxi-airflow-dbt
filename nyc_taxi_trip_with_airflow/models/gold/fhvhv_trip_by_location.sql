select distinct
l.Borough as borough,
l.Zone as zone,
l.service_zone,
f.base_passenger_fare,
f.sales_tax,
f.tips,
f.driver_pay,
f.total_amount
from {{ref("fact_fhvhv_tripdata")}} f 
left join {{ref("dim_location")}} l on f.pickup_location_id = l.LocationID