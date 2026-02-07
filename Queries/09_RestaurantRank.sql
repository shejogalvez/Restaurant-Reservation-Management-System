WITH CTE AS (
    SELECT COUNT(*) AS cnt, RestaurantId FROM Reservations
    GROUP BY RestaurantId)
SELECT t1.*, COALESCE(cnt, 0) AS PopularityScore, RANK() OVER(ORDER BY cnt DESC) AS PopularityRank FROM Restaurants t1
LEFT JOIN CTE t2 ON t1.RestaurantId = t2.RestaurantId
