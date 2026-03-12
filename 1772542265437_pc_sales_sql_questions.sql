
-- ======================================================
-- SQL PROJECT QUESTIONS
-- Dataset: PC Sales
-- ======================================================

-- BASIC QUESTIONS 

-- 1. Count the total number of sales records.
SELECT * FROM [PC_SALES].[dbo].[1772542271737_pc_data]

SELECT COUNT(PC_Market_Price) AS SALES_RECORDS
FROM [1772542271737_pc_data]

-- 2. Count the number of sales per Continent.
SELECT Continent, COUNT (*) AS CONTINENTS_SALES
FROM [1772542271737_pc_data]
GROUP BY Continent 

-- 3. Count the number of sales per Country or State.
SELECT * FROM [1772542271737_pc_data] 

SELECT COUNT (*) numbersales,[Country_or_State]
FROM [1772542271737_pc_data]
GROUP BY [Country_or_State]


-- 4. List all distinct Shop Name values.
SELECT * FROM [1772542271737_pc_data]
SELECT COUNT(DISTINCT SHOP_NAME) AS SHOP_VALUES
FROM [1772542271737_pc_data]
--CORRECTION

SELECT DISTINCT [SHOP_NAME]
FROM [1772542271737_pc_data]

-- 5. Find the average Sale Price.
SELECT * FROM [1772542271737_pc_data]
SELECT AVG (PC_Market_Price) AS AVG_SALES_PRICE
FROM [1772542271737_pc_data]

SELECT AVG (CONVERT(MONEY,[Sale_Price])) as sales_price
FROM [1772542271737_pc_data]

-- 6. Find the highest and lowest Sale Price.
SELECT (PC_Market_Price) AS highest 
FROM [1772542271737_pc_data]
SELECT MIN(PC_Market_Price) as lowest
FROM [1772542271737_pc_data]

-- 7. Count the number of sales by Payment Method.
SELECT * FROM [1772542271737_pc_data]
SELECT COUNT (PAYMENT_METHOD) AS SALES_PAYMENT_METHOD
FROM [1772542271737_pc_data]

-- 8. Count the number of sales by Channel (Online vs Offline).
SELECT * FROM [1772542271737_pc_data]
--correction 
select [Channel],count (*) as NumberOfSales
from [1772542271737_pc_data]
group by [Channel]
 

-- 9. Count the number of sales by Priority level.
SELECT COUNT (PRIORITY) AS PRIORITY_LEVEL
FROM [1772542271737_pc_data]
-- 10. Count the number of distinct PC Make values.
SELECT * FROM [1772542271737_pc_data]

SELECT COUNT(DISTINCT [PC_Make]) AS PC_MAKE_VALUE
FROM [1772542271737_pc_data]

-- INTERMEDIATE QUESTIONS

-- 11. Calculate total revenue (SUM of Sale Price).
select * from [1772542271737_pc_data]
SELECT SUM(sale_price) as SALES_PRICE
FROM [1772542271737_pc_data]

-- 12. Calculate total profit (SUM of Sale Price - Cost Price).
SELECT  * FROM [1772542271737_pc_data]
 SELECT SUM (cost_price-sale_price) as TOTAL_SALES_AND_COST_PRICE
 FROM [1772542271737_pc_data]

  SELECT SUM (cost_price) as TOTAL_SALES_AND_COST_PRICE
 FROM [1772542271737_pc_data]

  SELECT SUM (Sale_Price) as TOTAL_SALES_AND_COST_PRICE
 FROM [1772542271737_pc_data]

-- 13. Find the average Discount Amount.
SELECT * FROM [1772542271737_pc_data]
SELECT  SUM(Discount_Amount)AS DISCOUNT_AMOUNT  
 FROM [1772542271737_pc_data]

-- 14. Calculate total Finance Amount issued.
SELECT TOP 50 * FROM [1772542271737_pc_data] 
SELECT SUM(CAST(FINANCE_AMOUNT AS bigint)) AS TOTAL_FINACE_AMOUNT
FROM [1772542271737_pc_data]

-- 15. Find total revenue per PC Make.
SELECT * FROM[1772542271737_pc_data]
SELECT PC_MAKE,SUM(PC_Market_Price) AS REVENUE_PC_MAKE
FROM [1772542271737_pc_data]
GROUP BY PC_Make

-- 16. Find average Sale Price per Storage Type.
SELECT * FROM [1772542271737_pc_data] 
SELECT STORAGE_TYPE,AVG(SALE_PRICE)AS STORAGE_TYPE
FROM [1772542271737_pc_data]
GROUP BY Storage_Type

