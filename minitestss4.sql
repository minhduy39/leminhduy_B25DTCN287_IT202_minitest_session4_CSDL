CREATE DATABASE ShopManager;
USE ShopManager;

CREATE TABLE Categories(
	category_id int primary key,
    category_name varchar(50) not null
);

CREATE TABLE Products(
	product_id int auto_increment,
    product_name varchar(100),
    price decimal(10,2),
    stock int,
    category_id int,
    
    primary key(product_id),
    foreign key(category_id) references Categories(category_id)
);

INSERT INTO Categories
VALUES ( 1, 'Điện tử'),
		(2, 'Thời trang');

INSERT INTO Products
VALUES ( 1, 'iPhone 15', 25000000, 10, 1),
		(2, 'Samsung S23', 20000000, 5, 1),
        (3, 'Áo sơ mi nam', 500000, 50, 2),
        (4, 'Giày thể thao', 1200000, 20, 2);
        
UPDATE Products
SET Price = 26000000
WHERE product_name = 'iPhone 15' ;

UPDATE Products
SET stock = stock + 10
WHERE category_id = 1;

DELETE FROM Products
WHERE product_id = 4;

DELETE FROM Products
where price < 1000000;

SELECT * FROM products;

SELECT product_id, product_name, price, stock, category_id
FROM Products
WHERE stock > 15;

SELECT product_id, product_name, price, stock, category_id
FROM Products
WHERE price > 1000000 AND price < 25000000;

SELECT product_id, product_name, price, stock, category_id
FROM Products
WHERE product_name != 'iPhone 15' AND stock > 0;

SELECT product_id, product_name, price, stock, category_id
FROM Products
WHERE category_id != 1 AND price > 500000;
	
    
    