CREATE DATABASE IF NOT EXISTS b1;
USE b1;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    city VARCHAR(255)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    status ENUM('pending', 'completed', 'cancelled'),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers (full_name, city) VALUES
('Nguyễn Văn A', 'Hà Nội'),
('Trần Thị B', 'TP.HCM'),
('Lê Văn C', 'Đà Nẵng'),
('Phạm Minh D', 'Hà Nội'),
('Hoàng Anh E', 'Cần Thơ');

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2024-01-01', 'completed'),
(1, '2024-01-02', 'pending'),
(2, '2024-01-03', 'completed'),
(3, '2024-01-04', 'cancelled'),
(4, '2024-01-05', 'completed');

SELECT orders.order_id, orders.order_date, orders.status, customers.full_name
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id;

SELECT customers.full_name, COUNT(orders.order_id) AS total_orders
FROM customers
LEFT JOIN orders ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, customers.full_name;

SELECT customers.full_name, COUNT(orders.order_id) AS total_orders
FROM customers
INNER JOIN orders ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, customers.full_name;