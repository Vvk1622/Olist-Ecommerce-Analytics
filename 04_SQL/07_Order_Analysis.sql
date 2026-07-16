-- ==========================================
-- 1. Total Orders
-- ==========================================

SELECT COUNT(*) AS total_orders
FROM orders;

-- ==========================================
-- 2. Order Status Distribution
-- ==========================================

SELECT
order_status,
COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- ==========================================
-- 3. Orders by Month
-- ==========================================

SELECT
DATE_TRUNC('month', order_purchase_timestamp) AS month,
COUNT(*) AS total_orders
FROM orders
GROUP BY month
ORDER BY month;

-- ==========================================
-- 4. Average Delivery Time (Days)
-- ==========================================

SELECT
ROUND(
AVG(order_delivered_customer_date-order_purchase_timestamp),
2
) AS avg_delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;

-- ==========================================
-- 5. Average Estimated Delivery Time
-- ==========================================

SELECT
ROUND(
AVG(order_estimated_delivery_date-order_purchase_timestamp),
2
) AS estimated_delivery_days
FROM orders;

-- ==========================================
-- 6. Delayed Orders
-- ==========================================

SELECT
COUNT(*) AS delayed_orders
FROM orders
WHERE order_delivered_customer_date >
order_estimated_delivery_date;

-- ==========================================
-- 7. On-Time Delivery %
-- ==========================================

SELECT
ROUND(
100.0 *
SUM(
CASE
WHEN order_delivered_customer_date<=order_estimated_delivery_date
THEN 1
ELSE 0
END
)
/COUNT(*),2
) AS on_time_percentage
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;

-- ==========================================
-- 8. Average Approval Time (Hours)
-- ==========================================

SELECT
ROUND(
AVG(order_approved_at-order_purchase_timestamp)*24,
2
) AS avg_approval_hours
FROM orders
WHERE order_approved_at IS NOT NULL;