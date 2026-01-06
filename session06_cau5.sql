DROP DATABASE IF EXISTS cau4;
CREATE DATABASE cau4;
USE cau4;

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  total_amount DECIMAL(10,2),
  order_date DATE,
  status ENUM('pending','completed','cancelled')
);

-- Dữ liệu mẫu: đủ nhiều đơn để trang 1/2/3 đều có kết quả
INSERT INTO orders VALUES
(101, 1, 3000000, '2025-12-20', 'completed'),
(102, 2, 8000000, '2025-12-22', 'pending'),
(103, 3, 12000000,'2025-12-25', 'completed'),
(104, 4, 4500000, '2026-01-01', 'cancelled'),
(105, 5, 6000000, '2026-01-03', 'completed'),
(106, 1, 9000000, '2026-01-05', 'completed'),

-- Thêm để đủ trang 2
(107, 2, 1500000, '2026-01-06', 'pending'),
(108, 3, 2200000, '2026-01-07', 'completed'),
(109, 4, 7100000, '2026-01-08', 'completed'),
(110, 5, 500000,  '2026-01-09', 'pending'),
(111, 1, 9900000, '2026-01-10', 'completed'),

-- Thêm để đủ trang 3
(112, 2, 3300000, '2026-01-11', 'completed'),
(113, 3, 1200000, '2026-01-12', 'pending'),
(114, 4, 8700000, '2026-01-13', 'completed'),
(115, 5, 4100000, '2026-01-14', 'pending'),
(116, 1, 2600000, '2026-01-15', 'completed');


SELECT *
FROM orders
WHERE status <> 'cancelled'
ORDER BY order_date DESC, order_id DESC
LIMIT 5 OFFSET 0;


SELECT *
FROM orders
WHERE status <> 'cancelled'
ORDER BY order_date DESC, order_id DESC
LIMIT 5 OFFSET 5;


SELECT *
FROM orders
WHERE status <> 'cancelled'
ORDER BY order_date DESC, order_id DESC
LIMIT 5 OFFSET 10;
