CREATE DATABASE ShopManager;

USE ShopManager;
-- Tạo bảng
CREATE TABLE Categories (
	category_id INT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE Products (
	product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);
-- Thêm dữ liệu
INSERT INTO Categories(category_id, category_name)
VALUES 
(1, 'Điện tử'),
(2, 'Thời trang');

INSERT INTO Products(product_id, product_name, price, stock, category_id)
VALUES 
(1, 'Iphone 15', 25000000, 10, 1),
(2, 'Samsung S23', 20000000 , 5, 1),
(3, 'Áo sơ mi nam', 500000 , 50, 2),
(4, 'Giày thể thao ', 1200000 , 20, 2);
-- Cập nhật giá tiền
UPDATE Products 
SET price = 26000000
WHERE product_name = 'Iphone 15';
-- Cập nhật số lượng kho
UPDATE Products
SET stock = stock + 10
WHERE category_id = 1;

-- Xóa product có id = 4
DELETE FROM Products
WHERE product_id = 4;
-- Xóa sản phẩm dưới 1000000
DELETE FROM Products
WHERE price < 1000000;
-- Truy vấn toàn bộ sản phẩm có trong bảng
SELECT * FROM Products;
-- Truy vấn những sản phẩm có số lượng > 15
SELECT * FROM Products
WHERE stock > 15
