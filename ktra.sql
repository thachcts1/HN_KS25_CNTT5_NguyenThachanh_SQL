-- tạo DB
CREATE DATABASE ShopManager;
USE ShopManager;
-- tạo bảng
CREATE TABLE Categories (
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE Products(
	product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK(price >= 0),
    stock INT CHECK(stock >= 0),
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id) -- tạo khóa ngoài ràng buộc vs Categories
);
-- chèn dl
INSERT INTO Categories(category_id, category_name) -- add vào bảng
VALUE(1, 'Điện tử'),
	(2, 'Thời trang');

INSERT INTO Products(product_id, product_name, price, stock, category_id) -- add sản phẩm
VALUES(1, 'iPhone 15', 25000000, 10, 1),
	  (2, 'Samsung S23', 20000000, 5, 1),
      (3, 'Áo sơ mi nam', 500000, 50, 2 ),
      (4, 'Giày thể thao', 1200000, 20, 2);
      

UPDATE Products
SET price = 26000000 WHERE product_id = 1; -- cập nhật giá sản phẩm

UPDATE Products
SET stock = stock + 10 WHERE Category_id = 1; -- tăng số lượng tồn kho cho lên 10 cuar mục điện tửa


DELETE FROM Products
WHERE product_id = 4; -- xóa sản phẩn có product_id 4

DELETE FROM Products
WHERE price <  1000000 AND product_id > 0; -- xóa sản phẩm giá nhỏ hơn  1,000,000

SELECT * FROM Products
WHERE stock = stock < 15
