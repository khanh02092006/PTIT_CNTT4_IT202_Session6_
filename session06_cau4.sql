DROP DATABASE IF EXISTS cau3;
CREATE DATABASE cau3;
USE cau3;
CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  total_amount DECIMAL(10,2),
  order_date DATE,
  status ENUM('pending','completed','cancelled')
);
INSERT INTO orders VALUES
(101, 1, 3000000, '2025-12-20', 'completed'),
(102, 2, 8000000, '2025-12-22', 'pending'),
(103, 3, 12000000, '2025-12-25', 'completed'),
(104, 4, 4500000, '2026-01-01', 'cancelled'),
(105, 5, 6000000, '2026-01-03', 'completed'),
(106, 1, 9000000, '2026-01-05', 'completed');
SELECT *
FROM orders
WHERE status = 'completed';
SELECT *
FROM orders
WHERE total_amount > 5000000;
SELECT *
FROM orders
ORDER BY order_date DESC
LIMIT 5;
SELECT *
FROM orders
WHERE status = 'completed'
ORDER BY total_amount DESC;
SELECT *
FROM products
ORDER BY sold_quantity DESC
LIMIT 10;
SELECT *
FROM products
ORDER BY sold_quantity DESC
LIMIT 5 OFFSET 10;
SELECT *
FROM products
WHERE price < 2000000
ORDER BY sold_quantity DESC;
