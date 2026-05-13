with metrics as ({{multi_agg_report(['base_passenger_fare','sales_tax','tips','driver_pay','total_amount'],
 ['total_base_passenger_fare','total_sales_tax','total_tips','total_driver_pay','total_revenue'],
 ['sum','avg'],
 ref('fhvhv_trip_by_month_year'),'year,month')}})
select * from metrics order by year,month,measure_value desc