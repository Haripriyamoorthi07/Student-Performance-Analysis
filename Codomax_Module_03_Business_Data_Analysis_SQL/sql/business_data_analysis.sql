-- Codomax Internship | Module 03
-- Project: Week 3 - Business Data Analysis Using SQL
-- Database: MySQL 8.0+
-- Dataset: Sample retail sales data (fictional)

CREATE DATABASE IF NOT EXISTS codomax_business_analysis;
USE codomax_business_analysis;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(60),
    region VARCHAR(30)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    unit_price DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    CONSTRAINT fk_items_order
        FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_items_product
        FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Import sample data by running the INSERT statements below.
INSERT INTO customers VALUES
(1,'Aarav Traders','Chennai','South'),
(2,'Bright Mart','Coimbatore','South'),
(3,'City Needs','Bengaluru','South'),
(4,'Daily Basket','Hyderabad','South'),
(5,'Evergreen Stores','Mumbai','West'),
(6,'Fresh Corner','Pune','West'),
(7,'Global Supplies','Delhi','North'),
(8,'Happy Homes','Jaipur','North');

INSERT INTO products VALUES
(101,'Laptop Stand','Accessories',850.00),
(102,'Wireless Mouse','Accessories',650.00),
(103,'Notebook Pack','Stationery',180.00),
(104,'Office Chair','Furniture',5200.00),
(105,'Desk Lamp','Furniture',1250.00),
(106,'USB Hub','Accessories',950.00);

INSERT INTO orders VALUES
(1001,1,'2026-01-05','Delivered'),
(1002,2,'2026-01-08','Delivered'),
(1003,3,'2026-01-12','Delivered'),
(1004,1,'2026-02-02','Delivered'),
(1005,4,'2026-02-11','Pending'),
(1006,5,'2026-02-18','Delivered'),
(1007,6,'2026-03-03','Delivered'),
(1008,7,'2026-03-10','Cancelled'),
(1009,2,'2026-03-16','Delivered'),
(1010,8,'2026-03-22','Delivered'),
(1011,3,'2026-04-04','Delivered'),
(1012,5,'2026-04-15','Pending');

INSERT INTO order_items VALUES
(1,1001,101,2),(2,1001,102,1),
(3,1002,103,10),(4,1002,106,2),
(5,1003,104,1),(6,1003,105,2),
(7,1004,102,3),(8,1004,106,1),
(9,1005,104,1),(10,1005,103,5),
(11,1006,101,3),(12,1006,105,1),
(13,1007,104,2),(14,1007,102,2),
(15,1008,106,4),(16,1009,103,15),
(17,1009,102,2),(18,1010,105,3),
(19,1011,101,1),(20,1011,106,3),
(21,1012,104,1),(22,1012,105,2);

-- 1. View all customers.
SELECT * FROM customers;

-- 2. Filter delivered orders (WHERE).
SELECT order_id, customer_id, order_date
FROM orders
WHERE status = 'Delivered';

-- 3. Sort products from highest to lowest price (ORDER BY).
SELECT product_name, category, unit_price
FROM products
ORDER BY unit_price DESC;

-- 4. Count orders by status (GROUP BY).
SELECT status, COUNT(*) AS total_orders
FROM orders
GROUP BY status
ORDER BY total_orders DESC;

-- 5. Calculate total quantity sold for each product.
SELECT p.product_name, SUM(oi.quantity) AS units_sold
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
JOIN orders o ON o.order_id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC;

-- 6. Sales by product category (aggregate functions + JOIN).
SELECT p.category,
       SUM(oi.quantity) AS units_sold,
       ROUND(SUM(oi.quantity * p.unit_price), 2) AS sales_amount
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
JOIN orders o ON o.order_id = oi.order_id
WHERE o.status = 'Delivered'
GROUP BY p.category
ORDER BY sales_amount DESC;

-- 7. Customer-wise delivered order value.
SELECT c.customer_name, c.city,
       COUNT(DISTINCT o.order_id) AS delivered_orders,
       ROUND(SUM(oi.quantity * p.unit_price), 2) AS total_spend
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
JOIN products p ON p.product_id = oi.product_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_spend DESC;

-- 8. Monthly sales trend.
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
       ROUND(SUM(oi.quantity * p.unit_price), 2) AS monthly_sales
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
JOIN products p ON p.product_id = oi.product_id
WHERE o.status = 'Delivered'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;

-- 9. Find customers with more than one delivered order (HAVING).
SELECT c.customer_name, COUNT(*) AS delivered_order_count
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(*) > 1
ORDER BY delivered_order_count DESC;

-- 10. Overall business KPIs.
SELECT
    COUNT(DISTINCT o.order_id) AS delivered_orders,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * p.unit_price), 2) AS total_revenue,
    ROUND(AVG(oi.quantity * p.unit_price), 2) AS average_line_value
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
JOIN products p ON p.product_id = oi.product_id
WHERE o.status = 'Delivered';
