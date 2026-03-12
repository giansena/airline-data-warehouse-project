-- LOAD PASSENGERS

INSERT INTO passengers
SELECT DISTINCT
    passenger_id,
    first_name,
    last_name,
    gender,
    age,
    nationality
FROM staging_flights;


-- LOAD PILOTS

INSERT INTO pilots (pilot_name)
SELECT DISTINCT pilot_name
FROM staging_flights;


-- LOAD AIRPORTS

INSERT INTO airports (
    airport_name,
    country_code,
    country_name,
    continent
)
SELECT DISTINCT
    airport_name,
    airport_country_code,
    country_name,
    airport_continent
FROM staging_flights;


-- LOAD FLIGHTS

INSERT INTO flights (
    departure_date,
    arrival_airport,
    flight_status,
    airport_id,
    pilot_id
)

SELECT
    STR_TO_DATE(REPLACE(sf.departure_date,'/','-'), '%m-%d-%Y'),
    sf.arrival_airport,
    sf.flight_status,
    a.airport_id,
    p.pilot_id

FROM staging_flights sf

JOIN airports a 
ON TRIM(sf.airport_name) = TRIM(a.airport_name)

JOIN pilots p 
ON TRIM(sf.pilot_name) = TRIM(p.pilot_name);


-- LOAD FACT TABLE

INSERT INTO fact_flights (flight_id, passenger_id)
SELECT 
    f.flight_id,
    p.passenger_id
FROM
    (SELECT flight_id, ROW_NUMBER() OVER() AS rn FROM flights) f
JOIN
    (SELECT passenger_id, ROW_NUMBER() OVER() AS rn FROM passengers) p
ON f.rn = p.rn;


-- ADD FOREIGN KEYS

ALTER TABLE flights
ADD CONSTRAINT fk_airport
FOREIGN KEY (airport_id)
REFERENCES airports(airport_id);

ALTER TABLE flights
ADD CONSTRAINT fk_pilot
FOREIGN KEY (pilot_id)
REFERENCES pilots(pilot_id);

ALTER TABLE fact_flights
ADD CONSTRAINT fk_passenger
FOREIGN KEY (passenger_id)
REFERENCES passengers(passenger_id);

ALTER TABLE fact_flights
ADD CONSTRAINT fk_flight
FOREIGN KEY (flight_id)
REFERENCES flights(flight_id);