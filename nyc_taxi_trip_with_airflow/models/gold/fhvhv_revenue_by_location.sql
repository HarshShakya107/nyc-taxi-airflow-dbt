with metrics as ({{multi_agg_report(['base_passenger_fare','sales_tax','tips','driver_pay','total_amount'], ['total_base_passenger_fare','total_sales_tax','total_tips','total_driver_pay','total_revenue'], 
['sum','avg'],
 ref('fhvhv_trip_by_location'),
 'borough,zone,service_zone'
 )}})
select * from metrics order by measure_value desc