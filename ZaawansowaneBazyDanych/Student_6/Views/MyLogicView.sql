CREATE VIEW Student_6.MyLogicView
AS
SELECT 
    ProductID, 
    Name, 
    StandardCost, 
    ListPrice,
    (ListPrice - StandardCost) AS Profit,
    ROUND(((ListPrice - StandardCost) / NULLIF(StandardCost, 0)) * 100, 2) AS Margin,
    CASE 
        WHEN ((ListPrice - StandardCost) / NULLIF(StandardCost, 0)) > 0.4 THEN 'YES'
        ELSE 'NO'
    END AS [Status],
    ROUND(ListPrice * 0.85, 2) AS SuggestedPrice
FROM SalesLT.Product
WHERE ListPrice > 0 AND StandardCost > 0;