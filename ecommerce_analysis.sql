-- Ecommerce SQL Database Analysis
-- Schema: customers, products, orders, order_items

-- Create tables
CREATE TABLE customers (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE
);

CREATE TABLE products (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    price REAL NOT NULL
);

CREATE TABLE orders (
    id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_items (
    id INTEGER PRIMARY KEY,
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Insert sample data
INSERT INTO customers (name, email) VALUES
('Alice Johnson', 'alice@example.com'),
('Bob Smith', 'bob@example.com'),
('Charlie Brown', 'charlie@example.com');

INSERT INTO products (name, price) VALUES
('Laptop', 999.99),
('Mouse', 25.50),
('Keyboard', 75.00),
('Monitor', 299.99);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-01-15'),
(2, '2023-01-20'),
(1, '2023-02-10');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(3, 4, 1),
(3, 1, 1);

-- Query 1: Select all customers
SELECT * FROM customers;

-- Query 2: Select orders with customer names (INNER JOIN)
SELECT o.id, c.name, o.order_date
FROM orders o
INNER JOIN customers c ON o.customer_id = c.id;

-- Query 3: Total sales per product (GROUP BY, SUM)
SELECT p.name, SUM(oi.quantity * p.price) AS total_sales
FROM order_items oi
JOIN products p ON oi.product_id = p.id
GROUP BY p.id, p.name
ORDER BY total_sales DESC;

-- Query 4: Customers who have placed orders (subquery)
SELECT name, email
FROM customers
WHERE id IN (SELECT DISTINCT customer_id FROM orders);

-- Query 5: Average order value (aggregate, subquery)
SELECT AVG(order_total) AS avg_order_value
FROM (
    SELECT o.id, SUM(oi.quantity * p.price) AS order_total
    FROM orders o
    JOIN order_items oi ON o.id = oi.order_id
    JOIN products p ON oi.product_id = p.id
    GROUP BY o.id
);

-- Query 6: Create view for order summaries
CREATE VIEW order_summaries AS
SELECT o.id, c.name AS customer_name, o.order_date, SUM(oi.quantity * p.price) AS total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
GROUP BY o.id, c.name, o.order_date;

SELECT * FROM order_summaries;

-- Query 7: Optimize with index on order_date
CREATE INDEX idx_order_date ON orders(order_date);

-- Query 8: Orders in a date range (using index)
SELECT * FROM orders WHERE order_date BETWEEN '2023-01-01' AND '2023-01-31';
