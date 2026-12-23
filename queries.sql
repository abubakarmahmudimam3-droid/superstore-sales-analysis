-- Superstore Sales Analysis
-- Database: PrimeorDB
-- Table: Cleaned_Data
-- Rows: 51,271

-- 1. Total Sales and Total Profit
SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Cleaned_Data;

-- 2. Total Orders and Total Customers
SELECT
    COUNT(Order_ID) AS Total_Orders,
    COUNT(DISTINCT Customer_ID) AS Total_Customers
FROM Cleaned_Data;

-- 3. Sales by Category
SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Cleaned_Data
GROUP BY Category
ORDER BY Total_Sales DESC;

-- 4. Sales by Year
SELECT
    YEAR(Order_Date) AS Sales_Year,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Cleaned_Data
GROUP BY YEAR(Order_Date)
ORDER BY Sales_Year;

-- 5. Top 10 Customers by Sales
SELECT TOP 10
    Customer_Name,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Cleaned_Data
GROUP BY Customer_Name
ORDER BY Total_Sales DESC;

-- 6. Category-wise Average Profit
SELECT
    Category,
    AVG(Profit) AS Avg_Profit
FROM Cleaned_Data
GROUP BY Category;

-- 7. Highest Discount Category
SELECT
    Category,
    AVG(Discount) AS Avg_Discount
FROM Cleaned_Data
GROUP BY Category
ORDER BY Avg_Discount DESC;

-- 8. Orders with Negative Profit (Loss Orders)
SELECT
    Order_ID,
    Customer_Name,
    Product_Name,
    Sales,
    Profit
FROM Cleaned_Data
WHERE Profit < 0
ORDER BY Profit ASC;

-- 9. Monthly Sales Trend
SELECT
    YEAR(Order_Date) AS Sales_Year,
    MONTH(Order_Date) AS Sales_Month,
    SUM(Sales) AS Total_Sales
FROM Cleaned_Data
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY Sales_Year, Sales_Month;

-- 10. Market-wise Revenue
SELECT
    Market,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Cleaned_Data
GROUP BY Market
ORDER BY Total_Sales DESC;

-- 11. Ship Mode Performance
SELECT
    Ship_Mode,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Cleaned_Data
GROUP BY Ship_Mode
ORDER BY Total_Orders DESC;

-- 12. Top 5 Sub-Categories by Profit
SELECT TOP 5
    Sub_Category,
    SUM(Profit) AS Total_Profit,
    SUM(Sales) AS Total_Sales
FROM Cleaned_Data
GROUP BY Sub_Category
ORDER BY Total_Profit DESC;
