USE CustomerAnalytics;
GO


SELECT TOP 10 *
FROM [dbo].['Online Retail$'];

SELECT COUNT(*) AS Total_Records
FROM [dbo].['Online Retail$'];

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END) AS Missing_CustomerID,
    SUM(CASE WHEN Description IS NULL THEN 1 ELSE 0 END) AS Missing_Description,
    SUM(CASE WHEN InvoiceNo IS NULL THEN 1 ELSE 0 END) AS Missing_InvoiceNo
FROM [dbo].['Online Retail$'];

SELECT COUNT(*) AS Cancelled_Transactions
FROM [dbo].['Online Retail$']
WHERE InvoiceNo LIKE 'C%';

SELECT COUNT(*) AS Negative_Quantity_Rows
FROM [dbo].['Online Retail$']
WHERE Quantity < 0;

SELECT COUNT(*) AS Invalid_Price_Rows
FROM [dbo].['Online Retail$']
WHERE UnitPrice <= 0;

SELECT *
FROM [dbo].['Online Retail$']
WHERE Quantity <= 0;

SELECT TABLE_SCHEMA, TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES;

SELECT TOP 20
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
FROM [dbo].['Online Retail$']
WHERE Quantity <= 0
ORDER BY Quantity;

SELECT TOP 20
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
FROM [dbo].['Online Retail$']
WHERE UnitPrice <= 0
ORDER BY UnitPrice;

SELECT *
FROM sys.views
WHERE name = 'Clean_Online_Retail';


SELECT 
    name,
    type_desc
FROM sys.objects
WHERE name = 'Clean_Online_Retail';

Go
CREATE VIEW dbo.Clean_Online_Retail
AS
SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
FROM [dbo].['Online Retail$']
WHERE Quantity > 0
  AND UnitPrice > 0
  AND InvoiceNo NOT LIKE 'C%';
GO

SELECT TOP 10 *
FROM dbo.Clean_Online_Retail;

SELECT TOP 10
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    Quantity * UnitPrice AS Sales,
    CustomerID,
    Country
FROM dbo.Clean_Online_Retail;

SELECT
    SUM(Quantity * UnitPrice) AS Total_Sales
FROM dbo.Clean_Online_Retail;

SELECT
    Country,
    SUM(Quantity * UnitPrice) AS Total_Sales
FROM dbo.Clean_Online_Retail
GROUP BY Country
ORDER BY Total_Sales DESC;

SELECT TOP 10
    Description,
    SUM(Quantity) AS Total_Quantity,
    SUM(Quantity * UnitPrice) AS Total_Sales
FROM dbo.Clean_Online_Retail
GROUP BY Description
ORDER BY Total_Sales DESC;

SELECT TOP 10
    CustomerID,
    SUM(Quantity * UnitPrice) AS Total_Sales,
    SUM(Quantity) AS Total_Quantity,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM dbo.Clean_Online_Retail
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY Total_Sales DESC;

SELECT
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    SUM(Quantity * UnitPrice) AS Total_Sales,
    AVG(Quantity * UnitPrice) AS Average_Transaction_Value
FROM dbo.Clean_Online_Retail
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY Total_Sales DESC;

SELECT
    YEAR(InvoiceDate) AS Sales_Year,
    MONTH(InvoiceDate) AS Sales_Month,
    SUM(Quantity * UnitPrice) AS Total_Sales
FROM dbo.Clean_Online_Retail
GROUP BY
    YEAR(InvoiceDate),
    MONTH(InvoiceDate)
ORDER BY
    Sales_Year,
    Sales_Month;