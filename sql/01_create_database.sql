CREATE DATABASE airline_project;

USE airline_project;

-- DIMENSION TABLES

CREATE TABLE airports (
    airport_id INT AUTO_INCREMENT PRIMARY KEY,
    airport_name VARCHAR(100),
    country_code VARCHAR(10),
    country_name VARCHAR(50),
    continent VARCHAR(50)
);

CREATE TABLE pilots (
    pilot_id INT AUTO_INCREMENT PRIMARY KEY,
    pilot_name VARCHAR(100)
);

CREATE TABLE passengers (
    passenger_id VARCHAR(20) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    nationality VARCHAR(50)
);

-- FACT TABLE

CREATE TABLE flights (
    flight_id INT AUTO_INCREMENT PRIMARY KEY,
    departure_date DATE,
    arrival_airport VARCHAR(100),
    flight_status VARCHAR(50),
    airport_id INT,
    pilot_id INT
);

CREATE TABLE fact_flights (
    fact_id INT AUTO_INCREMENT PRIMARY KEY,
    passenger_id VARCHAR(20),
    flight_id INT
);