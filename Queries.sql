-- Case Study 2: Customer Orders & Payments
USE Ecommerce_DB;

-- Q1. Display all customer details.
SELECT * FROM Customers;
USE Ecommerce_DB;

INSERT INTO Customers (customer_name, email, city)
VALUES
('Rahul Patil', 'rahul@gmail.com', 'Pune'),
('Amit Sharma', 'amit@gmail.com', 'Mumbai'),
('Sneha Joshi', 'sneha@gmail.com', 'Pune'),
('Priya Shah', 'priya@gmail.com', 'Nashik');
-- Q2. Display customers who live in Pune.
SELECT * FROM Customers
WHERE city = 'Pune';

-- Q3. Find the total number of customers.
SELECT COUNT(*) AS Total_Customers
FROM Customers;

-- Q4. Display all orders with customer names.
SELECT o.order_id, o.order_date, c.customer_name
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id;

-- Q5. Find the total value of each order using quantity and unit price.
SELECT order_id, SUM(quantity * unit_price) AS Order_Total
FROM Order_Items
GROUP BY order_id;

-- Q6. Find the total sales value of all order items.
SELECT SUM(quantity * unit_price) AS Total_Sales
FROM Order_Items;

-- Q7. Display orders with their payment status and amount.
SELECT o.order_id, p.amount, p.payment_status
FROM Orders o
JOIN Payments p ON o.order_id = p.order_id;

-- Q8. Display customers who have placed more than one order.
SELECT c.customer_id, c.customer_name,
       COUNT(o.order_id) AS Order_Count
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1;

-- Q9. Display all payments that are still pending.
SELECT * FROM Payments
WHERE payment_status = 'Pending';

-- Q10. Find the customer who has placed the highest number of orders.
SELECT c.customer_name, COUNT(o.order_id) AS Order_Count
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY Order_Count DESC
LIMIT 1;
