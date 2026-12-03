-- Sales Performance Dashboard
-- Step 2: analysis queries (MySQL). The dataset has no profit column, so all analysis is on sales.

USE sales_project;

-- 1. Overall numbers (dashboard KPI cards)
SELECT ROUND(SUM(sales), 2) AS total_sales,
       COUNT(DISTINCT order_id) AS total_orders,
       COUNT(DISTINCT customer_id) AS total_customers
FROM superstore;

-- 2. Sales by region
SELECT region, ROUND(SUM(sales), 2) AS total_sales,
       COUNT(DISTINCT order_id) AS orders
FROM superstore
GROUP BY region
ORDER BY total_sales DESC;

-- 3. Sales by category and sub-category
SELECT category, sub_category, ROUND(SUM(sales), 2) AS total_sales
FROM superstore
GROUP BY category, sub_category
ORDER BY total_sales DESC;

-- 4. Top 10 products by sales
SELECT product_name, ROUND(SUM(sales), 2) AS total_sales
FROM superstore
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

-- 5. Monthly sales trend
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       ROUND(SUM(sales), 2) AS total_sales
FROM superstore
GROUP BY month
ORDER BY month;

-- 6. Yearly sales
SELECT YEAR(order_date) AS yr, ROUND(SUM(sales), 2) AS total_sales
FROM superstore
GROUP BY yr
ORDER BY yr;

-- 7. Three best months
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month, ROUND(SUM(sales), 2) AS total_sales
FROM superstore
GROUP BY month
ORDER BY total_sales DESC
LIMIT 3;

-- 8. Three weakest months
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month, ROUND(SUM(sales), 2) AS total_sales
FROM superstore
GROUP BY month
ORDER BY total_sales ASC
LIMIT 3;

-- 9. Average days to ship by ship mode
SELECT ship_mode,
       ROUND(AVG(DATEDIFF(ship_date, order_date)), 1) AS avg_days_to_ship
FROM superstore
GROUP BY ship_mode
ORDER BY avg_days_to_ship;