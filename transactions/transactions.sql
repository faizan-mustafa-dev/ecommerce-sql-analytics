-- turn off autocommit so changes are not saved automatically
SET AUTOCOMMIT = 0;


-- 1. normal insert (if everything is fine we will save it)
INSERT INTO orders (customer_id, order_date, status)
VALUES (1, '2024-03-01', 'Pending');

INSERT INTO order_items (order_id, product_id, quantity, price)
VALUES (1, 1, 1, 180000);

INSERT INTO payments (order_id, payment_date, payment_method, amount)
VALUES (1, '2024-03-01', 'Card', 180000);

-- save changes permanently
COMMIT;

-- 2. mistake example (we will undo this)

INSERT INTO orders (customer_id, order_date, status)
VALUES (2, '2024-03-02', 'Pending');

INSERT INTO order_items (order_id, product_id, quantity, price)
VALUES (2, 2, 1, 120000);


-- assume we did something wrong here
-- so we undo everything after last commit

ROLLBACK;

-- 3. delete example 
DELETE FROM orders
WHERE order_id = 1;

-- if delete was mistake we can undo before commit
-- rollback;

-- if everything is fine then save it
-- commit;