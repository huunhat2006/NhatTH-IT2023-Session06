CREATE DATABASE IF NOT EXISTS b5;
USE b5;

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
('Nguyễn Văn VIP', 'Hà Nội'),
('Trần Thị Thân Thiết', 'TP.HCM'),
('Lê Văn Thường', 'Đà Nẵng'),
('Phạm Minh Khách', 'Hà Nội'),
('Hoàng Anh Mới', 'Cần Thơ');

INSERT INTO orders (customer_id, total_amount, order_date, status) VALUES
(1, 5000000.00, '2024-01-01', 'completed'),
(1, 4000000.00, '2024-01-02', 'completed'),
(1, 3000000.00, '2024-01-03', 'completed'),
(2, 6000000.00, '2024-01-04', 'completed'),
(2, 5000000.00, '2024-01-05', 'completed'),
(2, 1000000.00, '2024-01-06', 'completed'),
(3, 2000000.00, '2024-01-07', 'completed'),
(3, 1500000.00, '2024-01-08', 'completed'),
(4, 12000000.00, '2024-01-09', 'completed');

SELECT 
    c.full_name, 
    COUNT(o.order_id) AS total_orders, 
    SUM(o.total_amount) AS total_spent, 
    AVG(o.total_amount) AS average_order_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
HAVING total_orders >= 3 AND total_spent > 10000000
ORDER BY total_spent DESC;