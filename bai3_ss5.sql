CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    total_amount DECIMAL(10,2),
    order_date DATE,
    status ENUM('pending', 'completed', 'cancelled')
);

INSERT INTO orders (order_id, customer_id, total_amount, order_date, status) VALUES
(1, 101, 3000000, '2024-12-01', 'completed'),
(2, 102, 8000000, '2024-12-05', 'completed'),
(3, 103, 1200000, '2024-12-10', 'pending'),
(4, 104, 6000000, '2024-12-12', 'completed'),
(5, 105, 4500000, '2024-12-15', 'cancelled'),
(6, 106, 9500000, '2024-12-18', 'completed'),
(7, 107, 2000000, '2024-12-20', 'pending');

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
