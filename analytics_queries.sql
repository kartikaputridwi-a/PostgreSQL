-- Total Orders
SELECT COUNT(*) AS total_orders
FROM orders;
-- Total Revenue
SELECT SUM(total_amount) AS total_revenue
FROM orders
WHERE status = 'Delivered';
-- Top Restaurants
SELECT
    r.restaurant_name,
    COUNT(o.order_id) AS total_orders
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name
ORDER BY total_orders DESC;
-- Highest spending cust
SELECT
    c.name,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.status = 'Delivered'
GROUP BY c.name
ORDER BY total_spent DESC
LIMIT 5;
-- Average delivery time
SELECT
    AVG(delivery_time_minutes) AS avg_delivery_time
FROM orders
WHERE status = 'Delivered';
-- peak ordering hours
SELECT
    EXTRACT(HOUR FROM order_time) AS hour,
    COUNT(*) AS total_orders
FROM orders
GROUP BY hour
ORDER BY total_orders DESC;
-- cancellation rate
SELECT
    EXTRACT(HOUR FROM order_time) AS hour,
    COUNT(*) AS total_orders
FROM orders
GROUP BY hour
ORDER BY total_orders DESC;
-- restaurant revenue ranking
SELECT
    r.restaurant_name,
    SUM(o.total_amount) AS revenue
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
WHERE o.status = 'Delivered'
GROUP BY r.restaurant_name
ORDER BY revenue DESC;