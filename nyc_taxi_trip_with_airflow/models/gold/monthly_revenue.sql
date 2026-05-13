with metrics as ({{multi_agg_report(['estimated_fare_amount','fare_amount','estimated_tip_amount','tip_amount','estimated_total_amount','total_amount'],
 ['total_estimated_fare_amount','total_fare_amount','total_estimated_tip_amount','total_tip_amount','total_estimated_revenue','total_revenue'],
 ['sum','avg'],
 ref('combined_trip_by_month_year'),'year,month,week,day')}})
select * from metrics order by year,month,week,day,measure_value desc