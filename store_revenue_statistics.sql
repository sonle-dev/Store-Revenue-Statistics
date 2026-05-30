CREATE DATABASE StoreRevenueDB;
CREATE SCHEMA sales;

CREATE TABLE sales.orders
(
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount NUMERIC(10,2) NOT NULL
);

INSERT INTO sales.orders
(
    customer_id,
    order_date,
    total_amount
)
VALUES
    (1, '2023-01-15', 12000000),
    (2, '2023-05-20', 18000000),
    (3, '2023-10-10', 25000000),
    (4, '2024-02-12', 30000000),
    (5, '2024-06-18', 45000000),
    (6, '2024-11-25', 10000000),
    (7, '2025-03-05', 22000000),
    (8, '2025-08-14', 35000000);


SELECT
    id,
    customer_id,
    order_date,
    total_amount
FROM sales.orders;

SELECT
    SUM(total_amount) AS total_revenue,
    COUNT(id) AS total_orders,
    AVG(total_amount) AS average_order_value
FROM sales.orders;

SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    SUM(total_amount) AS total_revenue
FROM sales.orders
GROUP BY
    EXTRACT(YEAR FROM order_date)
ORDER BY
    order_year ASC;

SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    SUM(total_amount) AS total_revenue
FROM sales.orders
GROUP BY
    EXTRACT(YEAR FROM order_date)
HAVING
    SUM(total_amount) > 50000000
ORDER BY
    total_revenue DESC;

SELECT
    id,
    customer_id,
    order_date,
    total_amount
FROM sales.orders
ORDER BY
    total_amount DESC
    LIMIT 5;