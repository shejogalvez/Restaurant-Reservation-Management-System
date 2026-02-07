DECLARE @month INT = 1; --January

WITH ItemCount AS (
    SELECT SUM(Quantity) AS ItemCount, ItemId FROM OrderItems oi
    JOIN Orders o ON o.OrderId = oi.OrderId
    WHERE MONTH(o.OrderDate) = @month
    GROUP BY ItemId),
    
RestaurantItemRank AS (
    SELECT mi.*, ItemCount, RANK() OVER(PARTITION BY r.RestaurantId ORDER BY ItemCount DESC) AS rank FROM Restaurants r
    JOIN MenuItems mi ON r.RestaurantId = mi.RestaurantId
    JOIN ItemCount ic ON ic.ItemId = mi.ItemId
)

SELECT ItemId, RestaurantId, Name, [Description], Price, ItemCount FROM RestaurantItemRank
WHERE rank = 1