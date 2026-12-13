USE CustomerAnalytics;
GO

CREATE VIEW dbo.Online_Retail_Analytics
AS
SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    Quantity * UnitPrice AS Sales,
    CustomerID,
    Country,

    YEAR(InvoiceDate) AS Sales_Year,
    MONTH(InvoiceDate) AS Sales_Month,
    DATENAME(MONTH, InvoiceDate) AS Sales_Month_Name,

    CASE
        WHEN Quantity * UnitPrice < 100 THEN 'Low'
        WHEN Quantity * UnitPrice < 500 THEN 'Medium'
        ELSE 'High'
    END AS Sales_Category

FROM dbo.Clean_Online_Retail;
GO

SELECT TOP 10 *
FROM dbo.Online_Retail_Analytics;