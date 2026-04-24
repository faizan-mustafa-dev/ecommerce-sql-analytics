-- Rank customers based on total spending
SELECT 
	c.customer_id,
    c.name,
    c.email,
    SUM(p.amount) AS total_spent,
    RANK() OVER(ORDER BY SUM(p.amount) DESC) AS customer_rank
FROM payments AS p
INNER JOIN orders AS o ON o.order_id = p.order_id
INNER JOIN customers AS c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name, c.email;

-- Cumulative revenue over time
SELECT 
    payment_date,
    SUM(amount) AS daily_revenue,
    SUM(SUM(amount)) OVER (ORDER BY payment_date) AS running_total
FROM payments
GROUP BY payment_date
ORDER BY payment_date;

-- Orders that are above average order value
SELECT 
    o.order_id,
    SUM(p.amount) AS order_value
FROM orders o
JOIN payments p ON o.order_id = p.order_id
GROUP BY o.order_id
HAVING SUM(p.amount) > (
    SELECT AVG(amount) FROM payments
);











