-- Questions about the fleet, answered with SQL.
-- Run schema.sql and insert_data.sql first.

-- 1. Show all trips (first look at the data)
SELECT * FROM trips;

-- 2. Which trips are longer than 400 km? (WHERE, ORDER BY)
SELECT trip_id, start_city, end_city, distance_km
FROM trips
WHERE distance_km > 400
ORDER BY distance_km DESC;

-- 3. How many trips and total kilometers per driver? (JOIN, GROUP BY)
SELECT d.name,
       COUNT(t.trip_id)    AS trips,
       SUM(t.distance_km)  AS total_km
FROM drivers d
JOIN trips t ON t.driver_id = d.driver_id
GROUP BY d.driver_id
ORDER BY total_km DESC;

-- 4. Average fuel consumption per 100 km, per driver
SELECT d.name,
       ROUND(SUM(t.fuel_liters) * 100.0 / SUM(t.distance_km), 1) AS liters_per_100km
FROM drivers d
JOIN trips t ON t.driver_id = d.driver_id
GROUP BY d.driver_id
ORDER BY liters_per_100km;

-- 5. Profit per trip (revenue minus fuel cost), best 5 trips
SELECT trip_id, start_city, end_city,
       ROUND(revenue - fuel_cost, 2) AS profit
FROM trips
ORDER BY profit DESC
LIMIT 5;

-- 6. Which truck earned the most profit? (3 tables joined)
SELECT tr.plate, tr.model,
       ROUND(SUM(t.revenue - t.fuel_cost), 2) AS total_profit
FROM trucks tr
JOIN trips t ON t.truck_id = tr.truck_id
GROUP BY tr.truck_id
ORDER BY total_profit DESC;

-- 7. Which cities are visited most often as a destination?
SELECT end_city, COUNT(*) AS arrivals
FROM trips
GROUP BY end_city
ORDER BY arrivals DESC, end_city;

-- 8. Drivers with more than 1000 km in total (HAVING)
SELECT d.name, SUM(t.distance_km) AS total_km
FROM drivers d
JOIN trips t ON t.driver_id = d.driver_id
GROUP BY d.driver_id
HAVING SUM(t.distance_km) > 1000;

-- 9. Drivers who have not driven any trip (LEFT JOIN)
SELECT d.name
FROM drivers d
LEFT JOIN trips t ON t.driver_id = d.driver_id
WHERE t.trip_id IS NULL;

-- 10. Running total of kilometers over time (window function)
SELECT trip_date, distance_km,
       SUM(distance_km) OVER (ORDER BY trip_date, trip_id) AS running_km
FROM trips;
