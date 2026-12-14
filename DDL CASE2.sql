-- Name       : Dimpal lalit patil
-- Case Study : 2:Customer Orders & Payments
-- File       : DDL
-- Purpose    : INSERT, UPDATE, DELETE commands
-- Database   : MySQL 8.0
-- Date       : 12-Dec-2026
-- Case Study 2: Customer Orders & Payments
-- Uses the same Ecommerce_DB database as Case Study 1.
CREATE DATABASE IF NOT EXISTS Ecommerce_DB;
USE Ecommerce_DB;

CREATE TABLE IF NOT EXISTS Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE,
    city VARCHAR(60),
    phone VARCHAR(15)
);

CREATE TABLE IF NOT EXISTS Orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE IF NOT EXISTS Order_Items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

CREATE TABLE IF NOT EXISTS Payments (
    payment_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    payment_date DATE,
    amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(30) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

-- ALTER example: add a customer notes field.
-- Run only once; skip if this column already exists.
ALTER TABLE Customers ADD COLUMN customer_notes VARCHAR(255);

-- DROP example using a temporary table.
CREATE TABLE IF NOT EXISTS Temp_Payment_Check (id INT);
DROP TABLE Temp_Payment_Check;
