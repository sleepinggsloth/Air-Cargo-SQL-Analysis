# Air Cargo SQL Analysis

SQL analysis of airline data to identify regular customers, busiest routes and ticket revenue using MySQL.

## Business Problem
Air Cargo wants to understand its regular customers, busiest routes and ticket sales to improve travel and booking for customers.

## Dataset
A small sample dataset, available in the `data/` folder, with four tables: customer (50 rows), route_details (49), passengers_on_flights (50) and ticket_details (50).

![ER diagram](sql/er_diagram.png)

## Tools and SQL Concepts
MySQL Workbench: joins, aggregations, CTEs, window functions, ROLLUP, views, indexes, stored procedures, functions and cursors.

## Key Findings
- Emirates brings in the most ticket revenue (36.7%).
- Business and First Class generate 71% of revenue from 26 of 50 tickets.
- Roger Walson is the top customer, spending 1,225 across 3 bookings.
- JFK-LAX and CAK-ANI are the busiest routes, with 3 trips each.

## Recommendations
- Offer loyalty benefits to high-spending, repeat customers.
- Promote Business and First Class, which drive most of the revenue.
- Track route demand over a larger dataset before adding aircraft.

## How to Run
1. Run `sql/01_create_tables.sql`.
2. Import the files from `data/` into the matching tables (`routes.csv` goes into `route_details`).
3. Run `sql/02_data_cleaning.sql`, then `sql/03_tasks.sql` and `sql/04_business_analysis.sql`.
