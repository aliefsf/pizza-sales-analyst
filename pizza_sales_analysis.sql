
-- =====================================================
-- PROJECT: PIZZA SALES ANALYSIS
-- DATABASE: MySQL
-- TABLE: pizza_sales_1
-- =====================================================


-- =====================================================
-- 1. DATA VALIDATION
-- =====================================================

-- 1.1 Check total rows
SELECT COUNT(*) AS total_rows
FROM pizza_sales_1;

-- 1.2 Check NULL values
SELECT
    SUM(pizza_id IS NULL) AS null_pizza_id,
    SUM(order_id IS NULL) AS null_order_id,
    SUM(pizza_name_id IS NULL) AS null_pizza_name_id,
    SUM(quantity IS NULL) AS null_quantity,
    SUM(order_date IS NULL) AS null_order_date,
    SUM(order_time IS NULL) AS null_order_time,
    SUM(unit_price IS NULL) AS null_unit_price,
    SUM(total_price IS NULL) AS null_total_price,
    SUM(pizza_size IS NULL) AS null_pizza_size,
    SUM(pizza_category IS NULL) AS null_pizza_category,
    SUM(pizza_ingredients IS NULL) AS null_pizza_ingredients,
    SUM(pizza_name IS NULL) AS null_pizza_name
FROM pizza_sales_1;

-- 1.3 Check duplicate pizza_id
SELECT
    pizza_id,
    COUNT(*) AS duplicate_count
FROM pizza_sales_1
GROUP BY pizza_id
HAVING COUNT(*) > 1;


-- =====================================================
-- 2. DATA CLEANING
-- Dokumentasi proses yang telah dilakukan.
-- Jalankan bagian ini hanya pada tabel hasil import mentah.
-- Jangan jalankan ulang pada tabel yang sudah dibersihkan.
-- =====================================================

-- 2.1 Create backup table
-- CREATE TABLE pizza_sales_1_backup AS
-- SELECT * FROM pizza_sales_1;

-- 2.2 Correct data types
-- ALTER TABLE pizza_sales_1
-- MODIFY pizza_id INT,
-- MODIFY order_id INT,
-- MODIFY quantity INT;

-- 2.3 Add new date column
-- ALTER TABLE pizza_sales_1
-- ADD COLUMN order_date_new DATE;

-- 2.4 Convert mixed date formats
-- UPDATE pizza_sales_1
-- SET order_date_new =
--     CASE
--         WHEN order_date LIKE '%-%'
--             THEN STR_TO_DATE(order_date, '%d-%m-%Y')
--         WHEN order_date LIKE '%/%'
--             THEN STR_TO_DATE(order_date, '%c/%e/%Y')
--     END;

-- 2.5 Replace old date column
-- ALTER TABLE pizza_sales_1
-- DROP COLUMN order_date,
-- CHANGE order_date_new order_date DATE;

-- 2.6 Add new time column
-- ALTER TABLE pizza_sales_1
-- ADD COLUMN order_time_new TIME;

-- 2.7 Convert time format
-- UPDATE pizza_sales_1
-- SET order_time_new = STR_TO_DATE(order_time, '%H:%i:%s');

-- 2.8 Replace old time column
-- ALTER TABLE pizza_sales_1
-- DROP COLUMN order_time,
-- CHANGE order_time_new order_time TIME;


-- =====================================================
-- 3. BUSINESS QUESTION 1: SALES PERFORMANCE
-- =====================================================

-- Analyze overall sales performance
SELECT
    SUM(total_price) AS total_revenue,
    SUM(quantity) AS total_pizza_sold,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(
        SUM(total_price) / COUNT(DISTINCT order_id), 2
    ) AS average_order_value
FROM pizza_sales_1;


-- =====================================================
-- 4. BUSINESS QUESTION 2: PRODUCT PERFORMANCE
-- =====================================================

-- 4.1 Top 5 best-selling pizzas
SELECT
    pizza_name,
    SUM(quantity) AS total_pizza_sold
FROM pizza_sales_1
GROUP BY pizza_name
ORDER BY total_pizza_sold DESC
LIMIT 5;

-- 4.2 Bottom 5 lowest-selling pizzas
SELECT
    pizza_name,
    SUM(quantity) AS total_pizza_sold
FROM pizza_sales_1
GROUP BY pizza_name
ORDER BY total_pizza_sold ASC
LIMIT 5;

-- 4.3 Top 5 pizzas by revenue
SELECT
    pizza_name,
    SUM(total_price) AS total_revenue
FROM pizza_sales_1
GROUP BY pizza_name
ORDER BY total_revenue DESC
LIMIT 5;

-- 4.4 Bottom 5 pizzas by revenue
SELECT
    pizza_name,
    SUM(total_price) AS total_revenue
FROM pizza_sales_1
GROUP BY pizza_name
ORDER BY total_revenue ASC
LIMIT 5;


-- =====================================================
-- 5. BUSINESS QUESTION 3: SALES TREND
-- =====================================================

-- 5.1 Sales trend by hour
SELECT
    HOUR(order_time) AS order_hour,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_pizza_sold,
    SUM(total_price) AS total_revenue
FROM pizza_sales_1
GROUP BY HOUR(order_time)
ORDER BY order_hour ASC;

-- 5.2 Sales trend by day
SELECT
    DAYNAME(order_date) AS order_day,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_pizza_sold,
    SUM(total_price) AS total_revenue
FROM pizza_sales_1
GROUP BY
    DAYNAME(order_date),
    DAYOFWEEK(order_date)
ORDER BY DAYOFWEEK(order_date);

-- 5.3 Sales trend by month
SELECT
    MONTHNAME(order_date) AS order_month,
    MONTH(order_date) AS month_number,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_pizza_sold,
    SUM(total_price) AS total_revenue
FROM pizza_sales_1
GROUP BY
    MONTH(order_date),
    MONTHNAME(order_date)
ORDER BY month_number ASC;


-- =====================================================
-- 6. BUSINESS QUESTION 4: PRODUCT PREFERENCE
-- =====================================================

-- 6.1 Sales by pizza size
SELECT
    pizza_size,
    SUM(quantity) AS total_pizza_sold,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(total_price) AS total_revenue
FROM pizza_sales_1
GROUP BY pizza_size
ORDER BY total_pizza_sold DESC;

-- 6.2 Sales by pizza category
SELECT
    pizza_category,
    SUM(quantity) AS total_pizza_sold,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(total_price) AS total_revenue
FROM pizza_sales_1
GROUP BY pizza_category
ORDER BY total_pizza_sold DESC;


-- =====================================================
-- END OF PROJECT
-- =====================================================
