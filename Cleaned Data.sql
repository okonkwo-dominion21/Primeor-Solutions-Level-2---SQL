CREATE DATABASE CleanedData1
 
Use CleanedData1
--Import Cleaned data into the SQL query
USE CleanedData1;
GO

SELECT
    COUNT(*)                                        AS row_count,
    SUM(CAST(sales AS FLOAT))                       AS total_sales,
    SUM(CAST(profit AS FLOAT))                      AS total_profit,
    AVG(CAST(discount AS FLOAT))                    AS avg_discount,
    SUM(CASE WHEN profit IS NULL THEN 1 ELSE 0 END) AS null_profit_rows
FROM dbo.[Cleaned Data1];

-- 1. Top 10 Profitable Products
SELECT TOP (10)
    Product_name,
    ROUND(SUM(CAST(Profit AS FLOAT)), 2) AS total_profit,
    SUM(CAST(Sales AS FLOAT))            AS total_sales,
    SUM(CAST(quantity AS FLOAT))         AS total_units
FROM [CleanedData1].[dbo].[Cleaned Data1]
WHERE profit IS NOT NULL
GROUP BY Product_name
ORDER BY total_profit DESC; 

-- 2. Top 10 Customers by Sales
SELECT TOP (10)
    Customer_name,
    ROUND(SUM(CAST(Sales AS FLOAT)), 2)           AS total_sales,
    ROUND(SUM(CAST(Profit AS FLOAT)), 2)          AS total_profit,
    COUNT(DISTINCT Order_id)                      AS order_count
FROM dbo.[Cleaned Data1]
GROUP BY Customer_name
ORDER BY total_sales DESC;

-- 3. Region-Wise Total Sales
SELECT
    Region,
    SUM(Sales)               AS total_sales,
    ROUND(SUM(Profit), 2)    AS total_profit,
    COUNT(DISTINCT Order_id) AS order_count
FROM [Cleaned Data1]
GROUP BY Region
ORDER BY total_sales DESC;

-- 4. Category-Wise Average Profit 
SELECT
    Category,
    ROUND(AVG(Profit), 2)  AS avg_profit,
    ROUND(SUM(Profit), 2)  AS total_profit,
    COUNT(*)               AS line_items
FROM [Cleaned Data1]
WHERE Profit IS NOT NULL
GROUP BY Category
ORDER BY avg_profit DESC;

-- 5. Highest Discount Category
SELECT
    Category,
    ROUND(AVG(Discount) * 100, 2) AS avg_discount_pct,
    ROUND(MAX(Discount) * 100, 2) AS max_discount_pct,
    SUM(Sales)                    AS total_sales
FROM [Cleaned Data1]
GROUP BY Category
ORDER BY avg_discount_pct DESC;

-- 6. Orders With Negative Profit
SELECT
    Order_id,
    Order_data, /*This is the Order date. It was a typographical error*/
    Customer_name,
    Region,
    Category,
    SUM(Sales)            AS order_sales,
    ROUND(SUM(Profit), 2) AS order_profit
FROM [Cleaned Data1]
WHERE Profit IS NOT NULL
GROUP BY Order_id, Order_data, Customer_name, Region, Category
HAVING SUM(Profit) < 0
ORDER BY order_profit ASC;

-- 7. Monthly Sales Trend
WITH monthly_base AS (
    SELECT
        CAST(DATETRUNC(month, CAST(Order_data AS DATE)) AS DATE) AS month_start, 
        FORMAT(CAST(Order_data AS DATE), 'yyyy-MM')               AS year_month,
        CAST(Sales AS FLOAT)                                       AS sales,
        CAST(Profit AS FLOAT)                                      AS profit,
        Order_id
    FROM dbo.[Cleaned Data1]
    WHERE Order_data IS NOT NULL /*This is the Order date. It was a typographical error*/
)
SELECT
    month_start,
    year_month,
    SUM(Sales)                  AS monthly_sales,
    ROUND(SUM(Profit), 2)       AS monthly_profit,
    COUNT(DISTINCT Order_id)    AS order_count
FROM monthly_base
GROUP BY month_start, year_month
ORDER BY month_start ASC;

-- 8. Market-Wise Revenue Analysis
SELECT
    Market,
    SUM(Sales)                                                      AS total_revenue,
    ROUND(100.0 * SUM(Sales) / NULLIF(SUM(SUM(Sales)) OVER (), 0), 2) AS revenue_share_pct,
    ROUND(SUM(Profit), 2)                                           AS total_profit,
    COUNT(DISTINCT Order_id)                                        AS order_count
FROM [Cleaned Data1]
GROUP BY Market
ORDER BY total_revenue DESC;

-- 9. Top-Performing Sub-Categories
SELECT
    Category,
    Sub_category,
    SUM(Sales)            AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    SUM(Quantity)         AS total_units
FROM [Cleaned Data1]
GROUP BY Category, Sub_category
ORDER BY total_sales DESC;

-- 10. Ship Mode Usage Analysis 
SELECT
    Ship_mode,
    COUNT(*)                                                              AS line_items,
    COUNT(DISTINCT Order_id)                                              AS order_count,
    ROUND(100.0 * COUNT(*) / NULLIF(SUM(COUNT(*)) OVER (), 0), 2)        AS usage_share_pct,
    ROUND(AVG(CAST(DATEDIFF(day, Order_data, Ship_date) AS FLOAT)), 1)   AS avg_transit_days,
    SUM(CAST(Sales AS FLOAT))                                             AS total_sales
FROM dbo.[Cleaned Data1]
GROUP BY Ship_mode
ORDER BY line_items DESC;