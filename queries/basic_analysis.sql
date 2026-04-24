-- Total number of customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- Total number of orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- Total revenue from payments
SELECT SUM(amount) AS total_revenue
FROM payments;

-- Average revenue per order
SELECT AVG(amount) AS avg_order_value
FROM payments;

-- Latest 5 orders
SELECT * FROM orders
ORDER BY order_date DESC
LIMIT 5;

-- Order distribution by status
SELECT status, COUNT(*) 
AS total_orders FROM orders 
GROUP BY status;

-- Revenue breakdown by payment method
SELECT payment_method, SUM(amount)
AS total_revenue FROM payments
GROUP BY payment_method;