/*
Name: Arju Rahangdale
Roll Number: RU-25-10012
Unit Number: Unit 4
Question Number: Q4.2
Practical Title: Normalization Case Study: 1NF to BCNF
*/
DROP SCHEMA IF EXISTS u4_q4_2 CASCADE;
CREATE SCHEMA u4_q4_2;
SET search_path TO u4_q4_2;

CREATE TABLE customers (customer_id INT PRIMARY KEY, customer_name VARCHAR(100) NOT NULL, customer_city VARCHAR(80) NOT NULL);
CREATE TABLE products (product_id INT PRIMARY KEY, product_name VARCHAR(120) NOT NULL, unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0));
CREATE TABLE orders (order_id INT PRIMARY KEY, order_date DATE NOT NULL, customer_id INT NOT NULL REFERENCES customers(customer_id));
CREATE TABLE order_items (order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE, product_id INT NOT NULL REFERENCES products(product_id), quantity INT NOT NULL CHECK (quantity > 0), PRIMARY KEY (order_id, product_id));

INSERT INTO customers VALUES (101, 'Arju Rahangdale', 'Bhilai');
INSERT INTO products VALUES (501, 'Mechanical Keyboard', 3499.00);
INSERT INTO orders VALUES (9001, '2026-12-20', 101);
INSERT INTO order_items VALUES (9001, 501, 1);
SELECT * FROM order_items;
