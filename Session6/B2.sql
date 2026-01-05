CREATE DATABASE IF NOT EXISTS b2;
USE b2;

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
    total_amount DECIMAL(10,2),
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

INSERT INTO orders (customer_id, total_amount, order_date, status) VALUES
(1, 500000.00, '2024-01-01', 'completed'),
(1, 1200000.00, '2024-01-02', 'pending'),
(2, 2500000.00, '2024-01-03', 'completed'),
(3, 800000.00, '2024-01-04', 'cancelled'),
(4, 3000000.00, '2024-01-05', 'completed'),
(2, 450000.00, '2024-01-06', 'completed'),
(5, 1500000.00, '2024-01-07', 'completed');

SELECT customers.full_name, SUM(orders.total_amount) AS total_spent
FROM customers
JOIN orders ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, customers.full_name;

SELECT customers.full_name, MAX(orders.total_amount) AS max_order_value
FROM customers
JOIN orders ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, customers.full_name;

SELECT customers.full_name, SUM(orders.total_amount) AS total_spent
FROM customers
JOIN orders ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, customers.full_name
ORDER BY total_spent DESC;