with metrics as (
    select distinct
    month(f.pickup_datetime) as month,
    year(f.pickup_datetime) as year,
    quarter(f.pickup_datetime) as quarter,
    p.type_name as payment_type_name,
    r.rate_code as rate_code,
    v.vendor_name as vendor_name,
    {{agg('sum', 'total_amount', 'total_revenue') }},
    {{agg('sum', 'fare_amount', 'total_fare_amount') }},
    d.Borough as borough
    from {{ref('fact_combined_tripdata')}} f left join 
    {{ref("dim_location")}} d on f.pickup_loacation_id = d.LocationID
    left join {{ref("dim_payment")}} p on f.payment_type = p.payment_type
    left join {{ref("dim_vendor")}} v on f.vendor_id = v.VendorID
    left join {{ref("dim_rate_code")}} r on f.rate_code_id = r.RateCodeID
    group by month, year, quarter, borough, p.type_name, r.rate_code, vendor_name
)
select 
month,
year,
quarter,
borough,
payment_type_name,
rate_code,
vendor_name,
total_revenue,
total_fare_amount,
{{avge('total_revenue', 'avg_total_revenue', 'quarter', 'month')}},
{{diff('total_revenue', 'diff_total_revenue', 'quarter', 'month')}},
{{performance('total_revenue', 'quarter', 'month')}},
{{previous('total_revenue', 'prev_total_revenue', 'quarter', 'month')}},
{{previous_diff('total_revenue', 'diff_prev_total_revenue', 'quarter', 'month')}},
{{performance_py('total_revenue', 'quarter', 'month')}},
{{avge('total_fare_amount', 'avg_fare_amount', 'quarter', 'month')}},
{{performance('total_fare_amount', 'quarter', 'month')}},
{{diff('total_fare_amount', 'diff_fare_amount', 'quarter', 'month')}},
{{previous('total_fare_amount', 'prev_fare_amount', 'quarter', 'month')}},
{{previous_diff('total_fare_amount', 'diff_prev_fare_amount', 'quarter', 'month')}},
{{performance_py('total_fare_amount', 'quarter', 'month')}}
from metrics 