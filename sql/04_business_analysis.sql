-- 04: Business analysis (MySQL)


USE air_cargo;

-- Which airline brand brings in the most revenue?
WITH brand_revenue AS (
    SELECT brand,
           SUM(no_of_tickets * price_per_ticket) AS revenue
    FROM ticket_details
    GROUP BY brand
)
SELECT brand,
       revenue,
       ROUND(100 * revenue / SUM(revenue) OVER (), 1) AS revenue_share_pct
FROM brand_revenue
ORDER BY revenue DESC;

-- Who are the top 5 customers by spend?
SELECT c.customer_id,
       CONCAT(c.first_name, ' ', c.last_name) AS full_name,
       COUNT(*) AS bookings,
       SUM(t.no_of_tickets * t.price_per_ticket) AS total_spend,
       RANK() OVER (ORDER BY SUM(t.no_of_tickets * t.price_per_ticket) DESC) AS spend_rank
FROM customer c
JOIN ticket_details t ON c.customer_id = t.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spend DESC
LIMIT 5;

-- Which routes are busiest?
SELECT r.route_id,
       CONCAT(r.origin_airport, ' - ', r.destination_airport) AS route,
       COUNT(*) AS trips
FROM passengers_on_flights p
JOIN route_details r ON p.route_id = r.route_id
GROUP BY r.route_id, r.origin_airport, r.destination_airport
HAVING COUNT(*) >= 2
ORDER BY trips DESC, r.route_id;

-- Which travel class brings in the most revenue?
SELECT class_id,
       SUM(no_of_tickets) AS tickets_sold,
       SUM(no_of_tickets * price_per_ticket) AS revenue,
       ROUND(AVG(price_per_ticket), 2) AS avg_ticket_price,
       ROUND(100 * SUM(no_of_tickets * price_per_ticket)
             / SUM(SUM(no_of_tickets * price_per_ticket)) OVER (), 1) AS revenue_share_pct
FROM ticket_details
GROUP BY class_id
ORDER BY revenue DESC;
