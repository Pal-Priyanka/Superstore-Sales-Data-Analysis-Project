-- SQL Data Extraction Queries
-- Target Database: SQLite (sales_database.db)
-- Table Name: sales

-- ==========================================
-- 1) Total Sales by Region
-- ==========================================
SELECT 
    "Region", 
    SUM("Sales") AS Total_Sales
FROM sales
GROUP BY "Region"
ORDER BY Total_Sales DESC;


-- ==========================================
-- 2) Top 5 Profitable Products
-- ==========================================
SELECT 
    "Product Name", 
    SUM("Profit") AS Total_Profit
FROM sales
GROUP BY "Product Name"
ORDER BY Total_Profit DESC
LIMIT 5;


-- ==========================================
-- 3) Monthly Sales Trend
-- ==========================================
-- Note: Uses SQLite's strftime to extract Year-Month from the Order Date
SELECT 
    strftime('%Y-%m', "Order Date") AS Order_Month,
    SUM("Sales") AS Monthly_Sales,
    COUNT("Order ID") AS Total_Orders
FROM sales
GROUP BY Order_Month
ORDER BY Order_Month ASC;


-- ==========================================
-- 4) Highest Discount Impact
-- ==========================================
-- This query analyzes how different discount levels impact total sales and average profit
SELECT 
    "Discount",
    COUNT(*) AS Number_of_Orders,
    SUM("Sales") AS Total_Sales,
    SUM("Profit") AS Total_Profit,
    AVG("Profit") AS Average_Profit_Per_Order
FROM sales
GROUP BY "Discount"
ORDER BY "Discount" DESC;
