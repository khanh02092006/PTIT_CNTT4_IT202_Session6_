DROP DATABASE IF EXISTS cau2;
CREATE DATABASE cau2;
USE cau2;
CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  full_name VARCHAR(255),
  email VARCHAR(255),
  city VARCHAR(255),
  status ENUM('active','inactive')
);
INSERT INTO customers VALUES
(1, 'Nguyễn Văn An', 'an@gmail.com', 'Hà Nội', 'active'),
(2, 'Trần Thị Bích', 'bich@gmail.com', 'TP.HCM', 'active'),
(3, 'Lê Quốc Hưng', 'hung@gmail.com', 'Đà Nẵng', 'inactive'),
(4, 'Phạm Minh Khang', 'khang@gmail.com', 'Hà Nội', 'active'),
(5, 'Đinh Quốc Khánh', 'khanh@gmail.com', 'TP.HCM', 'inactive');
SELECT *
FROM customers;
SELECT *
FROM customers
WHERE city = 'TP.HCM';
SELECT *
FROM customers
WHERE status = 'active'
  AND city = 'Hà Nội';
SELECT *
FROM customers
ORDER BY full_name ASC;
