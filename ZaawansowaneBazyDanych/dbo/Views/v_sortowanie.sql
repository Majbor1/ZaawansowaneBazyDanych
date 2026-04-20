CREATE VIEW dbo.v_sortowanie AS
SELECT TOP 100
    ProductName, ProductNumber, CategoryName
FROM dbo.ProductCategories237586
GROUP BY ProductName, CategoryName, ProductNumber
ORDER BY ProductName