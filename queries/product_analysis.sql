-- Top selling products based on quantity sold
SELECT 
	p.product_id,
    p.product_name,
    SUM(oi.quantity) AS quantity_sold
FROM order_items AS oi
INNER JOIN products AS p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY quantity_sold DESC
LIMIT 5;

-- Products with lowest sales
SELECT 
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS total_quantity
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity ASC
LIMIT 5;

-- Category-wise revenue analysis
SELECT 
	c.category_id,
    c.category_name,
    SUM(oi.quantity * oi.price) AS total_revenue
FROM order_items AS oi
INNER JOIN products AS p ON oi.product_id = p.product_id
INNER JOIN categories AS c ON p.category_id = c.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_revenue DESC;

-- Combined product performance view
SELECT
	p.product_name,
    c.category_name,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * oi.price) AS total_revenue
FROM categories AS c
INNER JOIN products AS p ON c.category_id = p.category_id
INNER JOIN order_items AS oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, c.category_name
ORDER BY total_revenue DESC;