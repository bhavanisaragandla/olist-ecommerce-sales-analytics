CREATE DATABASE olist_db;
USE olist_db;
show databases;
show tables;

-- 1. View all records
SELECT * FROM cleaned_olist;
select*from olist_db;

-- 2. Count total orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM cleaned_olist;

-- 3. Count total customers
SELECT COUNT(DISTINCT customer_unique_id) AS total_customers
FROM cleaned_olist;

-- 4. Calculate total revenue
SELECT SUM(payment_value) AS total_revenue
FROM cleaned_olist;

-- 5. Calculate average order value
SELECT AVG(payment_value) AS average_order_value
FROM cleaned_olist;

-- 6. Top 10 product categories by revenue
SELECT product_category_name,
       SUM(payment_value) AS revenue
FROM cleaned_olist
GROUP BY product_category_name
ORDER BY revenue DESC
LIMIT 10;

-- 7. Top 10 states by revenue
SELECT customer_state,
       SUM(payment_value) AS revenue
FROM cleaned_olist
GROUP BY customer_state
ORDER BY revenue DESC
LIMIT 10;

-- 8. Payment method distribution
SELECT payment_type,
       COUNT(*) AS total_transactions
FROM cleaned_olist
GROUP BY payment_type
ORDER BY total_transactions DESC;

-- 9. Order status distribution
SELECT order_status,
       COUNT(*) AS total_orders
FROM cleaned_olist
GROUP BY order_status
ORDER BY total_orders DESC;

-- 10. Top 10 customers by spending
SELECT customer_unique_id,
       SUM(payment_value) AS total_spent
FROM cleaned_olist
GROUP BY customer_unique_id
ORDER BY total_spent DESC
LIMIT 10;

-- 11. Top 10 most expensive products sold
SELECT product_id, MAX(price) AS highest_price
FROM cleaned_olist
GROUP BY product_id
ORDER BY highest_price DESC
LIMIT 10;

-- 12. Average payment by payment type
SELECT payment_type,
       ROUND(AVG(payment_value),2) AS avg_payment
FROM cleaned_olist
GROUP BY payment_type
ORDER BY avg_payment DESC;

-- 13. Total revenue by order status
SELECT order_status,
       ROUND(SUM(payment_value),2) AS total_revenue
FROM cleaned_olist
GROUP BY order_status
ORDER BY total_revenue DESC;

-- 14. Number of orders in each state
SELECT customer_state,
       COUNT(DISTINCT order_id) AS total_orders
FROM cleaned_olist
GROUP BY customer_state
ORDER BY total_orders DESC;

-- 15. Average freight cost by state
SELECT customer_state,
       ROUND(AVG(freight_value),2) AS avg_freight
FROM cleaned_olist
GROUP BY customer_state
ORDER BY avg_freight DESC;

-- 16. Top 10 sellers by revenue
SELECT seller_id,
       ROUND(SUM(payment_value),2) AS revenue
FROM cleaned_olist
GROUP BY seller_id
ORDER BY revenue DESC
LIMIT 10;

-- 17. Top 10 product categories by number of orders
SELECT product_category_name,
       COUNT(order_id) AS total_orders
FROM cleaned_olist
GROUP BY product_category_name
ORDER BY total_orders DESC
LIMIT 10;

-- 18. Minimum, Maximum and Average payment
SELECT
MIN(payment_value) AS minimum_payment,
MAX(payment_value) AS maximum_payment,
ROUND(AVG(payment_value),2) AS average_payment
FROM cleaned_olist;

-- 19. Customers who spent more than 1000
SELECT customer_unique_id,
       ROUND(SUM(payment_value),2) AS total_spent
FROM cleaned_olist
GROUP BY customer_unique_id
HAVING total_spent > 1000
ORDER BY total_spent DESC;

-- 20. Top 10 highest freight charges
SELECT order_id,
       freight_value
FROM cleaned_olist
ORDER BY freight_value DESC
LIMIT 10;