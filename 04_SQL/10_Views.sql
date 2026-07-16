-- Sales Summary View

CREATE VIEW vw_sales_summary AS
SELECT
COUNT(DISTINCT order_id) total_orders,
SUM(price) total_revenue,
AVG(price) average_order_value
FROM order_items;

---------------------------------------------------

-- Customer Summary View

CREATE VIEW vw_customer_summary AS
SELECT
customer_state,
COUNT(*) total_customers
FROM customers
GROUP BY customer_state;

---------------------------------------------------

-- Product Summary View

CREATE VIEW vw_product_summary AS
SELECT
product_category_name,
COUNT(*) total_products
FROM products
GROUP BY product_category_name;

---------------------------------------------------

-- Seller Summary View

CREATE VIEW vw_seller_summary AS
SELECT
seller_state,
COUNT(*) total_sellers
FROM sellers
GROUP BY seller_state;