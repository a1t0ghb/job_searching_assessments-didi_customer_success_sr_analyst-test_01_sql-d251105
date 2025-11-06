DROP DATABASE IF EXISTS `db-assessments-didi-d251105`;
CREATE DATABASE `db-assessments-didi-d251105`;
USE `db-assessments-didi-d251105`;  #  Set database as DEFAULT.

-- Tables creation and dummy data insertion.

/*
  Question 1:
  'Find customers who made no purchase in the last 6 months but made at least one purchase in the 6 months prior to that.
  Tables: customers(customer_id), purchases(customer_id, purchase_date)'.
*/

-- Drop tables if they already exist.
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS purchases;

-- Create 'customers' table.
CREATE TABLE customers (
    customer_id INT PRIMARY KEY
    ,customer_name VARCHAR(100)
);

-- Create 'purchases' table.
CREATE TABLE purchases (
    purchase_id INT AUTO_INCREMENT PRIMARY KEY
    ,customer_id INT
    ,purchase_date DATE
    ,FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Dummy data insertion: 3 records (customers).
INSERT INTO customers (customer_id, customer_name) VALUES
(1, 'Alice')
,(2, 'Bob')
,(3, 'Charlie')
;

-- Dummy data insertion: 80 records (purchases).
INSERT INTO purchases (customer_id, purchase_date) VALUES
-- Exercise: customer 1 SHOULDN'T appear in report.
(1, DATE_SUB(CURDATE(), INTERVAL 18 DAY))
,(1, DATE_SUB(CURDATE(), INTERVAL 250 DAY))
-- Exercise: customer 2 SHOULD appear in report.
,(2, DATE_SUB(CURDATE(), INTERVAL 200 DAY))
,(2, DATE_SUB(CURDATE(), INTERVAL 250 DAY))
-- Exercise: customer 3 SHOULD appear in report.
,(3, DATE_SUB(CURDATE(), INTERVAL 190 DAY))
,(3, DATE_SUB(CURDATE(), INTERVAL 250 DAY))
;

/*
  Question 2:
  'Find the top 3 highest-selling dishes for each category. Table: sales(dish_id, sale_amount), products(dish_id, category)'.
*/

-- Drop tables if they already exist.
DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS products;

-- Create 'products' table.
CREATE TABLE products (
    dish_id INT PRIMARY KEY
    ,dish_name VARCHAR(100)
    ,category VARCHAR(50)
);

-- Create 'sales' table.
CREATE TABLE sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY
    ,dish_id INT
    ,sale_amount DECIMAL(10,2)
    ,FOREIGN KEY (dish_id) REFERENCES products(dish_id)
);

-- Dummy data insertion: 5 records (products).
INSERT INTO products (dish_id, dish_name, category) VALUES
(1, 'Dish 01', 'Cat 01')
,(2, 'Dish 02', 'Cat 01')
,(3, 'Dish 03', 'Cat 01')
,(4, 'Dish 04', 'Cat 01')
,(5, 'Dish 05', 'Cat 01')
,(6, 'Dish 06', 'Cat 02')
,(7, 'Dish 07', 'Cat 02')
,(8, 'Dish 08', 'Cat 02')
,(9, 'Dish 09', 'Cat 02')
,(10, 'Dish 10', 'Cat 03')
;

-- Dummy data insertion: 20 records (sales).
INSERT INTO sales (dish_id, sale_amount) VALUES
-- Dish 01 (Cat 01).
(1, 1.50), (1, 2.00)
-- Dish 02 (Cat 01).
,(2, 9.00)
-- Dish 03 (Cat 01).
,(3, 25.00), (3, 1.00)
-- Dish 04 (Cat 01).
,(4, 30.00), (4, 32.00)
-- Dish 05 (Cat 01).
,(5, 14.00)
-- Dish 06 (Cat 02).
,(6, 12.50)
-- Dish 07 (Cat 02).
,(7, 8.00)
-- Dish 08 (Cat 02).
,(8, 29.00), (8, 122.00)
-- Dish 09 (Cat 02).
,(9, 30.00), (9, 32.00)
-- Dish 10 (Cat 03).
,(10, 1.00), (10, 1.00)
;

/*
  Question 3:
  'You have a user_session table(session_id, user_id, start_time, end_time). Write a SQL query to find the longest continuous session for each user.'.
*/

-- Drop table if it already exist.
DROP TABLE IF EXISTS user_session;

-- Create 'user_session' table.
CREATE TABLE user_session (
    session_id INT AUTO_INCREMENT PRIMARY KEY
    ,user_id INT NOT NULL
    ,start_time DATETIME NOT NULL
    ,end_time DATETIME NOT NULL
);

-- Dummy data insertion: 15 records (user sessions).
INSERT INTO user_session (user_id, start_time, end_time) VALUES
-- User 1.
(1, '2025-11-01 08:00:00', '2025-11-01 09:15:00')
,(1, '2025-11-01 11:30:00', '2025-11-01 12:10:00')
,(1, '2025-11-02 07:45:00', '2025-11-02 09:00:00')
,(1, '2025-11-03 13:00:00', '2025-11-03 14:30:00')
,(1, '2025-11-04 08:00:00', '2025-11-04 10:00:00')
-- User 2.
,(2, '2025-11-01 09:00:00', '2025-11-01 10:45:00')
,(2, '2025-11-02 08:30:00', '2025-11-02 09:00:00')
,(2, '2025-11-03 10:00:00', '2025-11-03 12:15:00')
,(2, '2025-11-04 14:00:00', '2025-11-04 14:45:00')
,(2, '2025-11-05 07:30:00', '2025-11-05 09:30:00')
-- User 3.
,(3, '2025-11-01 10:00:00', '2025-11-01 11:00:00')
,(3, '2025-11-02 08:00:00', '2025-11-02 09:10:00')
,(3, '2025-11-02 09:30:00', '2025-11-02 10:50:00')
,(3, '2025-11-03 07:00:00', '2025-11-03 08:40:00')
,(3, '2025-11-04 08:00:00', '2025-11-04 09:20:00')
;
-- EOF.