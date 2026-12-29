-- E-Commerce Sales & Customer Behaviour Analysis
-- Load cleaned_order_items.csv into a table named cleaned_order_items.

-- 1. Total sales, orders and customers
SELECT ROUND(SUM(item_total), 2) AS total_item_sales,
       COUNT(DISTINCT order_id) AS total_orders,
       COUNT(DISTINCT customer_id) AS unique_customers
FROM cleaned_order_items
WHERE order_status <> 'canceled';

-- 2. Revenue by product category
SELECT product_category, ROUND(SUM(item_total), 2) AS revenue
FROM cleaned_order_items
WHERE order_status <> 'canceled'
GROUP BY product_category
ORDER BY revenue DESC;

-- 3. Monthly sales trend
SELECT order_month, ROUND(SUM(item_total), 2) AS revenue
FROM cleaned_order_items
WHERE order_status <> 'canceled'
GROUP BY order_month
ORDER BY order_month;

-- 4. Top 10 products by item sales
SELECT product_id, product_name, ROUND(SUM(item_total), 2) AS revenue
FROM cleaned_order_items
WHERE order_status <> 'canceled'
GROUP BY product_id, product_name
ORDER BY revenue DESC
LIMIT 10;

-- 5. Revenue by state
SELECT customer_state, ROUND(SUM(item_total), 2) AS revenue
FROM cleaned_order_items
WHERE order_status <> 'canceled'
GROUP BY customer_state
ORDER BY revenue DESC;

-- 6. Average delivery time for delivered orders
SELECT ROUND(AVG(delivery_days), 2) AS avg_delivery_days
FROM cleaned_order_items
WHERE order_status = 'delivered' AND delivery_days IS NOT NULL;

-- 7. Review score distribution
SELECT review_score, COUNT(DISTINCT order_id) AS orders
FROM cleaned_order_items
GROUP BY review_score
ORDER BY review_score;

-- 8. Payment method usage
SELECT payment_type, COUNT(DISTINCT order_id) AS orders
FROM cleaned_order_items
GROUP BY payment_type
ORDER BY orders DESC;
