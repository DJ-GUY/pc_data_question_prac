SELECT TOP (1000) [Continent]
      ,[Country_or_State]
      ,[Province_or_City]
      ,[Shop_Name]
      ,[Shop_Age]
      ,[PC_Make]
      ,[PC_Model]
      ,[Storage_Type]
      ,[Customer_Name]
      ,[Customer_Surname]
      ,[Customer_Contact_Number]
      ,[Customer_Email_Address]
      ,[Sales_Person_Name]
      ,[Sales_Person_Department]
      ,[Cost_Price]
      ,[Sale_Price]
      ,[Payment_Method]
      ,[Discount_Amount]
      ,[Purchase_Date]
      ,[Ship_Date]
      ,[Finance_Amount]
      ,[RAM]
      ,[Credit_Score]
      ,[Channel]
      ,[Priority]
      ,[Cost_of_Repairs]
      ,[Total_Sales_per_Employee]
      ,[PC_Market_Price]
      ,[Storage_Capacity]
  FROM [PC_SALES].[dbo].[1772542271737_pc_data]

  --Which brand generates the most revenue?
  SELECT 
    Pc_make AS Brand,
    SUM(Sale_Price) AS Total_Revenue
FROM [1772542271737_pc_data]
GROUP BY Pc_make
ORDER BY Total_Revenue DESC;

--Which processor type sells the most?
select * from [1772542271737_pc_data]
SELECT TOP 1 
    RAM,
    COUNT(*) AS Units_Sold
FROM [1772542271737_pc_data]
GROUP BY RAM
ORDER BY Units_Sold DESC;

--What is the average PC price?
SELECT 
    AVG(Sale_Price) AS Average_PC_Price
FROM [1772542271737_pc_data]


--What is the most expensive PC sold?

SELECT TOP 1 
    Pc_make, 
    RAM, 
    Sale_Price
FROM [1772542271737_pc_data]
ORDER BY Sale_Price DESC;

--Which brands dominate the market share?

SELECT 
    Pc_make AS Brand,
    COUNT(*) * 100.0 / (SELECT COUNT(*) FROM [1772542271737_pc_data]) AS Market_Share_Percentage
FROM [1772542271737_pc_data]
GROUP BY Pc_make
ORDER BY Market_Share_Percentage DESC;
--What percentage of revenue comes from high-end machines?

WITH AvgPrice AS (
    SELECT AVG(Sale_Price) AS Avg_PC_Price
    FROM [1772542271737_pc_data]
)
SELECT 
    SUM(CASE WHEN Sale_Price > (SELECT Avg_PC_Price FROM AvgPrice) THEN Sale_Price ELSE 0 END) * 100.0 /
    SUM(Sale_Price) AS HighEnd_Revenue_Percentage
FROM [1772542271737_pc_data]???

--Which PCs are priced above the average market price?
WITH AvgPrice AS (
    SELECT AVG(Sale_Price) AS Avg_PC_Price
    FROM [1772542271737_pc_data]
)
SELECT *
FROM [1772542271737_pc_data]
WHERE Sale_Price > (SELECT Avg_PC_Price FROM AvgPrice);

select * from [1772542271737_pc_data] 

select  country_or_state,shop_age
from [1772542271737_pc_data]
group by Country_or_State,Shop_Age 

SELECT pc_make, DENSE_RANK () OVER (ORDER BY pc_make desc) as rank
from [1772542271737_pc_data]

select * from [1772542271737_pc_data]

--calculate tax

--Select all data for customers whose customer name starts with 'R', whose customer  number starts with '00', and whose coloration ends with an 'm'.







