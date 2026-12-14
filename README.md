# SQL Case Study 2 – Customer Orders & Payments

## 📌 Project Overview
This project is based on an E-Commerce domain. It focuses on managing customer details, orders, order items and payment information using SQL.

The project uses MySQL to store, manage and analyze customer order and payment data.

## 🎯 Objectives
- Display all customer details.
- Find customers based on city.
- Calculate the total number of customers.
- Display orders with customer names.
- Calculate the total value of each order.
- Find the total sales value.
- Display payment status and amount.
- Identify customers who placed more than one order.
- Find pending payments.
- Identify the customer with the highest number of orders.

## 🗂️ Database Information
- **Database Name:** Ecommerce_DB
- **Domain:** E-Commerce
- **Tool:** MySQL Workbench
- **Language:** SQL

## 📊 Tables Used

### 1. Customers
Stores customer information.
- customer_id
- customer_name
- email
- city

### 2. Orders
Stores customer order details.
- order_id
- customer_id
- order_date

### 3. Order_Items
Stores product details for each order.
- item_id
- order_id
- product_name
- quantity
- unit_price

### 4. Payments
Stores payment information.
- payment_id
- order_id
- amount
- payment_status

## 🛠️ SQL Concepts Used
- CREATE DATABASE
- CREATE TABLE
- INSERT INTO
- SELECT
- WHERE
- COUNT()
- SUM()
- JOIN
- GROUP BY
- HAVING
- ORDER BY
- LIMIT

## ❓ Case Study Questions

1. Display all customer details.
2. Display customers who live in Pune.
3. Find the total number of customers.
4. Display all orders with customer names.
5. Find the total value of each order using quantity and unit price.
6. Find the total sales value of all order items.
7. Display orders with their payment status and amount.
8. Display customers who have placed more than one order.
9. Display all payments that are still pending.
10. Find the customer who has placed the highest number of orders.

## ▶️ How to Run the Project

1. Open MySQL Workbench.
2. Create the Ecommerce_DB database.
3. Create all four tables.
4. Insert sample data into the tables.
5. Execute the 10 SQL queries one by one.
6. Check the output in the Result Grid.

## 📈 Project Outcome

This project helps to understand how SQL is used in E-Commerce data management. It demonstrates customer analysis, order tracking, sales calculation and payment status analysis.

## 📝 Conclusion

Through this project, I learned how to create database tables, insert records, retrieve data and perform data analysis using SQL queries. I also gained practical knowledge of JOIN, GROUP BY, HAVING and aggregate functions.

---

**Project:** SQL Case Study 2 – Customer Orders & Payments  
**Database:** Ecommerce_DB  
**Tool:** MySQL Workbench
