-- E-commerce Sales, Profitability & Customer Retention Analysis
-- Import data/cleaned_sales_data.csv into SQLite as cleaned_sales_data.
-- Dates are stored as ISO strings (YYYY-MM-DD).

-- 1. Overall KPIs
SELECT
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(SUM(Profit) / NULLIF(SUM(Sales), 0), 4) AS profit_margin,
    COUNT(DISTINCT Order_ID) AS total_orders,
    COUNT(DISTINCT Customer_ID) AS unique_customers,
    ROUND(SUM(Sales) / NULLIF(COUNT(DISTINCT Order_ID), 0), 2) AS average_order_value
FROM cleaned_sales_data;

-- 2. Monthly trend
SELECT substr(Order_Date, 1, 7) AS order_month,
       ROUND(SUM(Sales), 2) AS sales,
       ROUND(SUM(Profit), 2) AS profit,
       COUNT(DISTINCT Order_ID) AS orders
FROM cleaned_sales_data
GROUP BY substr(Order_Date, 1, 7)
ORDER BY order_month;

-- 3. Category performance
SELECT Category, ROUND(SUM(Sales),2) AS sales,
       ROUND(SUM(Profit),2) AS profit,
       ROUND(SUM(Profit)/NULLIF(SUM(Sales),0),4) AS profit_margin
FROM cleaned_sales_data
GROUP BY Category
ORDER BY profit DESC;

-- 4. Regional performance
SELECT Region, ROUND(SUM(Sales),2) AS sales,
       ROUND(SUM(Profit),2) AS profit,
       COUNT(DISTINCT Order_ID) AS orders
FROM cleaned_sales_data
GROUP BY Region
ORDER BY profit DESC;

-- 5. Products with lowest profit (investigate, don't automatically discontinue)
SELECT Category, Product, ROUND(SUM(Sales),2) AS sales,
       ROUND(SUM(Profit),2) AS profit, SUM(Quantity) AS units
FROM cleaned_sales_data
GROUP BY Category, Product
ORDER BY profit ASC
LIMIT 10;

-- 6. Discount bands
SELECT CASE
           WHEN Discount = 0 THEN '0%'
           WHEN Discount <= 0.10 THEN '1-10%'
           WHEN Discount <= 0.20 THEN '11-20%'
           ELSE 'Above 20%'
       END AS discount_band,
       COUNT(*) AS order_lines,
       ROUND(SUM(Sales),2) AS sales,
       ROUND(SUM(Profit),2) AS profit,
       ROUND(SUM(Profit)/NULLIF(SUM(Sales),0),4) AS profit_margin
FROM cleaned_sales_data
GROUP BY discount_band
ORDER BY MIN(Discount);

-- 7. Customer activity: recency and repeat orders
-- Uses the last date in the dataset as the snapshot. Adapt the threshold to business context.
WITH customer_orders AS (
    SELECT Customer_ID, MAX(Customer_Name) AS Customer_Name,
           COUNT(DISTINCT Order_ID) AS order_count,
           SUM(Sales) AS lifetime_sales,
           SUM(Profit) AS lifetime_profit,
           MAX(Order_Date) AS last_order_date
    FROM cleaned_sales_data
    GROUP BY Customer_ID
),
snapshot AS (
    SELECT date(MAX(Order_Date), '+1 day') AS snapshot_date
    FROM cleaned_sales_data
)
SELECT c.Customer_ID, c.Customer_Name, c.order_count,
       ROUND(c.lifetime_sales,2) AS lifetime_sales,
       c.last_order_date,
       CAST(julianday(s.snapshot_date) - julianday(c.last_order_date) AS INTEGER) AS recency_days,
       CASE
           WHEN julianday(s.snapshot_date) - julianday(c.last_order_date) <= 90 THEN 'Recently Active'
           WHEN julianday(s.snapshot_date) - julianday(c.last_order_date) <= 180 THEN 'Needs Attention'
           ELSE 'At Risk'
       END AS engagement_status
FROM customer_orders c CROSS JOIN snapshot s
ORDER BY recency_days DESC;

-- 8. Repeat-order distribution
WITH customer_orders AS (
    SELECT Customer_ID, COUNT(DISTINCT Order_ID) AS order_count
    FROM cleaned_sales_data GROUP BY Customer_ID
)
SELECT CASE WHEN order_count = 1 THEN '1 order'
            WHEN order_count = 2 THEN '2 orders'
            ELSE '3+ orders' END AS order_frequency,
       COUNT(*) AS customers
FROM customer_orders
GROUP BY order_frequency
ORDER BY MIN(order_count);
