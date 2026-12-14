-- ==========================================
-- Name       : Dimpal lalit patil
-- Case Study : 2:Customer Orders & Payments
-- File       : DML (Data Manipulation Language)
-- Purpose    : INSERT, UPDATE, DELETE commands
-- Database   : MySQL 8.0
-- Date       : 12-Dec-2026
-- ==========================================
-- Case Study 2: Customer Orders & Payments
USE Ecommerce_DB;

INSERT INTO Customers
(customer_id, customer_name, email, city, phone, customer_notes) VALUES
(1, 'Aarav Sharma', 'aarav@example.com', 'Pune', '9876500001', 'Regular customer'),
(2, 'Siya Patil', 'siya@example.com', 'Mumbai', '9876500002', 'New customer'),
(3, 'Kabir Joshi', 'kabir@example.com', 'Nashik', '9876500003', 'Regular customer'),
(4, 'Anaya Deshmukh', 'anaya@example.com', 'Pune', '9876500004', 'Online customer');

INSERT INTO Orders (order_id, customer_id, order_date) VALUES
(1001, 1, '2026-12-01'),
(1002, 2, '2026-12-02'),
(1003, 1, '2026-12-04'),
(1004, 3, '2026-12-05'),
(1005, 4, '2026-12-06');

INSERT INTO Order_Items
(order_item_id, order_id, product_name, quantity, unit_price) VALUES
(1, 1001, 'Laptop', 1, 55000.00),
(2, 1001, 'Mouse', 2, 500.00),
(3, 1002, 'Smartphone', 1, 22000.00),
(4, 1003, 'Headphones', 2, 1500.00),
(5, 1004, 'Mixer Grinder', 1, 3500.00),
(6, 1005, 'Washing Machine', 1, 18000.00),
(7, 1005, 'Extension Board', 1, 800.00);

INSERT INTO Payments
(payment_id, order_id, payment_date, amount, payment_status) VALUES
(501, 1001, '2026-12-01', 56000.00, 'Paid'),
(502, 1002, '2026-12-02', 22000.00, 'Paid'),
(503, 1003, '2026-12-04', 3000.00, 'Paid'),
(504, 1004, '2026-12-05', 3500.00, 'Pending'),
(505, 1005, '2026-12-06', 18800.00, 'Paid');

-- UPDATE example
UPDATE Payments
SET payment_status = 'Paid'
WHERE payment_id = 504;

-- DELETE example (commented to preserve records needed by the questions)
-- DELETE FROM Payments WHERE payment_id = 505;
