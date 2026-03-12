-- Flights per airport

SELECT 
    a.airport_name,
    COUNT(*) AS total_flights
FROM flights f
JOIN airports a 
ON f.airport_id = a.airport_id
GROUP BY a.airport_name
ORDER BY total_flights DESC;


-- Flights per pilot

SELECT 
    p.pilot_name,
    COUNT(*) AS flights_flown
FROM flights f
JOIN pilots p
ON f.pilot_id = p.pilot_id
GROUP BY p.pilot_name
ORDER BY flights_flown DESC;


-- Flight status distribution

SELECT 
    flight_status,
    COUNT(*) AS total
FROM flights
GROUP BY flight_status
ORDER BY total DESC;


-- Passengers by nationality

SELECT 
    pa.nationality,
    COUNT(*) AS total_flights
FROM fact_flights ff
JOIN passengers pa
ON ff.passenger_id = pa.passenger_id
GROUP BY pa.nationality
ORDER BY total_flights DESC;


-- Flights per year

SELECT 
    YEAR(departure_date) AS year,
    COUNT(*) AS total_flights
FROM flights
GROUP BY year
ORDER BY year;


-- Passengers per continent

SELECT
    a.continent,
    COUNT(*) AS total_passengers
FROM fact_flights ff
JOIN flights f
ON ff.flight_id = f.flight_id
JOIN airports a
ON f.airport_id = a.airport_id
GROUP BY a.continent
ORDER BY total_passengers DESC;