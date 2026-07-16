-- ==========================================
-- 1. Average Delivery Days
-- ==========================================

SELECT
ROUND(
AVG(order_delivered_customer_date-order_purchase_timestamp),
2
) AS avg_delivery_days
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;

-- ==========================================
-- 2. Fastest Delivery
-- ==========================================

SELECT
MIN(order_delivered_customer_date-order_purchase_timestamp)
AS fastest_delivery
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;

-- ==========================================
-- 3. Slowest Delivery
-- ==========================================

SELECT
MAX(order_delivered_customer_date-order_purchase_timestamp)
AS slowest_delivery
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;

-- ==========================================
-- 4. Average Shipping Time
-- ==========================================

SELECT
ROUND(
AVG(order_delivered_carrier_date-order_approved_at),
2
) AS avg_shipping_days
FROM orders
WHERE order_delivered_carrier_date IS NOT NULL;

-- ==========================================
-- 5. Orders Delivered Late
-- ==========================================

SELECT
COUNT(*) AS delayed_orders
FROM orders
WHERE order_delivered_customer_date >
order_estimated_delivery_date;

-- ==========================================
-- 6. Orders Delivered On Time
-- ==========================================

SELECT
COUNT(*) AS on_time_orders
FROM orders
WHERE order_delivered_customer_date<=order_estimated_delivery_date;

-- ==========================================
-- 7. Delivery Performance %
-- ==========================================

SELECT
ROUND(
100.0*
SUM(
CASE
WHEN order_delivered_customer_date<=order_estimated_delivery_date
THEN 1
ELSE 0
END
)/COUNT(*),2
) AS delivery_success_rate
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;