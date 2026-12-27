/*
Business questions answered from the Gold layer.
*/

-- 1. How do sales change year by year?
SELECT
    YEAR(order_date)             AS order_year,
    SUM(sales_amount)            AS total_sales,
    COUNT(DISTINCT customer_key) AS customers
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY YEAR(order_date)
ORDER BY order_year;

-- 2. Which categories bring the most revenue, and what share of the total?
SELECT
    p.category,
    SUM(f.sales_amount) AS total_sales,
    CAST(100.0 * SUM(f.sales_amount) / SUM(SUM(f.sales_amount)) OVER () AS DECIMAL(5,2)) AS pct_of_total
FROM gold.fact_sales AS f
JOIN gold.dim_products AS p ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY total_sales DESC;

-- 3. What are the top 5 products by revenue?
SELECT TOP 5
    p.product_name,
    SUM(f.sales_amount) AS total_sales
FROM gold.fact_sales AS f
JOIN gold.dim_products AS p ON f.product_key = p.product_key
GROUP BY p.product_name
ORDER BY total_sales DESC;

-- 4. Which countries have the most revenue per customer?
SELECT
    c.country,
    COUNT(DISTINCT c.customer_key) AS customers,
    SUM(f.sales_amount)            AS total_sales,
    SUM(f.sales_amount) / COUNT(DISTINCT c.customer_key) AS sales_per_customer
FROM gold.fact_sales AS f
JOIN gold.dim_customers AS c ON f.customer_key = c.customer_key
GROUP BY c.country
ORDER BY sales_per_customer DESC;

-- 5. How many customers ordered once, and how many came back?
WITH customer_orders AS (
    SELECT customer_key, COUNT(DISTINCT order_number) AS orders
    FROM gold.fact_sales
    GROUP BY customer_key
)
SELECT
    CASE WHEN orders = 1 THEN 'One-time' ELSE 'Repeat' END AS customer_type,
    COUNT(*) AS customers
FROM customer_orders
GROUP BY CASE WHEN orders = 1 THEN 'One-time' ELSE 'Repeat' END;
