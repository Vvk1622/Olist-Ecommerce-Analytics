-- =====================================================
-- PRODUCT ANALYSIS
-- =====================================================

-- 1. Total Products
SELECT
COUNT(*) AS total_products
FROM products;

---------------------------------------------------------

-- 2. Total Product Categories
SELECT
COUNT(DISTINCT product_category_name) AS total_categories
FROM products;

---------------------------------------------------------

-- 3. Products with Missing Categories
SELECT
COUNT(*) AS missing_categories
FROM products
WHERE product_category_name IS NULL;

---------------------------------------------------------

-- 4. Top 10 Product Categories by Number of Products
SELECT

product_category_name,

COUNT(*) AS total_products

FROM products

GROUP BY product_category_name

ORDER BY total_products DESC

LIMIT 10;

---------------------------------------------------------

-- 5. Top 10 Categories by Revenue

SELECT

p.product_category_name,

ROUND(SUM(oi.price),2) AS revenue

FROM order_items oi

JOIN products p
ON oi.product_id = p.product_id

GROUP BY p.product_category_name

ORDER BY revenue DESC

LIMIT 10;

---------------------------------------------------------

-- 6. Top 10 Categories by Orders

SELECT

p.product_category_name,

COUNT(oi.order_id) AS total_orders

FROM order_items oi

JOIN products p
ON oi.product_id = p.product_id

GROUP BY p.product_category_name

ORDER BY total_orders DESC

LIMIT 10;

---------------------------------------------------------

-- 7. Average Product Price by Category

SELECT

p.product_category_name,

ROUND(AVG(oi.price),2) AS average_price

FROM order_items oi

JOIN products p
ON oi.product_id = p.product_id

GROUP BY p.product_category_name

ORDER BY average_price DESC

LIMIT 10;

---------------------------------------------------------

-- 8. Most Expensive Products Sold

SELECT

product_id,

MAX(price) AS highest_price

FROM order_items

GROUP BY product_id

ORDER BY highest_price DESC

LIMIT 10;

---------------------------------------------------------

-- 9. Revenue Contribution by Category (%)

SELECT

p.product_category_name,

ROUND(SUM(oi.price),2) AS revenue,

ROUND(

100 * SUM(oi.price)
/ SUM(SUM(oi.price)) OVER(),

2

) AS contribution_percentage

FROM order_items oi

JOIN products p
ON oi.product_id = p.product_id

GROUP BY p.product_category_name

ORDER BY revenue DESC;

---------------------------------------------------------

-- 10. Category Ranking using Window Function

SELECT

p.product_category_name,

ROUND(SUM(oi.price),2) AS revenue,

RANK() OVER(

ORDER BY SUM(oi.price) DESC

) AS revenue_rank

FROM order_items oi

JOIN products p
ON oi.product_id = p.product_id

GROUP BY p.product_category_name

ORDER BY revenue DESC;

---------------------------------------------------------

-- 11. Running Revenue (Window Function)

SELECT

p.product_category_name,

ROUND(SUM(oi.price),2) AS revenue,

ROUND(

SUM(SUM(oi.price)) OVER(

ORDER BY SUM(oi.price) DESC

),2

) AS running_revenue

FROM order_items oi

JOIN products p
ON oi.product_id = p.product_id

GROUP BY p.product_category_name

ORDER BY revenue DESC;

---------------------------------------------------------

-- 12. Top Selling Products

SELECT

product_id,

COUNT(*) AS total_sales

FROM order_items

GROUP BY product_id

ORDER BY total_sales DESC

LIMIT 10;