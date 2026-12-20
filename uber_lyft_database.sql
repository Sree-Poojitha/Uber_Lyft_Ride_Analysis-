# "After importing the data checking the table"

-- -------------------------------------------
-- My Sql Portfolio Project 
-- -------------------------------------------
-- Data Inspection 
-- _____________________________________________

Select count(*) total_rows
from uber_lyft_data;

Describe uber_lyft_data;

select * 
from uber_lyft_data
limit 10;
-- data cleaning
-- _______________________________________________
#" checking for null values in every colummn"
SELECT
    COUNT(*) - COUNT(id) AS id_nulls,
    COUNT(*) - COUNT(`timestamp`) AS timestamp_nulls,
    COUNT(*) - COUNT(`hour`) AS hour_nulls,
    COUNT(*) - COUNT(`day`) AS day_nulls,
    COUNT(*) - COUNT(`month`) AS month_nulls,
    COUNT(*) - COUNT(datetime) AS datetime_nulls,
    COUNT(*) - COUNT(timezone) AS timezone_nulls,
    COUNT(*) - COUNT(`source`) AS source_nulls,
    COUNT(*) - COUNT(destination) AS destination_nulls,
    COUNT(*) - COUNT(cab_type) AS cab_type_nulls,
    COUNT(*) - COUNT(product_id) AS product_id_nulls,
    COUNT(*) - COUNT(name) AS name_nulls,
    COUNT(*) - COUNT(price) AS price_nulls,
    COUNT(*) - COUNT(distance) AS distance_nulls,
    COUNT(*) - COUNT(surge_multiplier) AS surge_multiplier_nulls,
    COUNT(*) - COUNT(latitude) AS latitude_nulls,
    COUNT(*) - COUNT(longitude) AS longitude_nulls,
    COUNT(*) - COUNT(temperature) AS temperature_nulls,
    COUNT(*) - COUNT(apparentTemperature) AS apparentTemperature_nulls,
    COUNT(*) - COUNT(short_summary) AS short_summary_nulls,
    COUNT(*) - COUNT(long_summary) AS long_summary_nulls,
    COUNT(*) - COUNT(precipIntensity) AS precipIntensity_nulls,
    COUNT(*) - COUNT(precipProbability) AS precipProbability_nulls,
    COUNT(*) - COUNT(humidity) AS humidity_nulls,
    COUNT(*) - COUNT(windSpeed) AS windSpeed_nulls,
    COUNT(*) - COUNT(windGust) AS windGust_nulls,
    COUNT(*) - COUNT(windGustTime) AS windGustTime_nulls,
    COUNT(*) - COUNT(visibility) AS visibility_nulls,
    COUNT(*) - COUNT(temperatureHigh) AS temperatureHigh_nulls,
    COUNT(*) - COUNT(temperatureHighTime) AS temperatureHighTime_nulls,
    COUNT(*) - COUNT(temperatureLow) AS temperatureLow_nulls,
    COUNT(*) - COUNT(temperatureLowTime) AS temperatureLowTime_nulls,
    COUNT(*) - COUNT(apparentTemperatureHigh) AS apparentTemperatureHigh_nulls,
    COUNT(*) - COUNT(apparentTemperatureHighTime) AS apparentTemperatureHighTime_nulls,
    COUNT(*) - COUNT(apparentTemperatureLow) AS apparentTemperatureLow_nulls,
    COUNT(*) - COUNT(apparentTemperatureLowTime) AS apparentTemperatureLowTime_nulls,
    COUNT(*) - COUNT(icon) AS icon_nulls,
    COUNT(*) - COUNT(dewPoint) AS dewPoint_nulls,
    COUNT(*) - COUNT(pressure) AS pressure_nulls,
    COUNT(*) - COUNT(windBearing) AS windBearing_nulls,
    COUNT(*) - COUNT(cloudCover) AS cloudCover_nulls,
    COUNT(*) - COUNT(uvIndex) AS uvIndex_nulls,
    COUNT(*) - COUNT(`visibility.1`) AS visibility_1_nulls,
    COUNT(*) - COUNT(ozone) AS ozone_nulls,
    COUNT(*) - COUNT(sunriseTime) AS sunriseTime_nulls,
    COUNT(*) - COUNT(sunsetTime) AS sunsetTime_nulls,
    COUNT(*) - COUNT(moonPhase) AS moonPhase_nulls,
    COUNT(*) - COUNT(precipIntensityMax) AS precipIntensityMax_nulls,
    COUNT(*) - COUNT(uvIndexTime) AS uvIndexTime_nulls,
    COUNT(*) - COUNT(temperatureMin) AS temperatureMin_nulls,
    COUNT(*) - COUNT(temperatureMinTime) AS temperatureMinTime_nulls,
    COUNT(*) - COUNT(temperatureMax) AS temperatureMax_nulls,
    COUNT(*) - COUNT(temperatureMaxTime) AS temperatureMaxTime_nulls,
    COUNT(*) - COUNT(apparentTemperatureMin) AS apparentTemperatureMin_nulls,
    COUNT(*) - COUNT(apparentTemperatureMinTime) AS apparentTemperatureMinTime_nulls
