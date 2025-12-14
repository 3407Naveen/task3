# Task 3: SQL for Data Analysis

## Objective
Use SQL queries to extract and analyze data from a database.

## Tools Used
- SQLite (for simplicity and ease of use)

## Deliverables
- `ecommerce_analysis.sql`: Contains SQL schema creation, sample data insertion, and various analysis queries.
- Screenshots of query outputs (run the queries using SQLite and capture screenshots).

## Dataset
Ecommerce database with tables: customers, products, orders, order_items.

## How to Run
1. Ensure SQLite is installed on your system.
2. Run the SQL file: `sqlite3 ecommerce.db < ecommerce_analysis.sql`
3. This will create the database and execute the queries, displaying outputs in the terminal.

## Queries Included
1. **Basic SELECT**: Retrieve all customers.
2. **INNER JOIN**: Orders with customer names.
3. **GROUP BY and SUM**: Total sales per product.
4. **Subquery**: Customers who have placed orders.
5. **Aggregate with Subquery**: Average order value.
6. **VIEW**: Order summaries.
7. **INDEX**: Optimize queries on order_date.
8. **Filtered Query**: Orders in a date range.

## Outcome
Demonstrates proficiency in SQL for data manipulation and analysis, including joins, aggregates, subqueries, views, and optimization.
