SET NOCOUNT ON;
DECLARE @n_restaurants INT = 50;
DECLARE @n_customers INT = 400;
DECLARE @n_tables INT = 100;
DECLARE @n_employees INT = 100;
DECLARE @n_menuitems INT = 1000;
DECLARE @n_reservations INT = 500;
DECLARE @n_orders INT = 500;
DECLARE @n_order_items INT = 1500;

DECLARE @counter INT;

-- =========================
-- Restaurants
-- =========================
SET @counter = 0
WHILE @counter < @n_restaurants
BEGIN
    INSERT INTO Restaurants (Name, Address, PhoneNumber, OpeningHours) 
    VALUES ('Restaurant ' + FORMAT(@counter, 'D1'), 'Address ' + FORMAT(@counter, 'D1'), '555-2'+ FORMAT(@counter, 'D3'), '09:00-22:00');
    SET @counter  = @counter  + 1
END
-- =========================
-- Customers
-- =========================
SET @counter = 0
WHILE @counter < @n_customers
BEGIN
    INSERT INTO Customers (FirstName, LastName, Email, PhoneNumber) 
    VALUES (
        'Customer' + FORMAT(@counter, 'D1'), 
        'Last' + FORMAT(@counter, 'D1'), 
        'Customer' + FORMAT(@counter, 'D1') + '@mail.com', 
        '555-1' + FORMAT(@counter, 'D3'));
    SET @counter  = @counter  + 1
END

-- =========================
-- Tables
-- =========================
SET @counter = 0
WHILE @counter < @n_tables
BEGIN
    INSERT INTO Tables (RestaurantId, Capacity) 
    VALUES (
        (SELECT TOP 1 RestaurantId FROM Restaurants ORDER BY NEWID()), 
        FLOOR(RAND() * 9) + 1);
    SET @counter  = @counter  + 1
END

-- =========================
-- Employees
-- =========================
SET @counter = 0
WHILE @counter < @n_employees
BEGIN
    INSERT INTO Employees (RestaurantId, FirstName, LastName, Position) 
    VALUES (
        (SELECT TOP 1 RestaurantId FROM Restaurants ORDER BY NEWID()), 
        'Employee' + FORMAT(@counter, 'D1'), 
        'Last' + FORMAT(@counter, 'D1'), 
        CASE FLOOR(RAND() * 5)
            WHEN 0 THEN 'VIPOrdersWaiter'
            WHEN 1 THEN 'StandardWaiter'
            WHEN 2 THEN 'AssistantWaiter'
            WHEN 3 THEN 'Cook'
            ELSE 'Manager'
        END
    );
    SET @counter  = @counter  + 1
END

-- =========================
-- MenuItems
-- =========================
SET @counter = 0
WHILE @counter < @n_menuitems
BEGIN
    INSERT INTO MenuItems (RestaurantId, Name, Description, Price) 
    VALUES (
        (SELECT TOP 1 RestaurantId FROM Restaurants ORDER BY NEWID()), 
        'Item ' + FORMAT(@counter, 'D1'), 
        'Description' + FORMAT(@counter, 'D1'), 
        ROUND(RAND() * 35, 2)+ 5);
    SET @counter  = @counter  + 1
END

-- =========================
-- Reservations
-- =========================
SET NOCOUNT ON;
SET @counter = 0
WHILE @counter < @n_reservations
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
    SET @counter  = @counter  + 1
END

-- =========================
-- Orders
-- =========================
SET NOCOUNT ON;
SET @counter = 0
WHILE @counter < @n_orders
BEGIN
    INSERT INTO Orders (ReservationId, EmployeeId, OrderDate, TotalAmount)
    VALUES (
        (SELECT TOP 1 ReservationId FROM Reservations ORDER BY NEWID()), 
        (SELECT TOP 1 EmployeeId FROM Employees ORDER BY NEWID()), 
        GETDATE() + FLOOR(RAND() * 100) - 50,
        ROUND(RAND() * 150, 2) + 15)
    SET @counter  = @counter  + 1
END

-- =========================
-- OrderItems
-- =========================
SET @counter = 0
WHILE @counter < @n_order_items
BEGIN
    DECLARE @restaurant_id INT, @order_id INT
    SELECT TOP 1 @restaurant_id = RestaurantId, @order_id = OrderId FROM Orders o
    JOIN Reservations r ON o.ReservationId = r.ReservationId ORDER BY NEWID()
    INSERT INTO OrderItems (OrderId, ItemId, Quantity)
    VALUES (
        @order_id, 
        (SELECT TOP 1 ItemId FROM MenuItems WHERE RestaurantId = @restaurant_id ORDER BY NEWID()),
        FLOOR(RAND() * 5) + 1);
    SET @counter  = @counter  + 1
END