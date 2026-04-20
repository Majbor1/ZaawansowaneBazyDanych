CREATE VIEW Student_6.v_Discount
AS 
SELECT 
    Name,
    Profit,
    Margin,
    ListPrice,
    SuggestedPrice
FROM Student_6.MyLogicView
WHERE [Status] = 'YES'