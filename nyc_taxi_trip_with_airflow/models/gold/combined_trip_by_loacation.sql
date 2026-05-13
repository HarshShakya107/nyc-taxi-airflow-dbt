select distinct
l.Borough as borough,
l.Zone as zone,
l.service_zone,
c.estimated_fare_amount,c.fare_amount,c.estimated_tip_amount,c.tip_amount,c.estimated_total_amount,c.total_amount
from {{ref("fact_combined_tripdata")}} c 
left join {{ref("dim_location")}} l on c.pickup_loacation_id = l.LocationID