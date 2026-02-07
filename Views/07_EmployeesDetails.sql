CREATE OR ALTER VIEW employees_details AS
SELECT t1.EmployeeId, t1.FirstName, t1.LastName, t1.[Position], 
t2.Name, t2.Address, t2.PhoneNumber AS RestaurantPhoneNumber
FROM Employees t1
JOIN Restaurants t2 ON t1.RestaurantId = t2.RestaurantId
GO
SELECT * From employees_details