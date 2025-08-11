-- Create Customers table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

-- Create Orders table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(100),
    amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Insert customers
INSERT INTO Customers (customer_id, name, city) VALUES
(1, 'Preethi', 'Chennai'),
(2, 'Arun', 'Bangalore'),
(3, 'Meena', 'Hyderabad'),
(4, 'Ravi', 'Delhi');

-- Insert orders
INSERT INTO Orders (order_id, customer_id, product, amount) VALUES
(101, 1, 'Laptop', 55000.00),
(102, 1, 'Mouse', 500.00),
(103, 2, 'Keyboard', 1200.00),
(104, 3, 'Monitor', 7500.00);

-- 1. INNER JOIN: Only customers with orders
SELECT Customers.name, Orders.product, Orders.amount
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id;

-- 2. LEFT JOIN: All customers, even if no orders
SELECT Customers.name, Orders.product, Orders.amount
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id;

-- 3. RIGHT JOIN: All orders, even if no matching customer
SELECT Customers.name, Orders.product, Orders.amount
FROM Customers
RIGHT JOIN Orders
ON Customers.customer_id = Orders.customer_id;

-- 4. FULL OUTER JOIN (simulated)
SELECT Customers.name, Orders.product, Orders.amount
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id
UNION
SELECT Customers.name, Orders.product, Orders.amount
FROM Customers
RIGHT JOIN Orders
ON Customers.customer_id = Orders.customer_id;
