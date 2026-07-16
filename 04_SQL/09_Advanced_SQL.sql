-- ==========================================
-- 1. Revenue Rank by Category
-- ==========================================

SELECT
product_category_name,
SUM(price) revenue,
RANK() OVER(ORDER BY SUM(price) DESC) revenue_rank
FROM order_items oi
JOIN products p
ON oi.product_id=p.product_id
GROUP BY product_category_name;

-- ==========================================
-- 2. Dense Rank
-- ==========================================

SELECT
product_category_name,
SUM(price),
DENSE_RANK() OVER(ORDER BY SUM(price) DESC)
FROM order_items oi
JOIN products p
ON oi.product_id=p.product_id
GROUP BY product_category_name;

-- ==========================================
-- 3. Running Revenue
-- ==========================================

SELECT
product_category_name,
SUM(price) revenue,
SUM(SUM(price))
OVER(ORDER BY SUM(price) DESC)
AS running_total
FROM order_items oi
JOIN products p
ON oi.product_id=p.product_id
GROUP BY product_category_name;

-- ==========================================
-- 4. Top 5 Sellers
-- ==========================================

WITH seller_sales AS
(
SELECT
seller_id,
SUM(price) revenue
FROM order_items
GROUP BY seller_id
)

SELECT *
FROM seller_sales
ORDER BY revenue DESC
LIMIT 5;

-- ==========================================
-- 5. CASE Statement
-- ==========================================

SELECT
price,
CASE
WHEN price<100 THEN 'Low'
WHEN price<500 THEN 'Medium'
ELSE 'High'
END Price_Category
FROM order_items;

-- ==========================================
-- 6. Average Revenue by Seller
-- ==========================================

SELECT
seller_id,
AVG(price)
FROM order_items
GROUP BY seller_id;

-- ==========================================
-- 7. Top Categories
-- ==========================================

SELECT
product_category_name,
COUNT(*)
FROM products
GROUP BY product_category_name
ORDER BY COUNT(*) DESC
LIMIT 10;

-- ==========================================
-- 8. Customer Order Ranking
-- ==========================================

SELECT
customer_id,
COUNT(*) total_orders,
RANK() OVER(ORDER BY COUNT(*) DESC)
FROM orders
GROUP BY customer_id;