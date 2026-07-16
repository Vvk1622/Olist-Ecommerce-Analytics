# Database Design Notes

## Primary Key Design

During database design, primary keys were added to ensure entity integrity.

The following primary keys were created successfully:

- customers → customer_id
- sellers → seller_id
- products → product_id
- orders → order_id
- order_items → (order_id, order_item_id)
- order_payments → (order_id, payment_sequential)

## Issue Identified

While creating a primary key on the `order_reviews` table, PostgreSQL returned an error because the `review_id` column contained duplicate values.

This indicates that `review_id` is not unique in the original Olist dataset.

## Resolution

After validating the data, the primary key was redesigned as a composite key:

- (review_id, order_id)

This design uniquely identifies each review record while preserving the original dataset.

## Learning

This highlights the importance of validating real-world datasets before enforcing database constraints. Instead of assuming uniqueness, the data was analyzed and the schema was adjusted accordingly.