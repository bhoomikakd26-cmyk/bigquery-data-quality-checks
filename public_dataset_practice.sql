
-- BIGQUERY PUBLIC DATASET PRACTICE
-- Dataset: thelook_ecommerce
-- Platform: Google BigQuery

-- 1. Total number of orders
SELECT
    COUNT(*) AS total_orders
FROM
    `bigquery-public-data.thelook_ecommerce.orders`;


-- 2. Count unique customers
SELECT
    COUNT(DISTINCT user_id) AS unique_customers
FROM
    `bigquery-public-data.thelook_ecommerce.orders`;


-- 3. Filter completed orders
SELECT
    status,
    COUNT(*) AS total_orders
FROM
    `bigquery-public-data.thelook_ecommerce.orders`
WHERE
    status = 'Complete'
GROUP BY
    status;


-- 4. Orders by status
SELECT
    status,
    COUNT(*) AS total_orders
FROM
    `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY
    status
ORDER BY
    total_orders DESC;


-- 5. Top 10 customers by number of orders
SELECT
    user_id,
    COUNT(*) AS total_orders
FROM
    `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY
    user_id
ORDER BY
    total_orders DESC
LIMIT 10;


-- 6. Join orders and customers
SELECT
    o.user_id,
    u.first_name,
    u.last_name,
    COUNT(o.order_id) AS total_orders
FROM
    `bigquery-public-data.thelook_ecommerce.orders` AS o
INNER JOIN
    `bigquery-public-data.thelook_ecommerce.users` AS u
ON
    o.user_id = u.id
GROUP BY
    o.user_id,
    u.first_name,
    u.last_name
ORDER BY
    total_orders DESC
LIMIT 10;


-- 7. CTE: Customers with at least 3 orders
WITH customer_orders AS (
    SELECT
        user_id,
        COUNT(*) AS total_orders
    FROM
        `bigquery-public-data.thelook_ecommerce.orders`
    GROUP BY
        user_id
)
SELECT
    user_id,
    total_orders
FROM
    customer_orders
WHERE
    total_orders >= 3
ORDER BY
    total_orders DESC
LIMIT 10;


-- 8. Window function: Rank customers by orders
WITH customer_orders AS (
    SELECT
        user_id,
        COUNT(*) AS total_orders
    FROM
        `bigquery-public-data.thelook_ecommerce.orders`
    GROUP BY
        user_id
)
SELECT
    user_id,
    total_orders,
    RANK() OVER (
        ORDER BY total_orders DESC
    ) AS customer_rank
FROM
    customer_orders
ORDER BY
    customer_rank
LIMIT 10;


-- 9. Revenue by product category
SELECT
    p.category,
    ROUND(SUM(oi.sale_price), 2) AS total_revenue,
    COUNT(*) AS total_items_sold
FROM
    `bigquery-public-data.thelook_ecommerce.order_items` AS oi
INNER JOIN
    `bigquery-public-data.thelook_ecommerce.products` AS p
ON
    oi.product_id = p.id
WHERE
    oi.status = 'Complete'
GROUP BY
    p.category
ORDER BY
    total_revenue DESC
LIMIT 10;


-- 10. Monthly revenue trend
SELECT
    FORMAT_DATE('%Y-%m', DATE(created_at)) AS order_month,
    ROUND(SUM(sale_price), 2) AS monthly_revenue,
    COUNT(*) AS total_items
FROM
    `bigquery-public-data.thelook_ecommerce.order_items`
WHERE
    status = 'Complete'
GROUP BY
    order_month
ORDER BY
    order_month;
