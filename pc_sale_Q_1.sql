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