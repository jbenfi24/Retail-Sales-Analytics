-- Project: Retail Sales Analytics
-- Author: Julian Benfi
-- Tool: Microsoft SQL Server
-- Dataset: Sample Superstore (2018-2021)
-- Total Records: 9,994
-- Purpose: Analyze retail sales, profitability,
-- customer behavior, and business performance.

USE RetailSalesAnalytics;
GO
-- Check total number of rows
SELECT COUNT(*) AS Total_Rows
FROM dbo.Orders;
-- Total Sales
SELECT 
    SUM(Sales) AS Total_Sales
FROM dbo.Orders;

-- Total Profit
SELECT 
    SUM(Profit) AS Total_Profit
FROM dbo.Orders;

-- Total Quantity Sold
SELECT 
    SUM(Quantity) AS Total_Quantity
FROM dbo.Orders;

-- Sales and Profit by Category
SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.Orders
GROUP BY Category
ORDER BY Total_Sales DESC;

-- Sales and Profit by Region
SELECT
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.Orders
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Top 10 Products by Sales
SELECT TOP 10
    Product_Name,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.Orders
GROUP BY Product_Name
ORDER BY Total_Sales DESC;

-- Products Generating Losses
SELECT
    Product_Name,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.Orders
GROUP BY Product_Name
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC;

-- Sales and Profit by Customer Segment
SELECT
    Segment,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(SUM(Profit) * 100.0 /
        NULLIF(SUM(Sales), 0), 2) AS Profit_Margin
FROM dbo.Orders
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- Annual Sales and Profit Trends
SELECT
    YEAR(Order_Date) AS Order_Year,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    COUNT(DISTINCT Order_ID) AS Total_Orders
FROM dbo.Orders
GROUP BY YEAR(Order_Date)
ORDER BY Order_Year;

-- Monthly Sales and Profit Trends
SELECT
    YEAR(Order_Date) AS Order_Year,
    MONTH(Order_Date) AS Order_Month,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM dbo.Orders
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Order_Year, Order_Month;

-- Impact of Discounts on Profitability
SELECT
    Discount * 100 AS Discount_Percent,
    COUNT(*) AS Order_Lines,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(SUM(Profit) * 100.0 /
        NULLIF(SUM(Sales), 0), 2) AS Profit_Margin
FROM dbo.Orders
GROUP BY Discount
ORDER BY Discount;

-- Year-over-Year Sales Growth
WITH AnnualSales AS
(
    SELECT
        YEAR(Order_Date) AS Order_Year,
        SUM(Sales) AS Total_Sales
    FROM dbo.Orders
    GROUP BY YEAR(Order_Date)
)
SELECT
    Order_Year,
    ROUND(Total_Sales, 2) AS Total_Sales,
    ROUND(LAG(Total_Sales) OVER
        (ORDER BY Order_Year), 2) AS Previous_Year_Sales,
    ROUND(
        (Total_Sales - LAG(Total_Sales) OVER
        (ORDER BY Order_Year)) * 100.0 /
        NULLIF(LAG(Total_Sales) OVER
        (ORDER BY Order_Year), 0), 2
    ) AS YoY_Growth_Percent
FROM AnnualSales
ORDER BY Order_Year;

-- Top 3 Products by Profit in Each Category
WITH ProductRanking AS
(
    SELECT
        Category,
        Product_Name,
        SUM(Sales) AS Total_Sales,
        SUM(Profit) AS Total_Profit,
        ROW_NUMBER() OVER
        (
            PARTITION BY Category
            ORDER BY SUM(Profit) DESC, Product_Name
        ) AS Profit_Rank
    FROM dbo.Orders
    GROUP BY Category, Product_Name
)
SELECT
    Category,
    Product_Name,
    ROUND(Total_Sales, 2) AS Total_Sales,
    ROUND(Total_Profit, 2) AS Total_Profit,
    Profit_Rank
FROM ProductRanking
WHERE Profit_Rank <= 3
ORDER BY Category, Profit_Rank;

-- Data Quality: Missing Values
SELECT
    COUNT(*) - COUNT(Order_ID) AS Missing_Order_ID,
    COUNT(*) - COUNT(Customer_ID) AS Missing_Customer_ID,
    COUNT(*) - COUNT(Product_Name) AS Missing_Product_Name,
    COUNT(*) - COUNT(Sales) AS Missing_Sales,
    COUNT(*) - COUNT(Profit) AS Missing_Profit,
    COUNT(*) - COUNT(Postal_Code) AS Missing_Postal_Code
FROM dbo.Orders;

-- Data Quality: Duplicate Row IDs
SELECT
    Row_ID,
    COUNT(*) AS Duplicate_Count
FROM dbo.Orders
GROUP BY Row_ID
HAVING COUNT(*) > 1;

-- Overall Business Performance
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Order_ID) AS Total_Orders,
    COUNT(DISTINCT Customer_ID) AS Total_Customers,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(Profit) * 100.0 /
        NULLIF(SUM(Sales), 0), 2) AS Profit_Margin,
    ROUND(SUM(Sales) /
        NULLIF(COUNT(DISTINCT Order_ID), 0), 2)
        AS Average_Order_Value
FROM dbo.Orders;