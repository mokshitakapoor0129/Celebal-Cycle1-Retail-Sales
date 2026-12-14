USE RetailSalesDB;
GO

SELECT *
FROM Sales;

SELECT ProductName, SalesAmount
FROM Sales;

SELECT *
FROM Sales
WHERE SalesAmount > 10000;

--Query 1 — Total Revenue
USE RetailSalesDB;
GO

SELECT SUM(SalesAmount) AS TotalRevenue
FROM Sales;

--Query 2 — Monthly Revenue
SELECT
    YEAR(OrderDate) AS SalesYear,
    MONTH(OrderDate) AS SalesMonth,
    SUM(SalesAmount) AS MonthlyRevenue
FROM Sales
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY SalesYear, SalesMonth;

--Query 3 — Top 10 Products
SELECT TOP 10
    ProductName,
    SUM(SalesAmount) AS TotalSales
FROM Sales
GROUP BY ProductName
ORDER BY TotalSales DESC;

--Query 4 — Total Sales by Region
SELECT
    Region,
    SUM(SalesAmount) AS RegionalSales
FROM Sales
GROUP BY Region
ORDER BY RegionalSales DESC;

--Query 5 — Total Sales by Category
SELECT
    Category,
    SUM(SalesAmount) AS CategoryRevenue
FROM Sales
GROUP BY Category
ORDER BY CategoryRevenue DESC;

--Query 6 — Customer Ranking
SELECT
    CustomerID,
    CustomerName,
    SUM(SalesAmount) AS TotalSales,
    RANK() OVER (
        ORDER BY SUM(SalesAmount) DESC
    ) AS CustomerRank
FROM Sales
GROUP BY CustomerID, CustomerName;

--Query 7 — Running Total of Sales
WITH MonthlySales AS
(
    SELECT
        YEAR(OrderDate) AS SalesYear,
        MONTH(OrderDate) AS SalesMonth,
        SUM(SalesAmount) AS MonthlyRevenue
    FROM Sales
    GROUP BY YEAR(OrderDate), MONTH(OrderDate)
)
SELECT
    SalesYear,
    SalesMonth,
    MonthlyRevenue,
    SUM(MonthlyRevenue) OVER (
        ORDER BY SalesYear, SalesMonth
    ) AS RunningTotal
FROM MonthlySales;

--Query 8 — Year-over-Year (YoY) Growth
WITH YearlySales AS
(
    SELECT
        YEAR(OrderDate) AS SalesYear,
        SUM(SalesAmount) AS TotalSales
    FROM Sales
    GROUP BY YEAR(OrderDate)
),
SalesComparison AS
(
    SELECT
        SalesYear,
        TotalSales,
        LAG(TotalSales) OVER (
            ORDER BY SalesYear
        ) AS PreviousYearSales
    FROM YearlySales
)
SELECT
    SalesYear,
    TotalSales,
    PreviousYearSales,
    ((TotalSales - PreviousYearSales)
       / NULLIF(PreviousYearSales, 0)) * 100 AS YoYGrowthPercentage
FROM SalesComparison;

--Query 9 — Average Order Value
SELECT
    AVG(SalesAmount) AS AverageOrderValue
FROM Sales;

--Query 10 — Top 5 Customers
SELECT TOP 5
    CustomerID,
    CustomerName,
    SUM(SalesAmount) AS CustomerRevenue
FROM Sales
GROUP BY CustomerID, CustomerName
ORDER BY CustomerRevenue DESC;

--Query 11 — Total Number of Orders
SELECT
    COUNT(*) AS TotalOrders
FROM Sales;

--Query 12 — Total Profit
SELECT
    SUM(Profit) AS TotalProfit
FROM Sales;

--Query 13 — Profit by Category
SELECT
    Category,
    SUM(Profit) AS CategoryProfit
FROM Sales
GROUP BY Category
ORDER BY CategoryProfit DESC;

--Query 14 — Best Selling Products by Quantity
SELECT
    ProductName,
    SUM(Quantity) AS TotalQuantitySold
FROM Sales
GROUP BY ProductName
ORDER BY TotalQuantitySold DESC;

--Query 15 — Customer Sales using CTE
WITH CustomerSales AS
(
    SELECT
        CustomerID,
        CustomerName,
        SUM(SalesAmount) AS TotalSales
    FROM Sales
    GROUP BY CustomerID, CustomerName
)
SELECT *
FROM CustomerSales
WHERE TotalSales > 50000
ORDER BY TotalSales DESC;