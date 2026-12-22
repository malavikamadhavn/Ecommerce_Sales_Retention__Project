create database ecommerce_analysis6;
use ecommerce_analysis6;
CREATE TABLE sales (
    order_id VARCHAR(30),
    order_date DATE,
    customer_id VARCHAR(30),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    region VARCHAR(30),
    state VARCHAR(50),
    category VARCHAR(50),
    product VARCHAR(150),
    quantity INT,
    sales DECIMAL(12,2),
    discount DECIMAL(5,2),
    profit DECIMAL(12,2)
);
SELECT COUNT(*) AS total_rows
FROM sales;


SELECT *FROM sales LIMIT 10;
select count(*) as total_recors from sales;
SELECT order_id, COUNT(*) AS duplicate_count FROM sales
GROUP BY order_id
HAVING COUNT(*) > 1;
SELECT
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(customer_id IS NULL) AS missing_customer_id,
    SUM(order_date IS NULL) AS missing_order_date,
    SUM(sales IS NULL) AS missing_sales,
    SUM(profit IS NULL) AS missing_profit
FROM sales;
SELECT
    ROUND(SUM(sales), 2) AS Total_Revenue,
    ROUND(SUM(profit), 2) AS Total_Profit,
    COUNT(DISTINCT order_id) AS Total_Orders,
    COUNT(DISTINCT customer_id) AS Total_Customers,
    SUM(quantity) AS Total_Quantity,
    ROUND(AVG(sales), 2) AS Average_Sales
FROM sales;

SELECT
    YEAR(order_date) AS Year,
    ROUND(SUM(sales), 2) AS Total_Sales,
    ROUND(SUM(profit), 2) AS Total_Profit,
    COUNT(DISTINCT order_id) AS Total_Orders
FROM sales
GROUP BY YEAR(order_date)
ORDER BY Total_Sales DESC;
SELECT
    YEAR(order_date) AS Year,
    MONTHNAME(order_date) AS Month,
    ROUND(SUM(sales), 2) AS Monthly_Sales,
    ROUND(SUM(profit), 2) AS Monthly_Profit
FROM sales
GROUP BY YEAR(order_date), MONTH(order_date), MONTHNAME(order_date)
ORDER BY Year, MONTH(order_date);
SELECT
    category,
    ROUND(SUM(sales), 2) AS Total_Sales,
    ROUND(SUM(profit), 2) AS Total_Profit,
    SUM(quantity) AS Total_Quantity,
    ROUND(AVG(profit), 2) AS Average_Profit
FROM sales
GROUP BY category
ORDER BY Total_Sales DESC;
SELECT
    region,
    ROUND(SUM(sales), 2) AS Total_Sales,
    ROUND(SUM(profit), 2) AS Total_Profit,
    COUNT(DISTINCT order_id) AS Total_Orders,
    ROUND(AVG(profit), 2) AS Average_Profit
FROM sales
GROUP BY region
ORDER BY Total_Sales DESC;
SELECT
    product,
    category,
    SUM(quantity) AS Total_Quantity,
    ROUND(SUM(sales), 2) AS Total_Sales,
    ROUND(SUM(profit), 2) AS Total_Profit
FROM sales
GROUP BY product, category
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT
    customer_id,
    customer_name,
    COUNT(DISTINCT order_id) AS Total_Orders,
    ROUND(SUM(sales), 2) AS Total_Revenue,
    ROUND(SUM(profit), 2) AS Total_Profit
FROM sales
GROUP BY customer_id, customer_name
ORDER BY Total_Revenue DESC
LIMIT 10;
SELECT
    product,
    category,
    ROUND(SUM(sales), 2) AS Total_Sales,
    ROUND(SUM(profit), 2) AS Total_Profit
FROM sales
GROUP BY product, category
ORDER BY Total_Profit ASC
LIMIT 10;
SELECT
    discount,
    COUNT(*) AS Total_Records,
    ROUND(SUM(sales), 2) AS Total_Sales,
    ROUND(SUM(profit), 2) AS Total_Profit,
    ROUND(AVG(profit), 2) AS Average_Profit
FROM sales
GROUP BY discount
ORDER BY discount;
SELECT
    customer_id,
    customer_name,
    COUNT(DISTINCT order_id) AS Purchase_Count,
    ROUND(SUM(sales), 2) AS Total_Revenue,
    CASE
        WHEN COUNT(DISTINCT order_id) >= 5 THEN 'Frequent Customer'
        WHEN COUNT(DISTINCT order_id) BETWEEN 2 AND 4 THEN 'Repeat Customer'
        ELSE 'One-Time Customer'
    END AS Customer_Type
FROM sales
GROUP BY customer_id, customer_name
ORDER BY Purchase_Count DESC;
SELECT
    customer_id,
    customer_name,
    MAX(order_date) AS Last_Purchase_Date,
    DATEDIFF(
        (SELECT MAX(order_date) FROM sales),
        MAX(order_date)
    ) AS Recency_Days,
    ROUND(SUM(sales), 2) AS Total_Revenue,
    CASE
        WHEN DATEDIFF(
            (SELECT MAX(order_date) FROM sales),
            MAX(order_date)
        ) <= 30 THEN 'Active'
        WHEN DATEDIFF(
            (SELECT MAX(order_date) FROM sales),
            MAX(order_date)
        ) <= 90 THEN 'At Risk'
        ELSE 'Inactive'
    END AS Customer_Status
FROM sales
GROUP BY customer_id, customer_name
ORDER BY Recency_Days DESC;
SELECT
    COUNT(DISTINCT order_id) AS Total_Orders,
    ROUND(SUM(sales), 2) AS Total_Revenue,
    ROUND(
        SUM(sales) / COUNT(DISTINCT order_id), 2
    ) AS Average_Order_Value
FROM sales;
SELECT
    state,
    ROUND(SUM(sales), 2) AS Total_Sales,
    ROUND(SUM(profit), 2) AS Total_Profit,
    COUNT(DISTINCT order_id) AS Total_Orders
FROM sales
GROUP BY state
ORDER BY Total_Sales DESC;
SELECT
    category,
    ROUND(SUM(sales), 2) AS Total_Sales,
    ROUND(SUM(profit), 2) AS Total_Profit,
    ROUND(
        (SUM(profit) / NULLIF(SUM(sales), 0)) * 100, 2
    ) AS Profit_Margin_Percentage
FROM sales
GROUP BY category
ORDER BY Profit_Margin_Percentage DESC;

SELECT
    segment,
    COUNT(DISTINCT customer_id) AS Total_Customers,
    COUNT(DISTINCT order_id) AS Total_Orders,
    ROUND(SUM(sales), 2) AS Total_Sales,
    ROUND(SUM(profit), 2) AS Total_Profit,
    ROUND(AVG(sales), 2) AS Average_Sales
FROM sales
GROUP BY segment
ORDER BY Total_Sales DESC;

SELECT
    MONTHNAME(order_date) AS Month,
    MONTH(order_date) AS Month_Number,
    ROUND(SUM(sales), 2) AS Total_Sales,
    ROUND(SUM(profit), 2) AS Total_Profit
FROM sales
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY Total_Profit DESC;

SELECT
    product,
    category,
    ROUND(SUM(sales), 2) AS Total_Sales,
    ROUND(SUM(profit), 2) AS Total_Profit
FROM sales
GROUP BY product, category
HAVING SUM(profit) < 0
ORDER BY Total_Profit ASC;