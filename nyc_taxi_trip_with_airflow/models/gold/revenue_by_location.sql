with metrics as ({{multi_agg_report(['estimated_fare_amount','fare_amount','estimated_tip_amount','tip_amount','estimated_total_amount','total_amount'],
['total_estimated_fare_amount','total_fare_amount','total_estimated_tip_amount','total_tip_amount','total_estimated_revenue','total_revenue'],
['sum','avg'],
ref('combined_trip_by_loacation'),
'borough,zone,service_zone')}})
select * from metrics order by measure_value desc 