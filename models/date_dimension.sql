with cte as (

select 
to_timestamp(started_at) as started_at,
date(to_timestamp(started_at)) as date_started_at,
hour(to_timestamp(started_at)) as hour_started_at,
CASE 
WHEN dayname(to_timestamp(started_at)) in ('Sat','Sun') THEN 
'WEEKEND' 
ELSE 
'BUSINESSDAY' 
END AS DAY_TYPE,
CASE WHEN MONTH(to_timestamp(started_at)) IN ( 12,1,2) 
then 'WINTER' 
WHEN MONTH(to_timestamp(started_at)) IN ( 3,4,5) 
then 'SPRING'
WHEN MONTH(to_timestamp(started_at)) IN ( 6,7,8) 
then 'SUMMER'  
ELSE 'AUTUMN' 
END AS STATION_OF_YEAR

from 
{{ source('demo', 'bike') }}
where started_at !='started_at'

)

select * from cte