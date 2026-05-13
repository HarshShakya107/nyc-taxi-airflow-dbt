select distinct
month(c.pickup_datetime) as month,
year(c.pickup_datetime) as year,
weekday(c.pickup_datetime) as week,
day(c.pickup_datetime) as day,
c.estimated_fare_amount,
c.fare_amount,
c.estimated_tip_amount,
c.tip_amount,
c.estimated_total_amount,
c.total_amount
from {{ref("fact_combined_tripdata")}} c