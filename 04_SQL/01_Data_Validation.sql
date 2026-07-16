-- Total customers
SELECT COUNT(*) FROM customers;

-- Duplicate customer IDs
SELECT customer_id, COUNT(*)
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Null values
SELECT COUNT(*)
FROM products
WHERE product_category_name IS NULL;



-- ============================================
-- Olist End-to-End Data Analytics
-- Data Validation Script
-- ============================================

-- =====================================================
-- 1. Row Count Validation
-- =====================================================

SELECT 'customers' AS table_name, COUNT(*) AS total_rows FROM customers
UNION ALL
SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL
SELECT 'order_reviews', COUNT(*) FROM order_reviews
UNION ALL
SELECT 'geolocation', COUNT(*) FROM geolocation
UNION ALL
SELECT 'product_category_translation', COUNT(*) FROM product_category_translation;

-- ============================================
-- Order Status Distribution
-- ============================================

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

SELECT
    COUNT(*) AS missing_category
FROM products
WHERE product_category_name IS NULL;


SELECT
    COUNT(*) AS missing_review_comments
FROM order_reviews
WHERE review_comment_message IS NULL;

SELECT
COUNT(*) AS missing_delivery_date
FROM orders
WHERE order_delivered_customer_date IS NULL;


// missing product dimension 
SELECT
COUNT(*) AS missing_weight
FROM products
WHERE product_weight_g IS NULL;

//CREATE OR REPLACE VIEW vw_sales AS

SELECT
    o.order_id,
    o.customer_id,
    o.order_purchase_timestamp,
    oi.product_id,
    oi.seller_id,
    oi.price,
    oi.freight_value,
    p.product_category_name,
    c.customer_city,
    c.customer_state
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id;