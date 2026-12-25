-- Air Cargo Analysis
-- 02: Data cleaning
-- Run once, after all four tables are loaded.
USE air_cargo;

-- Allow updates without a key column (MySQL Workbench safe mode)
SET SQL_SAFE_UPDATES = 0;

-- 1. Fix misspelled class and brand names
UPDATE passengers_on_flights SET class_id = 'Business' WHERE class_id = 'Bussiness';
UPDATE ticket_details SET class_id = 'Business' WHERE class_id = 'Bussiness';
UPDATE ticket_details SET brand = 'British Airways' WHERE brand = 'Bristish Airways';

-- 2. Convert DD-MM-YYYY text into real dates
UPDATE customer SET date_of_birth = STR_TO_DATE(date_of_birth, '%d-%m-%Y');
ALTER TABLE customer MODIFY date_of_birth DATE;

UPDATE passengers_on_flights SET travel_date = STR_TO_DATE(travel_date, '%d-%m-%Y');
ALTER TABLE passengers_on_flights MODIFY travel_date DATE;

UPDATE ticket_details SET p_date = STR_TO_DATE(p_date, '%d-%m-%Y');
ALTER TABLE ticket_details MODIFY p_date DATE;

SET SQL_SAFE_UPDATES = 1;

-- 3. Checks
SELECT class_id, COUNT(*) AS total FROM ticket_details GROUP BY class_id;
SELECT brand, COUNT(*) AS total FROM ticket_details GROUP BY brand;
SELECT MIN(travel_date) AS first_trip, MAX(travel_date) AS last_trip FROM passengers_on_flights;
