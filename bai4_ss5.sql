CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    price DECIMAL(10,2),
    stock INT,
    sold_quantity INT,
    status ENUM('active', 'inactive')
);

INSERT INTO products (product_id, product_name, price, stock, sold_quantity, status) VALUES
(1, 'Laptop Dell', 15000000, 10, 120, 'active'),
(2, 'Chuột Logitech', 500000, 50, 300, 'active'),
(3, 'Bàn phím cơ', 1200000, 20, 250, 'active'),
(4, 'Tai nghe Bluetooth', 800000, 30, 180, 'active'),
(5, 'Màn hình LG', 3000000, 5, 90, 'active'),
(6, 'USB 32GB', 300000, 100, 400, 'active'),
(7, 'Ổ cứng SSD', 2000000, 15, 160, 'active'),
(8, 'Webcam', 900000, 25, 140, 'active'),
(9, 'Loa Bluetooth', 1800000, 18, 210, 'active'),
(10, 'Router Wifi', 1300000, 12, 170, 'active'),
(11, 'Chuột không dây', 600000, 40, 155, 'active'),
(12, 'Balo laptop', 700000, 22, 145, 'active');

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
