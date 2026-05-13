select distinct
l.Borough as borough,
l.Zone as zone,
l.service_zone as service_zone,
f.pickup_location_id
from {{ref("fact_fhvhv_tripdata")}} f
left join {{ref("dim_location")}} l on f.pickup_location_id = l.LocationID