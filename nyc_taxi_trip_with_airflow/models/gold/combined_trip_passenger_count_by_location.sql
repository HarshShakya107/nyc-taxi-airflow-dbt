with metrics as ({{multi_agg_report(['passenger_count'],
 ['total_passenger_count'],
 ['sum'],
 ref('combined_passenger_by_location'),
 'borough,zone,service_zone')}}) 
select * from metrics order by measure_value desc
 