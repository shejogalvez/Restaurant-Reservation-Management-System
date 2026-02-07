WITH CTE AS (
SELECT COUNT(*) orders_n, ReservationId FROM Orders
GROUP BY ReservationId)
SELECT t1.*, COALESCE(orders_n, 0) OrdersCount FROM Reservations t1
LEFT JOIN CTE t2 ON t1.ReservationId = t2.ReservationId