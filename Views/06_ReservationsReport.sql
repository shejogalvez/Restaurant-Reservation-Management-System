CREATE OR ALTER VIEW reservation_report AS
SELECT t1.ReservationId, t1.ReservationDate, t1.PartySize, 
t2.Name, t2.Address, t2.PhoneNumber AS RestaurantPhoneNumber, 
t3.FirstName, t3.LastName, t3.PhoneNumber CustomerPhoneNumber, t3.Email
FROM Reservations t1
JOIN Restaurants t2 ON t1.RestaurantId = t2.RestaurantId
JOIN Customers t3 ON t1.CustomerId = t3.CustomerId
GO
SELECT * From reservation_report