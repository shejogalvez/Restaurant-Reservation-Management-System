DECLARE @employeeId INT = 50 

SELECT AVG(TotalAmount) AS AverageOrderAmount FROM Orders
WHERE EmployeeId = @employeeId