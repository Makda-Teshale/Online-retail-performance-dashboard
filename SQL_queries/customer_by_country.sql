SELECT  
 Country,
 count(DISTINCT CustomerID) AS total_customers,
 Sum(UnitPrice*Quantity) AS total_revenue
FROM `rugged-ether-396014.project2.online_retail` 
WHERE CustomerID IS NOT NULL
GROUP BY Country
ORDER BY total_revenue DESC;
