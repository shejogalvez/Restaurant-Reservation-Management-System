CREATE OR ALTER FUNCTION fn_CalculateRevenue (@RestaurantId INT)
RETURNS DECIMAL(18, 2) AS
BEGIN
    RETURN (
        SELECT SUM(TotalAmount) FROM Orders o
        JOIN Reservations r ON o.ReservationId = r.ReservationId
        WHERE r.RestaurantId = @RestaurantId)
END
GO
-- Example use
SELECT dbo.fn_calculateRevenue(1) AS TotalRevenue