FROM uber_lyft_data;
-- checking for duplicates
SELECT id,count(*) duplicate_count
from uber_lyft_data
group by id
having count(*) >1;

-- Checking Data Ranges or numerical range check
SELECT
MIN(price) AS min_price,
MAX(price) AS max_price,
MIN(distance) AS min_distance,
MAX(distance) AS max_distance,
MIN(surge_multiplier) AS min_surge,
MAX(surge_multiplier) AS max_surge,
MIN(temperature) AS min_temperature,
MAX(temperature) AS max_temperature,
MIN(apparentTemperature) AS min_apparent_temperature,
MAX(apparentTemperature) AS max_apparent_temperature,
MIN(humidity) AS min_humidity,
MAX(humidity) AS max_humidity,
MIN(windSpeed) AS min_wind_speed,
MAX(windSpeed) AS max_wind_speed,
MIN(windGust) AS min_wind_gust,
MAX(windGust) AS max_wind_gust
FROM uber_lyft_data;
-- -----------------------------------------
-- Exploratory Data Analysis(EDA)
-- -----------------------------------------

-- available cab_types or cab companies 
select distinct cab_type 
from uber_lyft_data;
-- The dataset contains two cab companies: Uber and Lyft.

-- No of rides by each company
select cab_type ,count(*) as rides_count 
from uber_lyft_data
group by cab_type;
-- Uber records a higher number of rides than Lyft, indicates highest share of rides in this dataset.

-- services offered by companies
select  cab_type ,distinct name 
from uber_lyft_data;

-- Ride count with service
select cab_type,name,
count(*) as ride_count from uber_lyft_data
group by cab_type,name
order by ride_count desc;
-- UberXL has the highest ride count in Uber services, and  Lyft Lux Black XL leads in Lyft services.

-- popular pickup location
select source,count(*) source_count from uber_lyft_data 
group by source
order by source_count desc;
-- Theatre District location has higiest ride count making more popular pickup location
-- Mantaining sufficinent  driver availability in this area helps to meet customer demand

-- popular drop-off location
 select destination,count(*) destination_count from uber_lyft_data
group by destination
order by destination_count desc;
--  northeastern University records the highest number of drop-offs, making it the most popular drop-off location in the dataset.

--  most common routes	
select source,destination,count(*) route_count from uber_lyft_data
group by source,destination
order by route_count desc;
-- West End to Northeastern University is the most frequently travelled route in the dataset.
-- North Station to South Station is the lowest ride count among the routes.

-- average ride price for each company
select cab_type, avg(price) 
from uber_lyft_data
group by cab_type;
-- Lyft has a higher average ride price than Uber, indicating that Lyft rides are more expensive on average in this dataset.

-- most rides booked hours
select hour,count(*) ride_count 
from uber_lyft_data
group by `hour`
order by ride_count desc ;
-- Hours 11 and 12 record the highest ride counts, indicating peak ride demand during these hours.

--  most rides booked month
select month ,count(*) ride_count from uber_lyft_data
group by month
order by ride_count desc ;
-- December has more rides than November,indicating higher demand during December in this data set

-- Average price by service
select  name ,cab_type ,avg(price) avg_price from uber_lyft_data
group by name ,cab_type
order by avg_price desc ;
-- Lyft Lux Black XL has the highest average price in Lyft services and  Uber Black SUV has the highest average price in Uber services.

-- average price by route
select  source,destination, avg(price) avg_price from uber_lyft_data
group by source,destination
order by avg_price desc ;
--  Financial District to Boston University records the highest average ride price.

-- percentage of rides by company
select cab_type,count(*) as rides_count,
round((count(*)/(select count(*) from uber_lyft_data))*100,2) as rides_percentage
from uber_lyft_data 
group by cab_type;
-- Uber has more percentage of rides than Lyft 

-- --------------------------
-- Business Analysis
-- --------------------------
-- does surge_multiplier affect the average price
select  surge_multiplier,round(avg(price),2) avg_price from uber_lyft_data
group by surge_multiplier
order by surge_multiplier ;
-- Average ride prices increase as the surge multiplier increases, indicating a positive relationship between surge pricing and ride fares.

-- weather affect on price and demand
select short_summary,count(*) ride_count,avg(price) avg_price 
from uber_lyft_data
group by short_summary
order by ride_count desc;
-- Overcast weather records the highest ride demand, with 19,076 rides.



-- rain intensity effect on price
select precipIntensity,avg(price) avg_price from uber_lyft_data
group by precipIntensity
order by precipIntensity ;
-- Average ride prices  increasing with rain intensity levels, suggesting a possible relationship between rainfall and ride pricing.

-- temperature effect on price
select temperature,avg(price) avg_price from uber_lyft_data
group by temperature
order by temperature ;
-- No consistent relationship was observed between temperature and average ride prices.

-- companies average surge_multiplier 
select cab_type,avg(surge_multiplier) avg_surge_multiplier
from uber_lyft_data
group by cab_type
order by  avg_surge_multiplier desc ;
-- lyft's avg_surge_multiplier is 1.033 and uber's is 1