-- 17. Calculate total revenue per Shop Name.
SELECT SHOP_NAME,SUM(PC_Market_Price)AS TOTAL_REVENUE_SHOP_NAME
FROM [1772542271737_pc_data]
GROUP BY Shop_Name
-- 18. Calculate total revenue per Sales Person Name.
SELECT * FROM [1772542271737_pc_data]
SELECT Sales_Person_Name, SUM(CAST(PC_Market_Price as bigint)) AS TOTAL_REVENUE_SALES_PERSON_NAME
FROM [1772542271737_pc_data]
GROUP BY Sales_Person_Name 
-- 19. Find average Credit Score per Payment Method.
SELECT * FROM [1772542271737_pc_data]
SELECT PAYMENT_METHOD,AVG(PC_MARKET_PRICE) as AVARAGE_CREDIT_SCORE
FROM [1772542271737_pc_data]
GROUP BY Payment_Method
-- 20. Calculate total Cost of Repairs per Sales Person Department.
SELECT * FROM [1772542271737_pc_data]
SELECT Sales_Person_Department,COUNT(COST_OF_REPAIRS) AS TOTAL_COST_REPAIRS
FROM [1772542271737_pc_data]
GROUP BY Sales_Person_Department

-- ADVANCED QUESTIONS

-- 21. Calculate profit per Shop Name.
SELECT * FROM [1772542271737_pc_data]
SELECT SHOP_NAME,SUM(cost_price-sale_price) as TOTAL_PROFIT_BY_SHOP_NAME
FROM [1772542271737_pc_data]
GROUP BY Shop_Name
-- 22. Calculate profit margin per sale ((Sale Price - Cost Price) / Sale Price).
SELECT  SUM((cost_price-sale_price)/sale_price) as PROFIT_MARGIN
FROM [1772542271737_pc_data]

SELECT SUM ((Sale_Price-Cost_Price)/sale_price) as TOTAL_PROFIT_BY_SHOP_NAME
FROM [1772542271737_pc_data]
-- 23. Determine which Continent has the highest total revenue.
SELECT * FROM [1772542271737_pc_data]
SELECT Continent,MAX(Cost_Price) AS HIGHEST_REVENUE
FROM [1772542271737_pc_data]
GROUP BY Continent
ORDER BY continent DESC
-- 24. Calculate average Sale Price per RAM size.
SELECT * FROM [1772542271737_pc_data]

SELECT RAM, AVG(CAST(sale_price as bigint)) as AVG_SALE_PRICE
FROM [1772542271737_pc_data]
GROUP BY RAM

-- 25. Find the PC Model with the highest Sale Price.
SELECT * FROM [1772542271737_pc_data]
SELECT  TOP 1 PC_Model, MAX(sale_price) AS SALE_PRICE 
from [1772542271737_pc_data]
GROUP BY PC_Model
ORDER BY PC_Model DESC 

 

-- 26. Calculate the average number of days between Purchase Date and Ship Date.
SELECT * FROM [1772542271737_pc_data]


-- 27. Determine which Sales Person Department generates the highest revenue.
SELECT top 1 Sales_Person_Department, SUM(Sale_Price) AS TotalRevenue
FROM [1772542271737_pc_data]
GROUP BY Sales_Person_Department
ORDER BY TotalRevenue DESC;

SELECT  Sales_Person_Department, SUM(Sale_Price) AS TotalRevenue
FROM [1772542271737_pc_data]
GROUP BY Sales_Person_Department
ORDER BY TotalRevenue DESC;

-- 28. Calculate total revenue per Storage Capacity.
SELECT Storage_Capacity, SUM(Sale_Price) AS TotalRevenue
FROM [1772542271737_pc_data]
GROUP BY Storage_Capacity
ORDER BY TotalRevenue DESC;
-- 29. Identify sales where Sale Price is lower than PC Market Price.


-- 30. Rank Sales Person Name by Total Sales per Employee using a window function.
SELECT Sales_Person_Name,
       SUM(Sale_Price) AS TotalSales,
       RANK() OVER (ORDER BY SUM(Sale_Price) DESC) AS SalesRank
FROM [1772542271737_pc_data]
GROUP BY Sales_Person_Name;
--Which brand generates the most revenue?

--Which processor type sells the most?

--What is the average PC price?

--What is the most expensive PC sold?

--Which brands dominate the market share?

--What percentage of revenue comes from high-end machines?
SELECT 
    Pc_make,
    SUM(Sale_Price) AS Revenue,
    SUM(Sale_Price) * 100.0 /
        (SELECT SUM(Sale_Price) 
        FROM [1772542271737_pc_data] 
        AS Revenue_Percentage
FROM [1772542271737_pc_data]
GROUP BY Brand
ORDER BY Revenue DESC


--Which PCs are priced above the average market price?
