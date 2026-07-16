/*Question 1
What is the Total Revenue?*/
SELECT
    ROUND(SUM(price),2) AS total_revenue
FROM order_items;

/*Business Insight

This KPI represents the total product revenue generated through all completed transactions (excluding freight).

Question 2
Total Freight Collected*/
SELECT
    ROUND(SUM(freight_value),2) AS total_freight
FROM order_items;
Question 3
Average Order Value
SELECT
    ROUND(AVG(price),2) AS average_order_value
FROM order_items;

/*Interview tip: Mention that this calculates the average item price. A true Average Order Value (AOV) should be calculated at the order level by summing item prices per order and then averaging those totals. We'll implement that improved version later.

Question 4
Total Orders*/
SELECT
COUNT(*) AS total_orders
FROM orders;

/*
Question 5
Monthly Sales Trend*/
SELECT

DATE_TRUNC('month', o.order_purchase_timestamp) AS month,

ROUND(SUM(oi.price),2) AS revenue

FROM orders o

JOIN order_items oi
ON o.order_id = oi.order_id

GROUP BY month

ORDER BY month;

--This query will later become the line chart in Power BI.

--Question 6
--Top 10 States by Revenue
SELECT

c.customer_state,

ROUND(SUM(oi.price),2) AS revenue

FROM customers c

JOIN orders o
ON c.customer_id = o.customer_id

JOIN order_items oi
ON o.order_id = oi.order_id

GROUP BY c.customer_state

ORDER BY revenue DESC

LIMIT 10;

/*
Question 7
Top 10 Cities by Revenue*/
SELECT

c.customer_city,

ROUND(SUM(oi.price),2) AS revenue

FROM customers c

JOIN orders o
ON c.customer_id = o.customer_id

JOIN order_items oi
ON o.order_id = oi.order_id

GROUP BY c.customer_city

ORDER BY revenue DESC

LIMIT 10;