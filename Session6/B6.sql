CREATE DATABASE IF NOT EXISTS b6;
USE b6;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2)
);

CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO products (product_name, price) VALUES
('iPhone 15', 22000000),
('Samsung S23', 18000000),
('AirPods Pro', 5000000),
('MacBook Air', 25000000),
('iPad Pro', 20000000),
('Chuột Magic', 2000000);

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 5), (2, 1, 6),
(3, 2, 10), (4, 2, 2),
(5, 3, 20), (6, 3, 5),
(7, 4, 12),
(8, 5, 15),
(9, 6, 8), (10, 6, 1);

SELECT 
    p.product_name, 
    SUM(oi.quantity) AS total_sold_quantity, 
    SUM(oi.quantity * p.price) AS total_revenue, 
    AVG(p.price) AS average_selling_price
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
HAVING total_sold_quantity >= 10
ORDER BY total_revenue DESC
LIMIT 5;