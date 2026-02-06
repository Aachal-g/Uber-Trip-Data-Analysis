create database uber_trip;
use uber_trip;

-- Total Trips & Average Distance
select
count(*) as total_trips,
round(avg(distance_km), 2) as avg_trip_distance
from uber_trips;

-- Peak Hour of the Day
select
hour(pickup_time) AS hour,
count(*) as total_trips
from uber_trips
group by hour
order by total_trips DESC
limit 1;

-- Trips by Day (Trend Analysis)
select
date(pickup_time) as trip_date,
count(*) as total_trips
from uber_trips
group by trip_date
order by trip_date;

-- Trip Distance Distribution
select
case 
    when distance_km < 2 then 'Short Trips (<2 km)'
    when distance_km between 2 and 5 then 'Medium Trips (2–5 km)'
    else 'Long Trips (>5 km)'
end as trip_type,
COUNT(*) as total_trips
from uber_trips
group by trip_type;

-- Trips by Payment Method
select 
payment_method,
count(trip_id) as total_trips
from uber_trips
group by payment_method
order by total_trips DESC;






