select distinct
p.type_name,
c.estimated_fare_amount,c.fare_amount,c.estimated_tip_amount,c.tip_amount,c.estimated_total_amount,c.total_amount
from {{ref("fact_combined_tripdata")}} c 
left join {{ref("dim_payment")}} p on c.payment_type = p.payment_type 