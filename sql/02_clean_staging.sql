-- Renombre columnas del staging dataset

ALTER TABLE staging_flights
CHANGE `ï»¿Passenger ID` passenger_id VARCHAR(20);

ALTER TABLE staging_flights
CHANGE `First Name` first_name VARCHAR(50);

ALTER TABLE staging_flights
CHANGE `Last Name` last_name VARCHAR(50);

ALTER TABLE staging_flights
CHANGE `Gender` gender VARCHAR(10);

ALTER TABLE staging_flights
CHANGE `Age` age INT;

ALTER TABLE staging_flights
CHANGE `Nationality` nationality VARCHAR(50);

ALTER TABLE staging_flights 
CHANGE `Airport Name` airport_name TEXT;

ALTER TABLE staging_flights 
CHANGE `Airport Country Code` airport_country_code TEXT;

ALTER TABLE staging_flights 
CHANGE `Country Name` country_name TEXT;

ALTER TABLE staging_flights 
CHANGE `Airport Continent` airport_continent TEXT;

ALTER TABLE staging_flights 
CHANGE `Departure Date` departure_date TEXT;

ALTER TABLE staging_flights 
CHANGE `Arrival Airport` arrival_airport TEXT;

ALTER TABLE staging_flights 
CHANGE `Pilot Name` pilot_name TEXT;

ALTER TABLE staging_flights 
CHANGE `Flight Status;` flight_status TEXT;