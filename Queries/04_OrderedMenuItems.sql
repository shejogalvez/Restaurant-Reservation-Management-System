DECLARE @ReservationId INT = 50 -- specific reservation

SELECT t1.ItemId, Name, [Description], Price, Quantity FROM
    (SELECT ItemId, Quantity FROM OrderItems i
    JOIN Orders o ON o.OrderId = i.OrderId
    WHERE o.ReservationId = @ReservationId) t1
JOIN MenuItems mi ON mi.ItemId = t1.ItemId