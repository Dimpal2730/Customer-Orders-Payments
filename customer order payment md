# Customer Orders & Payments Management System

A relational database and software solution designed to streamline customer record management, order lifecycle tracking, and payment reconciliation. This project eliminates manual tracking errors and provides real-time analytical insights into sales performance, pending payments, and customer purchasing behavior.

---

## 🎯 Project Objectives

* **Centralized Customer Management:** Securely store and organize customer contact and location details.
* **Order Lifecycle Tracking:** Manage orders from placement to itemization, valuation, and fulfillment.
* **Payment Reconciliation:** Track payment methods, transaction amounts, and payment statuses (`Paid`, `Pending`, `Failed`, `Refunded`).
* **Business Intelligence:** Run analytical SQL queries to evaluate total revenue, order frequency, and city-wise customer distribution.

---

## 🛠️ Tech Stack & Tools

* **Database Engine:** MySQL 8.0+ / PostgreSQL 15+ / SQLite
* **Backend (Optional Integration):** Python (Django/Flask), Node.js (Express), or Java (Spring Boot)
* **Frontend (Optional Integration):** HTML5, CSS3, JavaScript / React.js
* **Database Clients:** MySQL Workbench, pgAdmin, DBeaver, or Command-Line Interface (CLI)

---

## 🗄️ Relational Database Schema

The database is normalized into four core tables to maintain referential integrity:

### 1. `Customers`
| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `customer_id` | `INT` | Primary Key | Unique identifier for each customer |
| `customer_name` | `VARCHAR(100)` | Not Null | Full name of the customer |
| `email` | `VARCHAR(100)` | Unique | Customer email address |
| `phone` | `VARCHAR(15)` | Not Null | Contact phone number |
| `city` | `VARCHAR(50)` | Not Null | City of residence (e.g., Pune, Mumbai) |

### 2. `Orders`
| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `order_id` | `INT` | Primary Key | Unique identifier for each order |
| `customer_id` | `INT` | Foreign Key | References `Customers(customer_id)` |
| `order_date` | `DATE` | Not Null | Date when the order was placed |
| `order_status` | `VARCHAR(30)` | Default `'Pending'` | `Pending`, `Confirmed`, `Shipped`, `Delivered` |

### 3. `Order_Items`
| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `order_item_id` | `INT` | Primary Key | Unique line item identifier |
| `order_id` | `INT` | Foreign Key | References `Orders(order_id)` |
| `product_name` | `VARCHAR(100)` | Not Null | Name of the ordered product |
| `quantity` | `INT` | Not Null | Quantity of units purchased |
| `unit_price` | `DECIMAL(10,2)` | Not Null | Price per single unit |

### 4. `Payments`
| Column Name | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `payment_id` | `INT` | Primary Key | Unique payment transaction ID |
| `order_id` | `INT` | Foreign Key | References `Orders(order_id)` |
| `amount` | `DECIMAL(10,2)` | Not Null | Total payment amount |
| `payment_method` | `VARCHAR(30)` | Not Null | `UPI`, `Credit Card`, `Net Banking`, `Cash` |
| `payment_status` | `VARCHAR(30)` | Not Null | `Paid`, `Pending`, `Failed`, `Refunded` |

---

## 📊 Analytical SQL Queries

Below are the 10 key business queries implemented in this project:

### 1. Display all customer details.
```sql
SELECT * FROM Customers;
```

### 2. Display customers who live in Pune.
```sql
SELECT * FROM Customers 
WHERE city = 'Pune';
```

### 3. Find the total number of customers.
```sql
SELECT COUNT(*) AS total_customers 
FROM Customers;
```

### 4. Display all orders with customer names.
```sql
SELECT o.order_id, c.customer_name, o.order_date, o.order_status
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id;
```

### 5. Find the total value of each order using quantity and unit price.
```sql
SELECT order_id, SUM(quantity * unit_price) AS total_order_value
FROM Order_Items
GROUP BY order_id;
```

### 6. Find the total sales value of all order items.
```sql
SELECT SUM(quantity * unit_price) AS total_sales_value
FROM Order_Items;
```

### 7. Display orders with their payment status and amount.
```sql
SELECT o.order_id, o.order_date, p.payment_status, p.amount
FROM Orders o
LEFT JOIN Payments p ON o.order_id = p.order_id;
```

### 8. Display customers who have placed more than one order.
```sql
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS order_count
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 1;
```

### 9. Display all payments that are still pending.
```sql
SELECT * FROM Payments 
WHERE payment_status = 'Pending';
```

### 10. Find the customer who has placed the highest number of orders.
```sql
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS total_orders
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC
LIMIT 1;
```

---

## ▶️ How to Run the Project

Follow these steps to set up the database and run the queries on your local machine:

1. **Clone the Repository:**
   ```bash
   git clone https://github.com/your-username/customer-orders-payments.git
   cd customer-orders-payments
   ```

2. **Initialize the Database:**
   Open your SQL client (MySQL Workbench, pgAdmin, or CLI) and create a new database:
   ```sql
   CREATE DATABASE customer_orders_db;
   USE customer_orders_db;
   ```

3. **Create Tables:**
   Run the `schema.sql` script to create the tables in dependency order (`Customers` → `Orders` → `Order_Items` & `Payments`).

4. **Insert Sample Data:**
   Run the `data.sql` script to populate sample customers, orders, items, and payment statuses.

5. **Execute Analytical Queries:**
   Open `queries.sql` and run queries 1 through 10 to view the reports and verify the results.

---

## 📄 License

This project is open-source and available under the [MIT License](LICENSE).
