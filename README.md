# Restaurant-Reservation-Management-System

## **Background**: 
A group of restaurants wishes to transition from their traditional ordering and reservation system to a more robust digital platform. They are looking for a system that can efficiently manage their restaurant operations, including tracking orders, menu items, reservations, and more.

## **Objective**:

To design and implement a relational database using MS SQL that supports the restaurant’s operations and offers extensive querying capabilities.

## **Database Entity Relationship Model Diagram**:
![ER Diagram](./Restaurant_ERD.png)

## **Creation Scripts**
The Tables creation scripts start with DROP TABLE IF EXISTS to be able to run the scripts without failing, there is no CREATE TABLE IF EXISTS syntax in MSSQL so this was the best I came up with, INT were chosen for ID's as are simpler to work with and more efficient, decimals seems to be better for money fields and 9 of precision seems to be enough and saves 4 bytes for each row, only simple constraints like Foreign Key, unique email and non-negative values were implemented

## **Seeding Scripts**
For seeding the data tables a script was created that works by declaring the number of each entity in the top of the script, while loops are used as were the simplest to implement and synergies well with random functions, the drawback is that is considerably slower than other approaches, but with not too big values is a good choice.
My First approach was to just use random valid values for foreign keys in each table but that resulted in anomalies and inconsistencies in the data, so for some tables extra checks were needed when seeding the table, also for some initial values some errors can occur like, trying to add an order but the restaurant doesn't have menu-items or tables, but with the values provided by the exercise this cases are extremely unlikely.

## **Query Scripts**
Queries that asked results for a specific "x", first I thought to create functions that accepted a parameter "x" but after seeing that other requirements asked specifically to create functions I just declared the specific "x" with some value as a local variable.

Views and stored procedures scripts creates the DB Object and also run it with some parameters if are required.

1. 01_CustomerReservations: A simple where clause to match the specified CustomerId.
2. 02_ManagerEmployees: Also a simple where clause to match Position value of Employee with "Manager".
3. 03_OrdersAndMenuItems: Do a join between Orders and MenuItems.
4. 04_OrderedMenuItems: Do a double join using the OrderItems table as proxy to get data from both tables Order and items, where Order.ReservationId matches.
5. 05_AverageOrderAmount: Calculate aggregated value for all Orders that matches given EmployeeId.
6. 06_ReservationsReport: Use two joins to extract data from Reservations, Restaurants and Customers, change the name of phone numbers to differentiate between customers and restaurants.
7. 07_EmployeesDetails: Kind of a simpler version of the last view since it only shows information from two tables, so I used a join.
8. 08_ReservationsOrders: Use a CTE to retrieve the number of orders for each reservation, and do a left join with the CTE to include the reservations that don't have any orders, use `COALESCE` to transform null to 0 when joining.
9. 09_RestaurantRank: Use similar tactic to obtain the number of reservations for each restaurants, but now use the value to rank every restaurant.
10. 10_MostPopularMenuItems: Use two CTE, one to obtain the count of items for each MenuItem for a particular month (I interpreted it as a month in every year) by summing the Quantity of each item in OrderItems, then another to extract the rank by count of items, finally select those items that ranked first (I decided to include only items that were ordered at least once to not clutter the result).
11. 11_CalculateRevenue: Use a join to pass through Reservations to be able to match with the RestaurantId, and then just `SUM` over the total revenues, the return decimal type has increased precision due to that the result value could be much more bigger than each revenue.
12. 12_CalculateSalary: Similar workflow to before, using a join-where, but instead of summing I use the count of orders and multiply it by a value depending of the employee position, using a `CASE WHEN` clause, default precision of decimal is sufficient for this case.
13. 13_BorrowedBooksReport: starting from reservation table use a join to get the tables, and another to get the restaurant info, then just filter using the parameters, since I only care about tables and restaurant info, `SELECT DISTINCT` is used to filter out repeated reservations to the same table.
14. 14_AddNewOrder: Used `IF NOT EXISTS` to check for empty results for provided EmployeeId and ReservationId, then I used `THROW` to return the error result if any Id didn't exist, else the values are simply inserted.
15. 15_TempTable: Create a new TempTable at the start of the procedure, and inserted the results from a query to extract the requested tables data, to then join the temp table with restaurants, finally drop the TempTable.
16. 16_LogReservation: First use trick to mimic `CREATE IF NOT EXISTS` to create AuditLog table, then create the trigger to insert a value when a reservation is made, finally I add a test to add a reservation and then delete it to show that the log was made correctly.
