-- Monthly revenue trend
SELECT 
	DATE_FORMAT(payment_date, '%Y-%m') AS month,
    SUM(amount) AS total_revenue
FROM payments
GROUP BY month
ORDER BY month;

-- Daily revenue trend
SELECT
	DATE_FORMAT(payment_date, '%Y-%m-%d') AS day,
    SUM(amount) AS total_revenue
FROM payments
GROUP BY day
ORDER BY day;

-- Day with highest revenue
SELECT
	DATE_FORMAT(payment_date, '%Y-%m-%d') AS day,
    SUM(amount) AS total_revenue
FROM payments
GROUP BY day
ORDER BY total_revenue DESC
LIMIT 1;

-- Day with lowest revenue
SELECT
	DATE_FORMAT(payment_date, '%Y-%m-%d') AS day,
    SUM(amount) AS total_revenue
FROM payments
GROUP BY day
ORDER BY total_revenue ASC
LIMIT 1;

-- Number of orders per month
SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY month
ORDER BY month;