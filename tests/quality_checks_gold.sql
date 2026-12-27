/*
Quality checks for the Gold layer. Expectation for every query: no results.
*/

-- Surrogate and business keys must be unique
SELECT customer_key, COUNT(*) AS row_count
FROM gold.dim_customers
GROUP BY customer_key
HAVING COUNT(*) > 1;

SELECT customer_id, COUNT(*) AS row_count
FROM gold.dim_customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT product_key, COUNT(*) AS row_count
FROM gold.dim_products
GROUP BY product_key
HAVING COUNT(*) > 1;

SELECT product_number, COUNT(*) AS row_count
FROM gold.dim_products
GROUP BY product_number
HAVING COUNT(*) > 1;

-- Every sales row must match a customer and a product
SELECT *
FROM gold.fact_sales
WHERE customer_key IS NULL OR product_key IS NULL;
