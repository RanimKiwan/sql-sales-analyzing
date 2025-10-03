/* ===========================================================
   Project: Sales Analysis with AdventureWorks
   
   Description:
   This SQL script analyzes the AdventureWorks sample database.
   It includes several queries to explore customer spending,
   monthly sales trends, and top-selling products.
=========================================================== */

------------------------------------------------------------
-- Query 1: Top 10 customers by total spending
-- Goal: Find the 10 customers who spent the most money.
------------------------------------------------------------
SELECT TOP 10
       c.CustomerID,                  -- Customer unique ID
       p.FirstName + ' ' + p.LastName AS CustomerName, -- Full name
       SUM(soh.TotalDue) AS TotalSpent -- Total money spent
FROM Sales.Customer c                 -- Customer table
JOIN Person.Person p                  -- Join to get customer names
  ON c.PersonID = p.BusinessEntityID
JOIN Sales.SalesOrderHeader soh       -- Join to get sales orders
  ON c.CustomerID = soh.CustomerID
GROUP BY c.CustomerID, p.FirstName, p.LastName -- Group by each customer
ORDER BY TotalSpent DESC;             -- Sort by total spent (highest first)

------------------------------------------------------------
-- Query 2: Monthly sales totals
-- Goal: Calculate total sales amount for each month.
------------------------------------------------------------
SELECT 
    FORMAT(soh.OrderDate, 'yyyy-MM') AS Month, -- Month of order
    SUM(soh.TotalDue) AS TotalSales            -- Total sales in that month
FROM Sales.SalesOrderHeader soh                -- Sales orders table
GROUP BY FORMAT(soh.OrderDate, 'yyyy-MM')      -- Group by month
ORDER BY Month;                                -- Sort by month

------------------------------------------------------------
-- Query 3: Top 10 best-selling products
-- Goal: Identify the 10 products with the highest sales revenue.
------------------------------------------------------------
SELECT TOP 10
       p.Name AS ProductName,                  -- Product name
       SUM(sod.LineTotal) AS TotalRevenue      -- Total revenue for that product
FROM Sales.SalesOrderDetail sod                -- Sales order details
JOIN Production.Product p                      -- Join to get product name
  ON sod.ProductID = p.ProductID
GROUP BY p.Name                                -- Group by product
ORDER BY TotalRevenue DESC;                    -- Sort by revenue

/* ===========================================================
   Summary
===========================================================

This SQL script explored the AdventureWorks sample database.

- Query 1: Found the Top 10 customers by total spending.
- Query 2: Calculated total sales per month to analyze sales trends.
- Query 3: Identified the Top 10 best-selling products by revenue.

These analyses help understand customer behavior, sales seasonality,
and the most profitable products in the AdventureWorks database.

=========================================================== */