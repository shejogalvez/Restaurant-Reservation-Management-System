CREATE OR ALTER PROCEDURE sp_IncomingReservedTables AS
BEGIN
    CREATE TABLE #TempTable (RestaurantId INT, TableId INT, Capacity INT)
    INSERT INTO #TempTable
    SELECT DISTINCT t.* FROM Reservations r
    JOIN Tables t ON r.TableId = t.TableId
    WHERE r.ReservationDate > GETDATE()

    SELECT t.TableId, t.Capacity, r.* FROM Restaurants r
    JOIN #TempTable t ON t.RestaurantId = r.RestaurantId

    DROP TABLE #TempTable
END
GO
-- Example Use
EXEC sp_IncomingReservedTables