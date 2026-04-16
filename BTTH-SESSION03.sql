CREATE DATABASE quanly_cuahang;
USE quanly_cuahang;

CREATE TABLE products (
	product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    product_size ENUM("S", "M", "L", "XL") NOT NULL,
    product_price DECIMAL(10,2) NOT NULL 
);

INSERT INTO products(product_id, product_name, product_size, product_price)
VALUES 
(1, "Áo sơ mi trắng", "L", 250000),
(2, "Quần Jean xanh", "M", 450000),
(3, "Áo thun Basic", "XL", 150000),
(4, "Áo hoodie", "L", -200000);

SELECT * FROM products;

UPDATE products
SET 
	product_price = 400000
WHERE 
	product_id = 2;
    
UPDATE products
SET product_price = product_price*1.1; 

DELETE FROM products 
WHERE product_id = 3;

SELECT * FROM products;
SELECT product_name, product_size FROM products;
SELECT * FROM products
WHERE product_price > 300000;