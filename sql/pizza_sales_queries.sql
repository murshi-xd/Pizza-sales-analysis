-- Pizza sales analysis, written for Google BigQuery.
-- Load data/pizza_sales.xlsx (saved as CSV) into a table called pizza_sales.sales first.


-- KEY FIGURES

-- 1. Total revenue
SELECT ROUND(SUM(total_price), 2) AS total_revenue
FROM `pizza_sales.sales`;

-- 2. Average order value
SELECT ROUND(SUM(total_price) / COUNT(DISTINCT order_id), 2) AS avg_order_value
FROM `pizza_sales.sales`;

-- 3. Total pizzas sold
SELECT SUM(quantity) AS total_pizzas_sold
FROM `pizza_sales.sales`;

-- 4. Total orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM `pizza_sales.sales`;

-- 5. Average pizzas per order
SELECT ROUND(SUM(quantity) / COUNT(DISTINCT order_id), 2) AS avg_pizzas_per_order
FROM `pizza_sales.sales`;


-- TRENDS

-- 6. Orders by day of the week
SELECT
    FORMAT_DATE('%A', order_date) AS order_day,
    COUNT(DISTINCT order_id) AS total_orders
FROM `pizza_sales.sales`
GROUP BY order_day
ORDER BY total_orders DESC;

-- 7. Orders by month
SELECT
    FORMAT_DATE('%B', order_date) AS order_month,
    COUNT(DISTINCT order_id) AS total_orders
FROM `pizza_sales.sales`
GROUP BY order_month
ORDER BY total_orders DESC;

-- 8. Orders by week
SELECT
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(WEEK FROM order_date) AS week_number,
    COUNT(DISTINCT order_id) AS total_orders
FROM `pizza_sales.sales`
GROUP BY order_year, week_number
ORDER BY order_year, week_number;

-- 9. Pizzas sold by hour
SELECT
    EXTRACT(HOUR FROM order_time) AS order_hour,
    SUM(quantity) AS total_pizzas_sold
FROM `pizza_sales.sales`
GROUP BY order_hour
ORDER BY order_hour;


-- CATEGORIES AND SIZES

-- 10. Share of revenue by category
SELECT
    pizza_category,
    ROUND(SUM(total_price) * 100 / (SELECT SUM(total_price) FROM `pizza_sales.sales`), 2) AS percentage
FROM `pizza_sales.sales`
GROUP BY pizza_category
ORDER BY percentage DESC;

-- 11. Share of revenue by size
SELECT
    pizza_size,
    ROUND(SUM(total_price) * 100 / (SELECT SUM(total_price) FROM `pizza_sales.sales`), 2) AS percentage
FROM `pizza_sales.sales`
GROUP BY pizza_size
ORDER BY percentage DESC;

-- 12. Pizzas sold by category
SELECT
    pizza_category,
    SUM(quantity) AS total_pizzas_sold
FROM `pizza_sales.sales`
GROUP BY pizza_category
ORDER BY total_pizzas_sold DESC;


-- BEST AND WORST SELLERS

-- 13. Best five pizzas by revenue
SELECT
    pizza_name,
    ROUND(SUM(total_price), 2) AS total_revenue
FROM `pizza_sales.sales`
GROUP BY pizza_name
ORDER BY total_revenue DESC
LIMIT 5;

-- 14. Worst five pizzas by revenue
SELECT
    pizza_name,
    ROUND(SUM(total_price), 2) AS total_revenue
FROM `pizza_sales.sales`
GROUP BY pizza_name
ORDER BY total_revenue ASC
LIMIT 5;

-- 15. Best five pizzas by quantity
SELECT
    pizza_name,
    SUM(quantity) AS total_quantity
FROM `pizza_sales.sales`
GROUP BY pizza_name
ORDER BY total_quantity DESC
LIMIT 5;

-- 16. Worst five pizzas by quantity
SELECT
    pizza_name,
    SUM(quantity) AS total_quantity
FROM `pizza_sales.sales`
GROUP BY pizza_name
ORDER BY total_quantity ASC
LIMIT 5;

-- 17. Best five pizzas by number of orders
SELECT
    pizza_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM `pizza_sales.sales`
GROUP BY pizza_name
ORDER BY total_orders DESC
LIMIT 5;

-- 18. Worst five pizzas by number of orders
SELECT
    pizza_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM `pizza_sales.sales`
GROUP BY pizza_name
ORDER BY total_orders ASC
LIMIT 5;
