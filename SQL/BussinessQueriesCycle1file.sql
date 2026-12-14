
USE RetailSalesDB;
USE RetailSalesDB;
GO

/* ============================================
   1. CREATE DIM_DATE TABLE
   ============================================ */

IF OBJECT_ID('dbo.DIM_DATE', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.DIM_DATE
    (
        DateKey INT PRIMARY KEY,
        OrderDate DATE NOT NULL,
        [Year] INT,
        [Month] INT,
        MonthName VARCHAR(20)
    );
END;
GO


/* ============================================
   2. CREATE DIM_PRODUCT TABLE
   ============================================ */

IF OBJECT_ID('dbo.DIM_PRODUCT', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.DIM_PRODUCT
    (
        ProductKey INT IDENTITY(1,1) PRIMARY KEY,
        ProductName VARCHAR(100) NOT NULL,
        Category VARCHAR(100)
    );
END;
GO


/* ============================================
   3. CREATE DIM_CUSTOMER TABLE
   ============================================ */

IF OBJECT_ID('dbo.DIM_CUSTOMER', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.DIM_CUSTOMER
    (
        CustomerKey INT IDENTITY(1,1) PRIMARY KEY,
        CustomerID VARCHAR(20) NOT NULL UNIQUE,
        CustomerName VARCHAR(100)
    );
END;
GO


/* ============================================
   4. CREATE DIM_REGION TABLE
   ============================================ */

IF OBJECT_ID('dbo.DIM_REGION', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.DIM_REGION
    (
        RegionKey INT IDENTITY(1,1) PRIMARY KEY,
        RegionName VARCHAR(50) NOT NULL UNIQUE
    );
END;
GO


/* ============================================
   5. CREATE FACT_SALES TABLE
   ============================================ */

IF OBJECT_ID('dbo.FACT_SALES', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.FACT_SALES
    (
        SalesKey INT IDENTITY(1,1) PRIMARY KEY,

        OrderID VARCHAR(20),

        DateKey INT,
        CustomerKey INT,
        ProductKey INT,
        RegionKey INT,

        Quantity INT,
        SalesAmount FLOAT,
        TotalCost FLOAT,
        Profit FLOAT,

        CONSTRAINT FK_FACT_DATE
            FOREIGN KEY (DateKey)
            REFERENCES dbo.DIM_DATE(DateKey),

        CONSTRAINT FK_FACT_CUSTOMER
            FOREIGN KEY (CustomerKey)
            REFERENCES dbo.DIM_CUSTOMER(CustomerKey),

        CONSTRAINT FK_FACT_PRODUCT
            FOREIGN KEY (ProductKey)
            REFERENCES dbo.DIM_PRODUCT(ProductKey),

        CONSTRAINT FK_FACT_REGION
            FOREIGN KEY (RegionKey)
            REFERENCES dbo.DIM_REGION(RegionKey)
    );
END;
GO


/* ============================================
   6. LOAD DIM_DATE DATA
   ============================================ */

INSERT INTO dbo.DIM_DATE
(
    DateKey,
    OrderDate,
    [Year],
    [Month],
    MonthName
)
SELECT DISTINCT
    CONVERT(INT, CONVERT(CHAR(8), OrderDate, 112)),
    OrderDate,
    YEAR(OrderDate),
    MONTH(OrderDate),
    DATENAME(MONTH, OrderDate)
FROM dbo.Sales AS S
WHERE NOT EXISTS
(
    SELECT 1
    FROM dbo.DIM_DATE AS D
    WHERE D.DateKey =
        CONVERT(INT, CONVERT(CHAR(8), S.OrderDate, 112))
);
GO


/* ============================================
   7. LOAD DIM_PRODUCT DATA
   ============================================ */

INSERT INTO dbo.DIM_PRODUCT
(
    ProductName,
    Category
)
SELECT DISTINCT
    S.ProductName,
    S.Category
FROM dbo.Sales AS S
WHERE NOT EXISTS
(
    SELECT 1
    FROM dbo.DIM_PRODUCT AS P
    WHERE P.ProductName = S.ProductName
      AND (
            P.Category = S.Category
            OR (P.Category IS NULL AND S.Category IS NULL)
          )
);
GO


/* ============================================
   8. LOAD DIM_CUSTOMER DATA
   ============================================ */

INSERT INTO dbo.DIM_CUSTOMER
(
    CustomerID,
    CustomerName
)
SELECT DISTINCT
    S.CustomerID,
    S.CustomerName
FROM dbo.Sales AS S
WHERE NOT EXISTS
(
    SELECT 1
    FROM dbo.DIM_CUSTOMER AS C
    WHERE C.CustomerID = S.CustomerID
);
GO


/* ============================================
   9. LOAD DIM_REGION DATA
   ============================================ */

INSERT INTO dbo.DIM_REGION
(
    RegionName
)
SELECT DISTINCT
    S.Region
FROM dbo.Sales AS S
WHERE NOT EXISTS
(
    SELECT 1
    FROM dbo.DIM_REGION AS R
    WHERE R.RegionName = S.Region
);
GO


/* ============================================
   10. LOAD FACT_SALES DATA
   ============================================ */

INSERT INTO dbo.FACT_SALES
(
    OrderID,
    DateKey,
    CustomerKey,
    ProductKey,
    RegionKey,
    Quantity,
    SalesAmount,
    TotalCost,
    Profit
)
SELECT
    S.OrderID,

    D.DateKey,

    C.CustomerKey,

    P.ProductKey,

    R.RegionKey,

    S.Quantity,

    S.SalesAmount,

    S.TotalCost,

    S.Profit

FROM dbo.Sales AS S

INNER JOIN dbo.DIM_DATE AS D
    ON D.OrderDate = S.OrderDate

INNER JOIN dbo.DIM_CUSTOMER AS C
    ON C.CustomerID = S.CustomerID

INNER JOIN dbo.DIM_PRODUCT AS P
    ON P.ProductName = S.ProductName
   AND (
        P.Category = S.Category
        OR (P.Category IS NULL AND S.Category IS NULL)
       )

INNER JOIN dbo.DIM_REGION AS R
    ON R.RegionName = S.Region

WHERE NOT EXISTS
(
    SELECT 1
    FROM dbo.FACT_SALES AS F
    WHERE F.OrderID = S.OrderID
);
GO


/* ============================================
   11. VERIFY ALL TABLES
   ============================================ */

SELECT * FROM dbo.DIM_DATE;

SELECT * FROM dbo.DIM_PRODUCT;

SELECT * FROM dbo.DIM_CUSTOMER;

SELECT * FROM dbo.DIM_REGION;

SELECT * FROM dbo.FACT_SALES;
GO


/* ============================================
   12. CHECK TOTAL SALES
   ============================================ */

SELECT
    SUM(SalesAmount) AS TotalRevenue,
    SUM(Profit) AS TotalProfit,
    SUM(Quantity) AS TotalQuantity
FROM dbo.FACT_SALES;
GO