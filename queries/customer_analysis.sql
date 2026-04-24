-- Top customers based on total spending
SELECT 
	o.customer_id,
    c.name,
    SUM(p.amount) AS total_spent
FROM payments p
INNER JOIN orders o ON p.order_id = o.order_id
INNER JOIN customers c ON o.customer_id = c.customer_id
GROUP BY o.customer_id, c.name
ORDER BY total_spent DESC
LIMIT 5;

-- Customers who never placed an order
SELECT
	c.customer_id,
    c.name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Customers who placed more than 1 order
SELECT 
    c.customer_id,
    c.name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC;

-- Customers who ordered only once
SELECT
	c.customer_id,
    c.name,
    COUNT(o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
HAVING COUNT(o.order_id) = 1;

-- Categorize customers by spending behavior
SELECT
	o.customer_id,
    c.name,
    SUM(p.amount) AS total_spent,
    CASE
		WHEN SUM(p.amount) > 100000 THEN 'High Value'
        WHEN SUM(p.amount) BETWEEN 50000 AND 100000 THEN 'Medium Value'
        ELSE 'Low Value'
	END AS customer_segment
FROM payments p
INNER JOIN orders o ON p.order_id = o.order_id
INNER JOIN customers c ON o.customer_id = c.customer_id
GROUP BY o.customer_id, c.name;






