-- Shows customers ranked by total spending
CREATE VIEW top_customers_view AS
SELECT 
    c.customer_id,
    c.name,
    c.email,
    SUM(p.amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN payments p ON o.order_id = p.order_id
GROUP BY c.customer_id, c.name, c.email;

-- Revenue trend by month
CREATE VIEW monthly_revenue_view AS
SELECT 
    DATE_FORMAT(payment_date, '%Y-%m') AS month,
    SUM(amount) AS total_revenue
FROM payments
GROUP BY DATE_FORMAT(payment_date, '%Y-%m');

-- Product + category + sales performance
CREATE VIEW product_performance_view AS
SELECT 
    p.product_id,
    p.product_name,
    c.category_name,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * oi.price) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY p.product_id, p.product_name, c.category_name;