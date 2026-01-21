-- 1. SCHEMA DESIGN

-- Customers dimension table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name TEXT,
    country TEXT
);


-- Products dimension table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name TEXT,
    product_category TEXT
);


-- Orders fact table
CREATE TABLE fact_orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    order_status TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


-- 2. BASIC DATA EXPLORATION

SELECT *
FROM fact_orders
LIMIT 10;


-- 3. TOTAL REVENUE BY PRODUCT CATEGORY
-- Only completed orders are included

SELECT p.product_category,
SUM(f.quantity * f.unit_price) AS total_revenue
FROM fact_orders f
JOIN products p
ON f.product_id = p.product_id
WHERE f.order_status = 'completed'
GROUP BY p.product_category
ORDER BY total_revenue DESC;


-- 4. MONTHLY REVENUE TREND USING A CTE

WITH monthly_revenue AS (
    SELECT DATE_TRUNC('month', order_date) AS order_month,
    SUM(quantity * unit_price) AS revenue
    FROM fact_orders
    WHERE order_status = 'completed'
    GROUP BY DATE_TRUNC('month', order_date)
)
SELECT order_month, revenue
FROM monthly_revenue
ORDER BY order_month;


-- 5. CUSTOMER SPEND RANKING
-- Uses window functions

WITH customer_spend AS (
    SELECT customer_id,
    SUM(quantity * unit_price) AS total_spent
    FROM fact_orders
    WHERE order_status = 'completed'
    GROUP BY customer_id
)

SELECT customer_id, total_spent,
RANK() OVER (ORDER BY total_spent DESC) AS spend_rank
FROM customer_spend
ORDER BY spend_rank;


-- 6. ORDER STATUS DISTRIBUTION
-- Useful for monitoring pipeline health

SELECT order_status,
COUNT(*) AS order_count
FROM fact_orders
GROUP BY order_status
ORDER BY order_count DESC;


-- 7. DATA QUALITY CHECKS

-- Null checks on key fields
SELECT
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS null_order_ids,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS null_customer_ids,
    SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS null_product_ids,
    SUM(CASE WHEN order_date IS NULL THEN 1 ELSE 0 END) AS null_order_dates
FROM fact_orders;


-- Validate numeric values
SELECT *
FROM fact_orders
WHERE quantity < 0
OR unit_price < 0;


-- Check for duplicate order IDs
SELECT order_id,
COUNT(*) AS duplicate_count
FROM fact_orders
GROUP BY order_id
HAVING COUNT(*) > 1;