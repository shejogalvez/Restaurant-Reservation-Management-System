CREATE OR ALTER FUNCTION fn_CalculateSalary (@EmployeeId INT)
RETURNS DECIMAL AS
BEGIN
    RETURN (
        SELECT orders_n * 
            CASE e.[Position]
                WHEN 'VIPOrdersWaiter' THEN 5
                WHEN 'StandardWaiter'  THEN 4
                WHEN 'AssistantWaiter' THEN 3
            END
        FROM (SELECT EmployeeId, COUNT(*) AS orders_n FROM Orders GROUP BY EmployeeId) o
        JOIN Employees e ON o.EmployeeId = e.EmployeeId
        WHERE o.EmployeeId = @EmployeeId)
END
GO
-- Example use
SELECT dbo.fn_CalculateSalary(2) AS TotalRevenue