create database blinkit;
use blinkit;
select * from blinkitgrocery;

-- 1. Reterive all items with 'low fat' content
SELECT *
FROM blinkitgrocery
WHERE `ï»¿Item Fat Content` = 'Low Fat';

-- 2. find all outlets in tier 3

SELECT DISTINCT `Outlet Identifier`, `Outlet Type`, `Outlet Size`
FROM blinkitgrocery
WHERE `Outlet Location Type` = 'Tier 3';

-- 3.list all unique items type 
SELECT DISTINCT `Item Type`
FROM blinkitgrocery;
-- 4) find the total sales for each ' outlet type ' 

SELECT `Outlet Type`,round(sum(Sales)) AS Total_Sales
FROM blinkitgrocery
GROUP BY `Outlet Type`
ORDER BY Total_Sales DESC;

-- 5 -- Find the average rating a products in each 'Item Type'
SELECT `Item Type`, 
       AVG(Rating) AS Avg_Rating
FROM blinkitgrocery
GROUP BY`Item Type`;

-- 6.Show the top 5 items with higher sales.
SELECT `Item Identifier`, `Item Type`, Sales
FROM blinkitgrocery
ORDER BY Sales DESC
LIMIT 5;

-- 7. Find the outlet with the highest average sales.
SELECT `Outlet Identifier`, 
`Outlet Type`,
       AVG(Sales) AS Avg_Sales
FROM blinkitgrocery
GROUP BY `Outlet Identifier`, `Outlet Type`
ORDER BY Avg_Sales DESC
LIMIT 1;

-- 8.Find the average sales per year of estallishment.
SELECT`Outlet Establishment Year`, 
       AVG(Sales) AS Avg_Sales
FROM blinkitgrocery
GROUP BY `Outlet Establishment Year`
ORDER BY `Outlet Establishment Year`;

-- 9.compare sales between Small, medium and high outlet size 
SELECT `Outlet Size`, 
       SUM(Sales) AS Total_Sales,
       AVG(Sales) AS Avg_Sales
FROM blinkitgrocery
GROUP BY `Outlet Size`
ORDER BY Total_Sales DESC;

-- 10.Find Which Item type has the maximum tatal sales.
SELECT `Outlet Size`, 
       SUM(Sales) AS Total_Sales,
       AVG(Sales) AS Avg_Sales
FROM blinkitgrocery
GROUP BY`Outlet Size`
ORDER BY Total_Sales DESC;












