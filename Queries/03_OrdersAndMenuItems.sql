DECLARE @ReservationId INT = 30 -- specific reservation

SELECT o.OrderId, OrderDate, o.TotalAmount, m.Name, m.[Description], m.Price FROM OrderItems i
JOIN Orders o ON o.OrderId = i.OrderId
JOIN MenuItems m ON m.ItemId = i.ItemId
WHERE o.ReservationId = @ReservationId