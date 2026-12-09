INSERT INTO category (name) VALUES ('Laptops'), ('Books'), ('Empty category');
INSERT INTO product (category_id, name, price, stock) VALUES
 (1, 'ThinkPad X1', 6499.00, 5), (1, 'MacBook Air', 5299.00, 3),
 (2, 'Clean Code', 129.90, 40), (2, 'Designing Data-Intensive Applications', 189.00, 12);
INSERT INTO customer (email, name) VALUES ('anna@example.com','Anna'), ('jan@example.com','Jan');
INSERT INTO orders (customer_id, status) VALUES (1,'PAID'), (2,'PAID'), (2,'NEW');
INSERT INTO order_item VALUES (1,1,1,6499.00),(1,3,2,129.90),(2,4,1,189.00),(2,3,1,129.90),(3,2,1,5299.00);
