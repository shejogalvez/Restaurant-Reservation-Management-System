-- Reset and create tables
DROP TABLE IF EXISTS OrderItems;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Reservations;
DROP TABLE IF EXISTS Tables;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS MenuItems;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Restaurants;

-- =========================
-- Restaurants
-- =========================
CREATE TABLE Restaurants (
    RestaurantId INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Address VARCHAR(200) NOT NULL,
    PhoneNumber VARCHAR(20),
    OpeningHours VARCHAR(100)
);

-- =========================
-- Customers
-- =========================
CREATE TABLE Customers (
    CustomerId INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    PhoneNumber VARCHAR(20)
);

-- =========================
-- Tables
-- =========================
CREATE TABLE Tables (
    TableId INT IDENTITY(1,1) PRIMARY KEY,
    RestaurantId INT NOT NULL FOREIGN KEY REFERENCES Restaurants(RestaurantId) ON DELETE CASCADE,
    Capacity SMALLINT NOT NULL CHECK (Capacity > 0)
);

-- =========================
-- Employees
-- =========================
CREATE TABLE Employees (
    EmployeeId INT IDENTITY(1,1) PRIMARY KEY,
    RestaurantId INT NOT NULL FOREIGN KEY REFERENCES Restaurants(RestaurantId) ON DELETE CASCADE,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Position VARCHAR(20) NOT NULL CHECK (Position IN ('VIPOrdersWaiter', 'StandardWaiter', 'AssistantWaiter', 'Cook', 'Manager')),
);

-- =========================
-- MenuItems
-- =========================
CREATE TABLE MenuItems (
    ItemId INT IDENTITY(1,1) PRIMARY KEY,
    RestaurantId INT NOT NULL FOREIGN KEY REFERENCES Restaurants(RestaurantId) ON DELETE CASCADE,
    Name VARCHAR(100) NOT NULL,
    Description VARCHAR(255),
    Price DECIMAL(9,2) NOT NULL CHECK (Price >= 0),
);

-- =========================
-- Reservations
-- =========================
CREATE TABLE Reservations (
    ReservationId INT IDENTITY(1,1) PRIMARY KEY,
    CustomerId INT NOT NULL FOREIGN KEY REFERENCES Customers(CustomerId),
    RestaurantId INT NOT NULL FOREIGN KEY REFERENCES Restaurants(RestaurantId),
    TableId INT NOT NULL FOREIGN KEY REFERENCES Tables(TableId),
    ReservationDate DATETIME NOT NULL,
    PartySize SMALLINT NOT NULL CHECK (PartySize > 0)
);

-- =========================
-- Orders
-- =========================
CREATE TABLE Orders (
    OrderId INT IDENTITY(1,1) PRIMARY KEY,
    ReservationId INT FOREIGN KEY REFERENCES Reservations(ReservationId),
    EmployeeId INT NOT NULL FOREIGN KEY REFERENCES Employees(EmployeeId),
    OrderDate DATETIME NOT NULL DEFAULT GETDATE(),
    TotalAmount DECIMAL(9,2) NOT NULL CHECK (TotalAmount >= 0)
);
-- =========================
-- OrderItems
-- =========================
CREATE TABLE OrderItems (
    OrderItemId INT IDENTITY(1,1) PRIMARY KEY,
    OrderId INT NOT NULL FOREIGN KEY REFERENCES Orders(OrderId) ON DELETE CASCADE,
    ItemId INT NOT NULL FOREIGN KEY REFERENCES MenuItems(ItemId),
    Quantity INT NOT NULL CHECK (Quantity > 0)
);