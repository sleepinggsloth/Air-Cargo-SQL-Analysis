-- Air Cargo Analysis (MySQL 8.0.16 or later)
-- 01: Database and tables
-- Dates are loaded as text (DD-MM-YYYY) and converted in 02_data_cleaning.sql

CREATE DATABASE IF NOT EXISTS air_cargo;
USE air_cargo;

CREATE TABLE customer (
    customer_id    INT PRIMARY KEY,
    first_name     VARCHAR(50) NOT NULL,
    last_name      VARCHAR(50) NOT NULL,
    date_of_birth  VARCHAR(10),
    gender         CHAR(1)
);

CREATE TABLE route_details (
    route_id             INT NOT NULL UNIQUE,
    flight_num           INT NOT NULL CHECK (flight_num > 0),
    origin_airport       CHAR(3) NOT NULL,
    destination_airport  CHAR(3) NOT NULL,
    aircraft_id          VARCHAR(20) NOT NULL,
    distance_miles       INT NOT NULL CHECK (distance_miles > 0)
);

CREATE TABLE passengers_on_flights (
    customer_id  INT NOT NULL,
    aircraft_id  VARCHAR(20),
    route_id     INT NOT NULL,
    depart       CHAR(3),
    arrival      CHAR(3),
    seat_num     VARCHAR(10),
    class_id     VARCHAR(20),
    travel_date  VARCHAR(10),
    flight_num   INT,
    FOREIGN KEY (customer_id) REFERENCES customer (customer_id),
    FOREIGN KEY (route_id) REFERENCES route_details (route_id)
);

CREATE TABLE ticket_details (
    p_date            VARCHAR(10),
    customer_id       INT NOT NULL,
    aircraft_id       VARCHAR(20),
    class_id          VARCHAR(20),
    no_of_tickets     INT,
    a_code            CHAR(3),
    price_per_ticket  DECIMAL(10,2),
    brand             VARCHAR(50),
    FOREIGN KEY (customer_id) REFERENCES customer (customer_id)
);

USE air_cargo;
SELECT 'customer' AS table_name, COUNT(*) AS total_rows FROM customer
UNION ALL
SELECT 'route_details', COUNT(*) FROM route_details
UNION ALL
SELECT 'passengers_on_flights', COUNT(*) FROM passengers_on_flights
UNION ALL
SELECT 'ticket_details', COUNT(*) FROM ticket_details;
