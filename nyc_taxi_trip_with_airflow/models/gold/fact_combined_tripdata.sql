select distinct
c.vendor_id,
c.pickup_datetime,
c.dropoff_datetime,
c.passenger_count,
c.trip_distance,
c.rate_code_id,
r.rate_code,
l.Borough as pickup_borough,
l.Zone as pickup_zone,
l.service_zone as pickup_service_zone,
c.pickup_loacation_id,
dl.Borough as dropoff_borough,
dl.Zone as dropoff_zone,
dl.service_zone as dropoff_service_zone,
c.dropoff_location_id,
c.payment_type,
p.type_name as payment_type_name,
c.estimated_fare_amount,
c.fare_amount,
c.estimated_tip_amount,
c.tip_amount,
c.estimated_total_amount,
c.total_amount,
c.taxi_type
from {{ref("combined_tripdata")}} c 
left join {{ref("dim_rate_code")}} r on c.rate_code_id = r.RatecodeID
left join {{ref("dim_payment")}} p on c.payment_type = p.payment_type
left join {{ref("dim_location")}} l on c.pickup_loacation_id = l.LocationID
left join {{ref("dim_vendor")}} v on c.vendor_id = v.VendorID
left join {{ref("dim_location")}} dl on c.dropoff_location_id = dl.LocationID