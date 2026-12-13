USE CustomerAnalytics;
GO

CREATE VIEW dbo.Customer_RFM AS
SELECT
    CustomerID,
    DATEDIFF(
        DAY,
        MAX(InvoiceDate),
        (SELECT MAX(InvoiceDate)
         FROM dbo.Clean_Online_Retail)
    ) AS Recency,

    COUNT(DISTINCT InvoiceNo) AS Frequency,

    SUM(Quantity * UnitPrice) AS Monetary

FROM dbo.Clean_Online_Retail
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID;
GO

SELECT TOP 20 *
FROM dbo.Customer_RFM
ORDER BY Monetary DESC;