-- average price per 1 mile
select cab_type,name,avg(price/nullif(distance,0)) per_1mile from uber_lyft_data
group by cab_type,name
order by per_1mile desc;
-- Uber Black SUV has the highest average price per mile, while Lyft Shared has the lowest, highlighting differences in per-mile pricing across services.

-- average price comparion between surge & non_surge rides for each company
select cab_type,
case when surge_multiplier=1 then 'no_surge' else 'surge' end as surge_status,
count(*) as ride_count,avg(price) as avg_price
from uber_lyft_data
group by cab_type,surge_status;
-- Surge rides have higher average prices than non-surge rides.
-- Comparing surge and non-surge prices helps understand the impact of surge pricing on ride fares

-- --------------------------------
-- Advanced Sql Analysis
-- --------------------------------


-- most expensive service  for each company
select cab_type,name,round(avg_price,2)  avg_price from
(
select cab_type,name,
avg(price) as avg_price,
dense_rank() over(partition by cab_type order by avg(price)desc )as price_rank
from uber_lyft_data 
group by cab_type,name
) x
where price_rank=1;
-- Lyft Lux Black XL has the highest average ride price among Lyft services, while Uber Black SUV has the highest among Uber services.

-- for each route lowest average price
select source,destination,name,avg_price from (
select source,destination,name,avg(price) as avg_price ,dense_rank() over(partition by source,destination order by avg(price)) price_rank
from uber_lyft_data
group by source,destination,name) x
where price_rank=1
order by avg_price;
-- -- The lowest-priced service varies across routes, highlighting differences in service pricing for different routes

-- the top 3 most expensive cab services for each cab company
select cab_type,name,avg_price from(
select cab_type,name,avg(price) avg_price,
dense_rank() over(partition by cab_type order by avg(price) desc) as price_rank
from uber_lyft_data
group by cab_type,name) x
where price_rank<=3;
-- Among Lyft services, Lux Black XL, Lux Black, and Lux have the highest average prices.
-- Among Uber services, Black SUV, Black, and UberXL have the highest average prices.

-- popular services for each company based on no of rides
select cab_type,name,no_of_rides from
(select cab_type,name,count(*) as no_of_rides,
dense_rank() over(partition by cab_type order by count(*) desc) as ride_rank
from uber_lyft_data
group by cab_type,name)x
where ride_rank=1
order by no_of_rides desc;
-- UberXL records the highest number of rides among Uber services, while Lyft Lux Black XL is the most popular service among Lyft offerings. based on rides uber's uberxl is famous and in lyft lux black xl is famous

--  services price above their companies average Price
with company_avg_price as(
select cab_type,avg(price) company_price
from uber_lyft_data
group by cab_type),
service_avg_price as(
select cab_type,name,avg(price) service_avg
from uber_lyft_data
group by cab_type,name)
select s.cab_type,s.name,s.service_avg from service_avg_price s
join company_avg_price c
on s.cab_type=c.cab_type
where s.service_avg>c.company_price
order by s.service_avg desc;
-- Lyft Lux Black XL, Lux Black, and Lux have average prices above Lyft's company average.
-- Uber Black and Black SUV have average prices above Uber's company average.

-- peak ride hours for each company based on no of rides
with cte as 
(select cab_type,hour,count(*) ride_count,
dense_rank() over(partition by cab_type order by count(*) desc) ride_rank
from uber_lyft_data
group by cab_type,hour)
select cab_type,hour,ride_count from cte
where ride_rank=1;
-- Lyft records its highest ride demand at hour 12 and  Uber records its highest ride demand at hour 11.

-- top 3 pickup locations for each company
select cab_type,source,no_of_rides from
(select cab_type,source,count(*) no_of_rides ,
dense_rank() over(partition by cab_type order by count(*)desc) ride_rank
from uber_lyft_data
group by cab_type,source)x
where ride_rank<=3
order by no_of_rides desc;
-- Uber's top pickup locations are Theatre District, Northeastern University, and Haymarket Square.
-- Lyft's top pickup locations are Beacon Hill, Financial District, and West End.

-- top 3 hours with highest average rides price for each company
with average_ride_price as
(select cab_type,hour,avg(price) avg_price,
dense_rank() over(partition by cab_type order by avg(price) desc) as price_rank
from uber_lyft_data
group by cab_type,hour)
select * from average_ride_price
where price_rank<=3;
-- For Lyft, hours 7, 14, and 20 record the highest average ride prices.
-- For Uber, hours 21, 16, and 1 record the highest average ride prices.

-- routes with consistent pricing
with cte as(
select cab_type,source,destination,count(*) as ride_count,max(price)-min(price) as price_range
from uber_lyft_data 
group by cab_type,source,destination
having count(*)>=100)
select cab_type,source,destination,ride_count,price_range
from(
select * ,dense_rank() over(partition by cab_type order by price_range) as price_rank
from cte)x
where price_rank=1
-- Among routes with at least 100 rides, Boston University to Back Bay has the smallest price range for Uber (21.5).
-- For Lyft, Haymarket Square to West End has the smallest price range (24.5).
-- These routes show relatively less variation in ride prices compared to other qualifying routes.
