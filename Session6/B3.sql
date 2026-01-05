CREATE DATABASE IF NOT EXISTS b3;
USE b3;

DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    total_amount DECIMAL(10,2),
    order_date DATE,
    status ENUM('pending', 'completed', 'cancelled')
);

INSERT INTO orders (total_amount, order_date, status) VALUES
(5000000, '2024-01-01', 'completed'),
(6000000, '2024-01-01', 'completed'),
(2000000, '2024-01-02', 'completed'),
(15000000, '2024-01-03', 'completed'),
(3000000, '2024-01-03', 'completed'),
(8000000, '2024-01-04', 'completed');

SELECT order_date, SUM(total_amount) AS daily_revenue
FROM orders
GROUP BY order_date;

SELECT order_date, COUNT(order_id) AS order_count
FROM orders
GROUP BY order_date;

SELECT order_date, SUM(total_amount) AS daily_revenue
FROM orders
GROUP BY order_date
HAVING daily_revenue > 10000000;