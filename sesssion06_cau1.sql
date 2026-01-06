DROP DATABASE IF EXISTS cau1;
CREATE DATABASE cau1;
USE cau1;

CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  full_name VARCHAR(255),
  city VARCHAR(255)
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  order_date DATE,
  status ENUM('pending','completed','cancelled'),
  -- Cột customer_id trong bảng orders phải tồn tại trong cột customer_id của bảng customers.
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)  
);

INSERT INTO customers VALUES
(1, 'Nguyễn Văn An', 'Hà Nội'),
(2, 'Trần Thị Bích', 'TP.HCM'),
(3, 'Lê Quốc Hưng', 'Đà Nẵng'),
(4, 'Phạm Minh Khang', 'Cần Thơ'),
(5, 'Đinh Quốc Khánh', 'Hà Nội');
select * from customers;
INSERT INTO orders VALUES
(101, 1, '2025-12-20', 'completed'),
(102, 1, '2025-12-25', 'pending'),
(103, 2, '2025-12-22', 'cancelled'),
(104, 3, '2026-01-01', 'completed'),
(105, 5, '2026-01-03', 'pending');
select * from orders;
-- Danh sách đơn hàng kèm tên khách hàng
select o.order_id, o.order_date, o.status, c.full_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;
-- mỗi khách hàng đặt bao nhiêu đơn hàng 
select c.full_name ,count(o.order_id)AS total_orders
FROM customers c -- Lấy dữ liệu bắt đầu từ bảng customers
-- giữ tất cả khách 
LEFT JOIN orders o ON c.customer_id = o.customer_id
-- gộp 
GROUP BY c.full_name;


SELECT c.full_name, COUNT(o.order_id) AS total_orderss
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.full_name;

