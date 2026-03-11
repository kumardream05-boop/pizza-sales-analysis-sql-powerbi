-- =========================================
-- Pizza Sales Analysis Project
-- Tools Used: PostgreSQL (pgAdmin), Power BI
-- =========================================


-- =========================================
-- Table Creation
-- =========================================

DROP TABLE IF EXISTS pizza_sales;

CREATE TABLE pizza_sales (
    pizza_id INT,
    order_id INT,
    pizza_name_id VARCHAR(50),
    quantity INT,
    order_date DATE,
    order_time TIME,
    unit_price NUMERIC(10,2),
    total_price NUMERIC(10,2),
    pizza_size VARCHAR(5),
    pizza_category VARCHAR(20),
    pizza_ingredients TEXT,
    pizza_name VARCHAR(100)
);


-- =========================================
-- KPI Analysis
-- =========================================

-- 1. Total Revenue
SELECT SUM(total_price) AS "Total Revenue"
FROM pizza_sales;

-- 2. Average Order Value
SELECT SUM(total_price) / COUNT(DISTINCT order_id) AS "Average Order Value"
FROM pizza_sales;

-- 3. Total Pizzas Sold
SELECT SUM(quantity) AS "Total Pizza Sold"
FROM pizza_sales;

-- 4. Total Orders
SELECT COUNT(DISTINCT order_id) AS "Total Orders"
FROM pizza_sales;

-- 5. Average Pizzas Per Order
SELECT 
CAST(SUM(quantity) AS DECIMAL(10,2)) /
CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) 
AS "Average Pizzas Per Order"
FROM pizza_sales;


-- =========================================
-- Sales Trends
-- =========================================

-- Daily Trend for Total Orders
SELECT 
TO_CHAR(order_date, 'FMDAY') AS "Order Day",
COUNT(DISTINCT order_id) AS "Total Orders"
FROM pizza_sales
GROUP BY EXTRACT(DOW FROM order_date), TO_CHAR(order_date, 'FMDAY')
ORDER BY EXTRACT(DOW FROM order_date);


-- Monthly Trend for Orders
SELECT 
TO_CHAR(order_date, 'MONTH') AS "Order Month",
COUNT(DISTINCT order_id) AS "Total Orders"
FROM pizza_sales
GROUP BY EXTRACT(MONTH FROM order_date), TO_CHAR(order_date, 'MONTH')
ORDER BY EXTRACT(MONTH FROM order_date);


-- =========================================
-- Sales Distribution
-- =========================================

-- % of Sales by Pizza Category
SELECT pizza_category,
CAST(
CAST(SUM(total_price) * 100.0 AS DECIMAL(10,2)) /
CAST(SUM(SUM(total_price)) OVER () AS DECIMAL(10,2))
AS DECIMAL(10,2)
) AS "Percentage of Sales"
FROM pizza_sales
GROUP BY pizza_category
ORDER BY "Percentage of Sales" DESC;


-- % of Sales by Pizza Size
SELECT pizza_size,
CAST(
CAST(SUM(total_price) * 100.0 AS DECIMAL(10,2)) /
CAST(SUM(SUM(total_price)) OVER () AS DECIMAL(10,2))
AS DECIMAL(10,2)
) AS "Percentage of Sales"
FROM pizza_sales
GROUP BY pizza_size
ORDER BY "Percentage of Sales" DESC;


-- =========================================
-- Product Performance
-- =========================================

-- Top 5 Pizzas by Revenue
SELECT pizza_name, SUM(total_price) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue DESC
LIMIT 5;


-- Bottom 5 Pizzas by Revenue
SELECT pizza_name, SUM(total_price) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue ASC
LIMIT 5;


-- Top 5 Pizzas by Quantity
SELECT pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold DESC
LIMIT 5;


-- Bottom 5 Pizzas by Quantity
SELECT pizza_name, SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold ASC
LIMIT 5;


-- Top 5 Pizzas by Total Orders
SELECT pizza_name, COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders DESC
LIMIT 5;


-- Bottom 5 Pizzas by Total Orders
SELECT pizza_name, COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders ASC
LIMIT 5;