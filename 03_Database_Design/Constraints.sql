-- ============================================
-- Olist End-to-End Data Analytics
-- Constraints Script
-- ============================================

-- PRIMARY KEYS

ALTER TABLE customers
ADD CONSTRAINT pk_customers PRIMARY KEY (customer_id);

ALTER TABLE sellers
ADD CONSTRAINT pk_sellers PRIMARY KEY (seller_id);

ALTER TABLE products
ADD CONSTRAINT pk_products PRIMARY KEY (product_id);

ALTER TABLE orders
ADD CONSTRAINT pk_orders PRIMARY KEY (order_id);

-- NOTE:
-- review_id is not unique in the Olist dataset.
-- Therefore, a composite primary key (review_id, order_id)
-- is used instead of review_id alone.

ALTER TABLE order_reviews
ADD CONSTRAINT pk_reviews
PRIMARY KEY (review_id, order_id);

-- COMPOSITE PRIMARY KEYS

ALTER TABLE order_items
ADD CONSTRAINT pk_order_items
PRIMARY KEY (order_id, order_item_id);

ALTER TABLE order_payments
ADD CONSTRAINT pk_order_payments
PRIMARY KEY (order_id, payment_sequential);