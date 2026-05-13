with metrics as (
    select distinct
    d.Zone as zone,
    year(f.pickup_datetime) as year,
    {{ agg('sum', 'total_amount', 'total_revenue') }},
    {{ agg('sum', 'base_passenger_fare', 'total_fare_amount') }},
    {{ agg('avg', 'total_amount', 'avg_total_revenue') }},
    {{ agg('avg', 'base_passenger_fare', 'avg_fare_amount') }},
    {{ agg('count','pickup_location_id', 'total_passenger_count') }}
    from {{ref("fact_fhvhv_tripdata")}} f left join 
    {{ref("dim_location")}} d on f.pickup_location_id = d.LocationID
    group by year, zone
)
select 
zone,
year,
total_revenue,
{{ranking('total_revenue')}},
total_fare_amount,
{{ranking('total_fare_amount')}},
avg_total_revenue,
{{ranking('avg_total_revenue')}},
avg_fare_amount,
{{ranking('avg_fare_amount')}},
total_passenger_count,
{{ranking('total_passenger_count')}}
from metrics