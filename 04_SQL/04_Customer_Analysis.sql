--Query 1 — Total Customers
-- ============================================
-- CUSTOMER ANALYSIS
-- ============================================

SELECT
COUNT(DISTINCT customer_unique_id) AS total_customers
FROM customers;

--Query 2 — Customers by State
SELECT
customer_state,
COUNT(*) AS total_customers
FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC;


--Query 3 — Top 10 Cities by Customer Count
SELECT
customer_city,
COUNT(*) AS total_customers
FROM customers
GROUP BY customer_city
ORDER BY total_customers DESC
LIMIT 10;

--Query 4 — New Customers by Month
SELECT

DATE_TRUNC('month', o.order_purchase_timestamp) AS month,

COUNT(DISTINCT c.customer_unique_id) AS new_customers

FROM orders o

JOIN customers c
ON o.customer_id = c.customer_id

GROUP BY month

ORDER BY month;

--Query 5 — Average Orders per Customer
SELECT

ROUND(
COUNT(o.order_id)::numeric
/
COUNT(DISTINCT c.customer_unique_id),
2
) AS avg_orders_per_customer

FROM customers c

JOIN orders o
ON c.customer_id = o.customer_id;
Query 6 — Top 10 Customers by Number of Orders
SELECT

c.customer_unique_id,

COUNT(o.order_id) AS total_orders

FROM customers c

JOIN orders o
ON c.customer_id = o.customer_id

GROUP BY c.customer_unique_id

ORDER BY total_orders DESC

LIMIT 10;


--Query 7 — Customer Distribution by State (%)
SELECT

customer_state,

COUNT(*) AS customers,

ROUND(
100.0 * COUNT(*) /
SUM(COUNT(*)) OVER (),
2
) AS percentage

FROM customers

GROUP BY customer_state

ORDER BY customers DESC;


--Query 8 — Customers Who Ordered More Than Once
SELECT

COUNT(*) AS repeat_customers

FROM (

SELECT

customer_unique_id,

COUNT(order_id)

FROM customers c

JOIN orders o
ON c.customer_id = o.customer_id

GROUP BY customer_unique_id

HAVING COUNT(order_id) > 1

)t;