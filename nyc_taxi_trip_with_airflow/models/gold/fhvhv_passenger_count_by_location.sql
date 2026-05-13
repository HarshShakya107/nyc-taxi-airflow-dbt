with metrics as ({{multi_agg_report(['pickup_location_id'], 
['total_passengers'], 
['count'], 
ref('fhvhv_passenger_by_location'), 
'borough,zone,service_zone')}})
select * from metrics order by measure_value desc