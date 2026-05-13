select distinct
l.Borough as borough,
l.Zone as zone,
l.service_zone as service_zone,
f.passenger_count
from {{ref("fact_combined_tripdata")}} f
left join {{ref("dim_location")}} l on f.pickup_loacation_id = l.LocationID
