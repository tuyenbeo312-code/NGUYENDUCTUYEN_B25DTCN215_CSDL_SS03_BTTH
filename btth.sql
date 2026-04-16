CREATE DATABASE BTTH_SS3;
USE BTTH_SS3;
-- Tạo bảng
CREATE TABLE products (
	id VARCHAR(5) PRIMARY KEY,
    `name` VARCHAR(50) NOT NULL,
	size VARCHAR(5) ,
    price DECIMAL(10, 2) 
);
-- insert dữ liệu vào bảng
INSERT INTO products(id, `name`, size, price)
VALUES 
('P01', 'Áo sơ mi trắng',' L', 250000),
('P02', 'Quần Jean xanh', 'M', 450000),
('P03', 'Áo thun Basic', 'XL', 150000),
('P04', 'Áo hoodie', '', -200000);

-- update dữ liệu id P02
UPDATE products
SET price = 400000
WHERE id = 'P02';

-- Tăng giá toàn bộ sản phẩm lên 10%
UPDATE products
SET price = price * 1.1
WHERE id  <> 'P02';

-- Xóa sản phẩm
DELETE FROM products
WHERE id = 'P03';

-- Xem toàn bộ sản phẩm
SELECT * FROM products;

-- In nhãn sản phẩm
SELECT `name`, size FROM products;

-- Tìm sản phẩm giá hơn 300000
SELECT * FROM products
WHERE price > 300000


    