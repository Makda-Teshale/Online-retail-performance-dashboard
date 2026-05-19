WITH
  CustomerPurchaseSummary AS (
  SELECT
    online_retail.CustomerID,
    COUNT(DISTINCT online_retail.InvoiceNo) AS NumberOfInvoices,
    SUM(online_retail.Quantity * online_retail.UnitPrice) AS TotalRevenue
  FROM
    `rugged-ether-396014`.`project2`.`online_retail` AS online_retail
  WHERE
    online_retail.CustomerID IS NOT NULL
    AND online_retail.Quantity > 0
    AND online_retail.UnitPrice > 0
  GROUP BY
    online_retail.CustomerID ),
  CustomerTypeSummary AS (
  SELECT
    CASE
      WHEN NumberOfInvoices = 1 THEN 'One-Time Customer'
      ELSE 'Repeat Customer'
  END
    AS CustomerType,
    COUNT(DISTINCT CustomerID) AS NumberOfCustomers,
    SUM(TotalRevenue) AS TotalRevenueByCustomerType
  FROM
    `CustomerPurchaseSummary`
  GROUP BY
    CustomerType ),
  OverallRevenue AS (
  SELECT
    SUM(TotalRevenueByCustomerType) AS GrandTotalRevenue
  FROM
    `CustomerTypeSummary` )
SELECT
  cts.CustomerType,
  cts.NumberOfCustomers,
  cts.TotalRevenueByCustomerType,
  (cts.TotalRevenueByCustomerType / orv.GrandTotalRevenue) * 100 AS PercentageOfTotalRevenue
FROM
  `CustomerTypeSummary` AS cts
CROSS JOIN
  `OverallRevenue` AS orv
ORDER BY
  cts.CustomerType;
