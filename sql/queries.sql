-- INNER JOIN: every product with its category name
SELECT p.id, p.name AS product, c.name AS category, p.price
FROM product p
JOIN category c ON c.id = p.category_id
ORDER BY c.name, p.name;

-- LEFT JOIN: all categories, also empty ones
SELECT c.name, COUNT(p.id) AS product_count
FROM category c
LEFT JOIN product p ON p.category_id = c.id
GROUP BY c.name;

-- Multi-table: order lines with customer and product
SELECT o.id, cu.email, pr.name, oi.quantity, oi.unit_price
FROM orders o
JOIN customer cu   ON cu.id = o.customer_id
JOIN order_item oi ON oi.order_id = o.id
JOIN product pr    ON pr.id = oi.product_id
WHERE o.status = 'PAID';

-- Revenue per category for paid orders
SELECT c.name                          AS category,
       COUNT(DISTINCT o.id)            AS orders,
       SUM(oi.quantity)                AS items_sold,
       SUM(oi.quantity * oi.unit_price) AS revenue
FROM order_item oi
JOIN orders   o ON o.id = oi.order_id
JOIN product  p ON p.id = oi.product_id
JOIN category c ON c.id = p.category_id
WHERE o.status = 'PAID'
GROUP BY c.name
HAVING SUM(oi.quantity * oi.unit_price) > 1000
ORDER BY revenue DESC;

-- Window function: rank products by price inside category
SELECT name, price,
       RANK() OVER (PARTITION BY category_id ORDER BY price DESC) AS rnk
FROM product;

EXPLAIN ANALYZE SELECT * FROM orders WHERE customer_id = 2;

-- Transaction with rollback (out of stock)
BEGIN;
INSERT INTO orders (customer_id) VALUES (1);
INSERT INTO order_item (order_id, product_id, quantity, unit_price)
SELECT currval(pg_get_serial_sequence('orders','id')), id, 99, price FROM product WHERE id = 2;
UPDATE product SET stock = stock - 99 WHERE id = 2 AND stock >= 99;   -- UPDATE 0 -> out of stock
ROLLBACK;
SELECT count(*) AS orders_after_rollback FROM orders;   -- still 3

-- Error case: foreign key violation
INSERT INTO order_item VALUES (1, 999, 1, 10.00);
