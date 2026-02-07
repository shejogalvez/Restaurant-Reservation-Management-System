CREATE OR ALTER PROCEDURE sp_ResrvedTablesReport (@StartDate DATETIME, @EndDate DATETIME) AS
BEGIN
    SELECT DISTINCT t.TableId, t.Capacity, rst.* FROM Reservations r
    JOIN Tables t ON r.TableId = t.TableId
    JOIN Restaurants rst ON rst.RestaurantId = r.RestaurantId
    WHERE r.ReservationDate >= @StartDate AND r.ReservationDate <= @EndDate
    ORDER BY t.TableId
END
GO
-- Example Use
DECLARE @sd DATETIME = GETDATE() + 2
DECLARE @ed DATETIME = GETDATE() + 4
EXEC sp_ResrvedTablesReport @sd, @ed