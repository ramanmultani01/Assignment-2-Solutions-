CREATE DATABASE superstore_analysis;
USE superstore_analysis;

-- Step 1: Import Sample Superstore dataset into MySQL

-- Display all available tables 
SHOW TABLES;

/* Display first 10 records */
SELECT * FROM superstore LIMIT 10;

-- Display table structure
DESCRIBE superstore;

-- Retrieve records from South region
SELECT * FROM superstore WHERE Region = 'South';

-- Retrieve Technology category sales
SELECT * FROM superstore WHERE Category = 'Technology';

-- Find orders with sales greater than 2000 
SELECT * FROM superstore WHERE Sales > 2000;

-- Find orders from year 2017 
SELECT * FROM superstore WHERE RIGHT(TRIM(`Order Date`),4) = '2017';

/* Calculate total sales by region */
SELECT Region,
ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;

/* Calculate total quantity sold by category */
SELECT Category,
       SUM(Quantity) AS Total_Quantity
FROM superstore
GROUP BY Category;

/* Calculate average sales by category */
SELECT Category,
       ROUND(AVG(Sales),2) AS Average_Sales
FROM superstore
GROUP BY Category;

/* Find top 10 products by sales */
SELECT `Product Name`,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY `Product Name`
ORDER BY Total_Sales DESC
LIMIT 10;

/* Find top categories by sales */
SELECT Category,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC
LIMIT 2;

/* Find top 10 customers based on sales */
SELECT `Customer Name`,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY `Customer Name`
ORDER BY Total_Sales DESC
LIMIT 10;

/* Analyze monthly sales trend */
SELECT MONTH(STR_TO_DATE(`Order Date`,'%m/%d/%Y')) AS Month_No,
       ROUND(SUM(Sales),2) AS Total_Sales
FROM superstore
GROUP BY Month_No
ORDER BY Month_No;

/* Check duplicate orders */
SELECT `Order ID`,
       `Product ID`,
       COUNT(*) AS Duplicate_Count
FROM superstore
GROUP BY `Order ID`,`Product ID`
HAVING COUNT(*) > 1;

/* Validate total number of records */
SELECT COUNT(*) AS Total_Rows FROM superstore;

/* Check null values */
SELECT
COUNT(*) AS Total_Rows,
COUNT(`Customer Name`) AS Customer_Count,
COUNT(Sales) AS Sales_Count,
COUNT(Profit) AS Profit_Count
FROM superstore;

/* Find transactions with negative profit */
SELECT *
FROM superstore
WHERE Profit < 0;
