CREATE OR ALTER PROCEDURE sp_AddNewOrder (@ReservationId INT, @EmployeeId INT, @OrderDate DATETIME, @TotalAmount DECIMAL) AS
BEGIN
    IF NOT EXISTS (SELECT * FROM Reservations WHERE ReservationId = @ReservationId)
        OR NOT EXISTS (SELECT * FROM Employees WHERE EmployeeId = @EmployeeId)
        THROW 404000, 'ReservationId or EmployeeId don''t exists in the database', 1;
    ELSE
        INSERT INTO Orders (ReservationId, EmployeeId, OrderDate, TotalAmount)
        VALUES (@ReservationId, @EmployeeId, @OrderDate, @TotalAmount)
END
GO
-- Example Use
EXEC sp_AddNewOrder 1, 9000, '2026-02-12T12:35:35', 25.99