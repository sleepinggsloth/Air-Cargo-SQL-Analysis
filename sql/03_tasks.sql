-- 03: Tasks (MySQL)


USE air_cargo;

-- Task: Passengers who travelled on routes 1 to 25
SELECT * FROM passengers_on_flights
WHERE route_id BETWEEN 1 AND 25
ORDER BY route_id;

-- Task: Passengers and revenue in Business class
SELECT COUNT(DISTINCT customer_id) AS customers,
       SUM(no_of_tickets) AS tickets,
       SUM(no_of_tickets * price_per_ticket) AS revenue
FROM ticket_details
WHERE class_id = 'Business';

-- Task: Full name of each customer
SELECT customer_id, CONCAT(first_name, ' ', last_name) AS full_name
FROM customer;

-- Task: Customers who registered and booked a ticket
SELECT DISTINCT c.customer_id, c.first_name, c.last_name
FROM customer c
JOIN ticket_details t ON c.customer_id = t.customer_id;

-- Task: Customers who booked with Emirates
SELECT DISTINCT c.customer_id, c.first_name, c.last_name
FROM customer c
JOIN ticket_details t ON c.customer_id = t.customer_id
WHERE t.brand = 'Emirates';

-- Task: Customers who travelled in Economy Plus
SELECT customer_id, class_id, COUNT(*) AS trips
FROM passengers_on_flights
GROUP BY customer_id, class_id
HAVING class_id = 'Economy Plus';

-- Task: Has revenue crossed 10,000?
SELECT SUM(no_of_tickets * price_per_ticket) AS revenue,
       IF(SUM(no_of_tickets * price_per_ticket) > 10000, 'Yes', 'No') AS crossed_10000
FROM ticket_details;

-- Task: Create a user and grant access (placeholder password)
CREATE USER IF NOT EXISTS 'air_analyst'@'localhost' IDENTIFIED BY 'your_password';
GRANT SELECT, INSERT, UPDATE, DELETE ON air_cargo.* TO 'air_analyst'@'localhost';

-- Task: Maximum ticket price per class (window function)
SELECT DISTINCT class_id,
       MAX(price_per_ticket) OVER (PARTITION BY class_id) AS max_price
FROM ticket_details;

-- Task: Index to speed up route lookups (run once)
CREATE INDEX idx_passenger_route ON passengers_on_flights (route_id);
SELECT * FROM passengers_on_flights WHERE route_id = 4;

-- Task: Execution plan for route 4
EXPLAIN SELECT * FROM passengers_on_flights WHERE route_id = 4;

-- Task: Ticket spend by customer and aircraft, with subtotals
SELECT customer_id, aircraft_id,
       SUM(no_of_tickets * price_per_ticket) AS total_price
FROM ticket_details
GROUP BY customer_id, aircraft_id WITH ROLLUP;

-- Task: View of Business class customers with airline brand
CREATE OR REPLACE VIEW business_class_customers AS
SELECT DISTINCT c.customer_id, c.first_name, c.last_name, t.brand
FROM customer c
JOIN ticket_details t ON c.customer_id = t.customer_id
WHERE t.class_id = 'Business';

SELECT * FROM business_class_customers;

-- Task: Passengers between two route IDs, with a missing-table message
DROP PROCEDURE IF EXISTS passengers_by_route_range;

DELIMITER //
CREATE PROCEDURE passengers_by_route_range(IN p_start INT, IN p_end INT)
BEGIN
    DECLARE EXIT HANDLER FOR 1146
        SELECT 'Error: table does not exist' AS message;

    SELECT * FROM passengers_on_flights
    WHERE route_id BETWEEN p_start AND p_end
    ORDER BY route_id;
END //
DELIMITER ;

CALL passengers_by_route_range(1, 10);

-- Task: Routes longer than 2000 miles
DROP PROCEDURE IF EXISTS long_routes;

DELIMITER //
CREATE PROCEDURE long_routes()
BEGIN
    SELECT * FROM route_details WHERE distance_miles > 2000;
END //
DELIMITER ;

CALL long_routes();

-- Task: Distance categories
DROP PROCEDURE IF EXISTS distance_categories;

DELIMITER //
CREATE PROCEDURE distance_categories()
BEGIN
    SELECT flight_num, distance_miles,
           CASE
               WHEN distance_miles <= 2000 THEN 'SDT'
               WHEN distance_miles <= 6500 THEN 'IDT'
               ELSE 'LDT'
           END AS category
    FROM route_details;
END //
DELIMITER ;

CALL distance_categories();

-- Task: Complimentary services by class
DROP PROCEDURE IF EXISTS ticket_services;
DROP FUNCTION IF EXISTS complimentary_service;

DELIMITER //
CREATE FUNCTION complimentary_service(p_class VARCHAR(20))
RETURNS VARCHAR(3)
DETERMINISTIC
BEGIN
    RETURN IF(p_class IN ('Business', 'Economy Plus'), 'Yes', 'No');
END //

CREATE PROCEDURE ticket_services()
BEGIN
    SELECT p_date, customer_id, class_id,
           complimentary_service(class_id) AS complimentary
    FROM ticket_details;
END //
DELIMITER ;

CALL ticket_services();

-- Task: First customer whose last name ends with Scott (cursor)
DROP PROCEDURE IF EXISTS first_scott;

DELIMITER //
CREATE PROCEDURE first_scott()
BEGIN
    DECLARE v_id INT;
    DECLARE v_first VARCHAR(50);
    DECLARE v_last VARCHAR(50);
    DECLARE cur CURSOR FOR
        SELECT customer_id, first_name, last_name FROM customer
        WHERE last_name LIKE '%Scott'
        ORDER BY customer_id;
    DECLARE CONTINUE HANDLER FOR NOT FOUND BEGIN END;

    OPEN cur;
    FETCH cur INTO v_id, v_first, v_last;
    CLOSE cur;

    SELECT v_id AS customer_id, v_first AS first_name, v_last AS last_name;
END //
DELIMITER ;

CALL first_scott();
