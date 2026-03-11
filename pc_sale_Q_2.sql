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
