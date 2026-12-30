-- Project: Data Digger
-- Tables: Customers, Orders, Products, OrderDetails

CREATE DATABASE IF NOT EXISTS data_digger;
USE data_digger;

-- ============================================================
-- 1. TABLE CREATION
-- ============================================================

-- 1. Customers Table
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Address VARCHAR(255)
);

-- 2. Orders Table
CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) ON DELETE CASCADE
);

-- 3. Products Table
CREATE TABLE Products (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10, 2),
    Stock INT
);

-- 4. OrderDetails Table
CREATE TABLE OrderDetails (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10, 2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) ON DELETE CASCADE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID) ON DELETE CASCADE
);


-- ============================================================
-- 2. CUSTOMERS TABLE QUERIES
-- ============================================================

-- Query 1: Insert at least 5 sample customers into the Customers table
INSERT INTO Customers (Name, Email, Address) VALUES
('Alice', 'alice@gmail.com', '12 MG Road, Bangalore'),
('Bob Smith', 'bob@gmail.com', '45 Park Street, Kolkata'),
('Charlie', 'charlie@gmail.com', '78 Ring Road, Delhi'),
('David', 'david@gmail.com', '10 Marine Drive, Mumbai'),
('Eva', 'eva@gmail.com', '22 Station Road, Pune'),
('Alice Brown', 'aliceb@gmail.com', '55 Lake View, Jaipur');

-- Query 2: Retrieve all customer details
SELECT * FROM Customers;

-- Query 3: Update a customer's address
UPDATE Customers
SET Address = '99 Brigade Road, Bangalore'
WHERE CustomerID = 1;

-- Query 4: Delete a customer using their CustomerID
DELETE FROM Customers
WHERE CustomerID = 5;

-- Query 5: Display all customers whose name is 'Alice'
SELECT * FROM Customers
WHERE Name = 'Alice';


-- ============================================================
-- 3. ORDERS TABLE QUERIES
-- ============================================================

-- Query 1: Insert at least 5 sample orders into the Orders table
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(1, CURDATE() - INTERVAL 5 DAY, 1500.00),
(2, CURDATE() - INTERVAL 10 DAY, 2400.00),
(1, CURDATE() - INTERVAL 20 DAY, 800.00),
(3, CURDATE() - INTERVAL 45 DAY, 3500.00),
(4, CURDATE() - INTERVAL 60 DAY, 1200.00),
(2, CURDATE() - INTERVAL 2 DAY, 950.00);

-- Query 2: Retrieve all orders made by a specific customer
SELECT * FROM Orders
WHERE CustomerID = 1;

-- Query 3: Update an order's total amount
UPDATE Orders
SET TotalAmount = 1800.00
WHERE OrderID = 1;

-- Query 4: Delete an order using its OrderID
DELETE FROM Orders
WHERE OrderID = 6;

-- Query 5: Retrieve orders placed in the last 30 days
SELECT * FROM Orders
WHERE OrderDate >= CURDATE() - INTERVAL 30 DAY;

-- Query 6: Retrieve highest, lowest, and average order amount using aggregate functions
SELECT 
    MAX(TotalAmount) AS HighestOrderAmount,
    MIN(TotalAmount) AS LowestOrderAmount,
    AVG(TotalAmount) AS AverageOrderAmount
FROM Orders;


-- ============================================================
-- 4. PRODUCTS TABLE QUERIES
-- ============================================================

-- Query 1: Insert at least 5 sample products into the Products table
INSERT INTO Products (ProductName, Price, Stock) VALUES
('Wireless Mouse', 450.00, 30),
('Keyboard', 1200.00, 20),
('USB Cable', 600.00, 50),
('Headphones', 1800.00, 15),
('Gaming Monitor', 12500.00, 8),
('Cover Case', 250.00, 0);

-- Query 2: Retrieve all products sorted by price in descending order
SELECT * FROM Products
ORDER BY Price DESC;

-- Query 3: Update the price of a specific product
UPDATE Products
SET Price = 1100.00
WHERE ProductID = 2;

-- Query 4: Delete a product if it's out of stock
DELETE FROM Products
WHERE Stock = 0;

-- Query 5: Retrieve products whose price is between 500 and 2000
SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;

-- Query 6: Retrieve the most expensive and cheapest product using MAX() and MIN()
SELECT 
    MAX(Price) AS MostExpensive,
    MIN(Price) AS Cheapest
FROM Products;


-- ============================================================
-- 5. ORDERDETAILS TABLE QUERIES
-- ============================================================

-- Query 1: Insert at least 5 sample records into the OrderDetails table
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, SubTotal) VALUES
(1, 1, 2, 900.00),
(1, 2, 1, 1100.00),
(2, 3, 2, 1200.00),
(2, 4, 1, 1800.00),
(3, 1, 1, 450.00),
(4, 5, 1, 12500.00);

-- Query 2: Retrieve all order details for a specific order
SELECT * FROM OrderDetails
WHERE OrderID = 1;

-- Query 3: Calculate the total revenue generated from all orders using SUM()
SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;

-- Query 4: Retrieve the top 3 most ordered products
SELECT 
    ProductID,
    SUM(Quantity) AS TotalQuantity
FROM OrderDetails
GROUP BY ProductID
ORDER BY TotalQuantity DESC
LIMIT 3;

-- Query 5: Count how many times a specific product has been sold using COUNT()
SELECT COUNT(*) AS TimesSold
FROM OrderDetails
WHERE ProductID = 1;
