-- Create LogAudit Table
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].AuditLog') AND type = 'U')
BEGIN
    CREATE TABLE AuditLog (
        AuditLogId INT IDENTITY(1,1) PRIMARY KEY,
        RestaurantId INT, 
        TableId INT, 
        ReservationDate DATETIME,
        ChangeDate DATETIME
    );
END;
GO
-- Create Trigger on Reservation insert
CREATE OR ALTER TRIGGER trg_ReservationInsert
ON Reservations FOR INSERT
AS
    INSERT INTO AuditLog (RestaurantId, TableId, ReservationDate, ChangeDate)
    SELECT RestaurantId, TableId, ReservationDate, GETDATE()
    FROM INSERTED;
GO
-- Test
DECLARE @runTest TINYINT = 0;
IF (@runTest = 1)
BEGIN
    DECLARE @table_id INT, @capacity INT, @RestaurantId INT
    SELECT TOP 1 @table_id = TableId, @capacity = Capacity, @RestaurantId = RestaurantId FROM Tables ORDER BY NEWID()
    INSERT INTO Reservations (CustomerId, RestaurantId, TableId, ReservationDate, PartySize)
    VALUES (
        (SELECT TOP 1 CustomerId FROM Customers ORDER BY NEWID()), 
        @RestaurantId, 
        @table_id,
        GETDATE() + FLOOR(RAND() * 100) - 50,
        LEAST(FLOOR(RAND() * 9) + 1, @capacity));
    
    SELECT * FROM AuditLog;

    DELETE FROM Reservations WHERE ReservationId = (SELECT MAX(ReservationId) FROM Reservations)
    DELETE FROM AuditLog WHERE AuditLogId = (SELECT MAX(AuditLogId) FROM AuditLog)
END