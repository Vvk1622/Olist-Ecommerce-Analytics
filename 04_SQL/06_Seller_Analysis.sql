-- =====================================================
-- SELLER ANALYSIS
-- =====================================================

-- 1. Total Sellers
SELECT
COUNT(DISTINCT seller_id) AS total_sellers
FROM sellers;

---------------------------------------------------------

-- 2. Sellers by State

SELECT
seller_state,
COUNT(*) AS total_sellers
FROM sellers
GROUP BY seller_state
ORDER BY total_sellers DESC;

---------------------------------------------------------

-- 3. Sellers by City (Top 10)

SELECT
seller_city,
COUNT(*) AS total_sellers
FROM sellers
GROUP BY seller_city
ORDER BY total_sellers DESC
LIMIT 10;

---------------------------------------------------------

-- 4. Top 10 Sellers by Revenue

SELECT

s.seller_id,

ROUND(SUM(oi.price),2) AS revenue

FROM sellers s

JOIN order_items oi
ON s.seller_id = oi.seller_id

GROUP BY s.seller_id

ORDER BY revenue DESC

LIMIT 10;

---------------------------------------------------------

-- 5. Top 10 Sellers by Orders

SELECT

s.seller_id,

COUNT(DISTINCT oi.order_id) AS total_orders

FROM sellers s

JOIN order_items oi
ON s.seller_id = oi.seller_id

GROUP BY s.seller_id

ORDER BY total_orders DESC

LIMIT 10;

---------------------------------------------------------

-- 6. Average Revenue per Seller

SELECT

ROUND(

SUM(price)
/COUNT(DISTINCT seller_id),

2

) AS avg_revenue_per_seller

FROM order_items;

---------------------------------------------------------

-- 7. Revenue Contribution by Seller (Top 10)

SELECT

seller_id,

ROUND(SUM(price),2) AS revenue,

ROUND(

100.0 * SUM(price)
/SUM(SUM(price)) OVER(),

2

) AS contribution_percentage

FROM order_items

GROUP BY seller_id

ORDER BY revenue DESC

LIMIT 10;

---------------------------------------------------------

-- 8. Seller Ranking using Window Function

SELECT

seller_id,

ROUND(SUM(price),2) AS revenue,

RANK() OVER(

ORDER BY SUM(price) DESC

) AS revenue_rank

FROM order_items

GROUP BY seller_id

ORDER BY revenue DESC;

---------------------------------------------------------

-- 9. Running Revenue by Seller

SELECT

seller_id,

ROUND(SUM(price),2) AS revenue,

ROUND(

SUM(SUM(price)) OVER(

ORDER BY SUM(price) DESC

),

2

) AS running_revenue

FROM order_items

GROUP BY seller_id

ORDER BY revenue DESC;

---------------------------------------------------------

-- 10. Sellers with More Than 100 Orders

SELECT

seller_id,

COUNT(order_id) AS total_orders

FROM order_items

GROUP BY seller_id

HAVING COUNT(order_id) > 100

ORDER BY total_orders DESC;

---------------------------------------------------------

-- 11. Seller Performance Classification

SELECT

seller_id,

ROUND(SUM(price),2) AS revenue,

CASE

WHEN SUM(price) >= 100000 THEN 'High Performer'

WHEN SUM(price) >= 50000 THEN 'Medium Performer'

ELSE 'Low Performer'

END AS performance

FROM order_items

GROUP BY seller_id

ORDER BY revenue DESC;

---------------------------------------------------------

-- 12. Top Seller by Average Order Value

SELECT

seller_id,

ROUND(AVG(price),2) AS avg_order_value

FROM order_items

GROUP BY seller_id

ORDER BY avg_order_value DESC

LIMIT 10;