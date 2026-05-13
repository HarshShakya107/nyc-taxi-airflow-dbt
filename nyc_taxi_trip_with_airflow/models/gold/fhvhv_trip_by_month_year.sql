select distinct
year(pickup_datetime) as year,
month(pickup_datetime) as month,
base_passenger_fare,
sales_tax,
tips,
driver_pay,
total_amount
from {{ref("fact_fhvhv_tripdata")}}