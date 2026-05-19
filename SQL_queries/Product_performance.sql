WITH Product_sales AS (
 SELECT 
   StockCode,
   SUM(Quantity) AS Total_unit_sold
 FROM `rugged-ether-396014.project2.online_retail` 
 WHERE Quantity > 0
 GROUP BY StockCode
 ),
 Product_revenue AS (
  SELECT
   StockCode,
   SUM(Quantity*UnitPrice) AS total_Revenue,
  FROM `rugged-ether-396014.project2.online_retail`
  GROUP BY StockCode
 ),
 Product_returned AS (
  SELECT
      StockCode,
   SUM(Quantity) AS total_returned
  FROM `rugged-ether-396014.project2.online_retail`
  WHERE Quantity < 0
  GROUP BY StockCode
 )
SELECT 
  s.StockCode,
  s.Total_unit_sold,
  r.Total_revenue,
  t.total_returned
FROM product_sales AS s
LEFT JOIN product_revenue AS r
ON s.StockCode = r.StockCode
LEFT JOIN product_returned AS t ON s.Stockcode = t.stockcode
ORDER BY r.Total_revenue DESC;



