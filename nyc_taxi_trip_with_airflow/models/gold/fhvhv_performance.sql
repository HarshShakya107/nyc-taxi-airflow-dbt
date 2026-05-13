with metrics as (
    select distinct
    month(f.pickup_datetime) as month,
    year(f.pickup_datetime) as year,
    quarter(f.pickup_datetime) as quarter,
    {{agg('sum', 'total_amount', 'total_revenue') }},
    {{agg('sum', 'base_passenger_fare', 'total_fare_amount') }},
    d.Borough as borough
    from {{ref('fact_fhvhv_tripdata')}} f left join 
    {{ref("dim_location")}} d on f.pickup_location_id = d.LocationID
    group by month, year, quarter, borough
)
select 
month,
year,
quarter,
borough,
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