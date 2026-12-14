CREATE DATABASE ecommerce_db;

USE ecommerce_db;

USE ecommerce_db;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


USE ecommerce_db;

INSERT INTO customers (customer_name, city, email) VALUES
('Rahul Sharma', 'Delhi', 'rahul@gmail.com'),
('Amit Verma', 'Meerut', 'amit@gmail.com'),
('Priya Singh', 'Lucknow', 'priya@gmail.com'),
('Neha Gupta', 'Gorakhpur', 'neha@gmail.com'),
('Rohit Kumar', 'Noida', 'rohit@gmail.com');

INSERT INTO products (product_name, category, price) VALUES
('Laptop', 'Electronics', 55000),
('Mobile', 'Electronics', 20000),
('Headphones', 'Accessories', 1500),
('Keyboard', 'Accessories', 1200),
('Shoes', 'Fashion', 2500),
('Watch', 'Fashion', 3000);

USE ecommerce_db;

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2026-12-01'),
(2, '2026-12-02'),
(3, '2026-12-03'),
(1, '2026-12-05'),
(4, '2026-12-07'),
(5, '2026-12-08');

USE ecommerce_db;

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 3, 2),
(2, 2, 1),
(2, 4, 2),
(3, 5, 1),
(3, 6, 1),
(4, 2, 2),
(4, 3, 1),
(5, 1, 1),
(5, 4, 1),
(6, 6, 2),
(6, 5, 1);

USE ecommerce_db;

SELECT * FROM customers;


SELECT * FROM products;


SELECT *
FROM customers
WHERE city = 'Delhi';

SELECT *
FROM products
ORDER BY price DESC;

SELECT *
FROM products
WHERE price > 2000;



SELECT category, AVG(price) AS average_price
FROM products
GROUP BY category;

SELECT SUM(price) AS total_product_value
FROM products;

SELECT
    customers.customer_name,
    orders.order_id,
    orders.order_date
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;

SELECT
    c.customer_name,
    o.order_id,
    p.product_name,
    p.category,
    p.price,
    oi.quantity,
    (p.price * oi.quantity) AS total_amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id;
    
SELECT
    c.customer_name,
    o.order_id,
    o.order_date
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

SELECT
    c.customer_name,
    o.order_id,
    o.order_date
FROM customers c
RIGHT JOIN orders o
ON c.customer_id = o.customer_id;

SELECT *
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

SELECT
    category,
    AVG(price) AS average_price
FROM products
GROUP BY category
HAVING AVG(price) > 5000;

SELECT * FROM sales_analysis;

CREATE INDEX idx_customer_city
ON customers(city);

SHOW INDEX FROM customers;


USE ecommerce_db;

SHOW TABLES;