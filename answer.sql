-- Assignment: Joins and Relationships
-- Complete Solution - Creates everything from scratch
-- Database: CompanyAssignmentDB

-- =============================================
-- STEP 1: CREATE DATABASE (if not exists)
-- =============================================
DROP DATABASE IF EXISTS CompanyAssignmentDB;
CREATE DATABASE CompanyAssignmentDB;
USE CompanyAssignmentDB;

-- =============================================
-- STEP 2: CREATE ALL TABLES
-- =============================================

-- Create Offices table
CREATE TABLE offices (
    officeCode VARCHAR(10) PRIMARY KEY,
    city VARCHAR(50) NOT NULL,
    country VARCHAR(50) NOT NULL,
    phone VARCHAR(20)
);

-- Create Employees table
CREATE TABLE employees (
    employeeNumber INT PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    officeCode VARCHAR(10) NOT NULL,
    jobTitle VARCHAR(50),
    FOREIGN KEY (officeCode) REFERENCES offices(officeCode)
);

-- Create ProductLines table
CREATE TABLE productlines (
    productLine VARCHAR(50) PRIMARY KEY,
    textDescription TEXT
);

-- Create Products table
CREATE TABLE products (
    productCode VARCHAR(15) PRIMARY KEY,
    productName VARCHAR(70) NOT NULL,
    productVendor VARCHAR(50) NOT NULL,
    productLine VARCHAR(50) NOT NULL,
    buyPrice DECIMAL(10,2),
    FOREIGN KEY (productLine) REFERENCES productlines(productLine)
);

-- Create Customers table
CREATE TABLE customers (
    customerNumber INT PRIMARY KEY,
    customerName VARCHAR(50) NOT NULL,
    contactLastName VARCHAR(50),
    contactFirstName VARCHAR(50),
    phone VARCHAR(20),
    country VARCHAR(50)
);

-- Create Orders table
CREATE TABLE orders (
    orderNumber INT PRIMARY KEY,
    orderDate DATE NOT NULL,
    shippedDate DATE,
    status VARCHAR(15) NOT NULL,
    customerNumber INT,
    FOREIGN KEY (customerNumber) REFERENCES customers(customerNumber)
);

-- =============================================
-- STEP 3: INSERT SAMPLE DATA
-- =============================================

-- Insert offices data
INSERT INTO offices (officeCode, city, country, phone) VALUES
('1', 'San Francisco', 'USA', '+1 650 219 4782'),
('2', 'Boston', 'USA', '+1 215 837 0825'),
('3', 'London', 'UK', '+44 20 7877 2041'),
('4', 'Paris', 'France', '+33 1 42 86 86 86'),
('5', 'Tokyo', 'Japan', '+81 3 3586 2211');

-- Insert employees data
INSERT INTO employees (employeeNumber, firstName, lastName, email, officeCode, jobTitle) VALUES
(1001, 'John', 'Smith', 'john.smith@company.com', '1', 'Sales Manager'),
(1002, 'Sarah', 'Johnson', 'sarah.j@company.com', '2', 'Sales Rep'),
(1003, 'Mike', 'Chen', 'mike.chen@company.com', '1', 'Sales Rep'),
(1004, 'Emily', 'Davis', 'emily.d@company.com', '3', 'Marketing Manager'),
(1005, 'David', 'Wilson', 'david.w@company.com', '4', 'IT Manager'),
(1006, 'Lisa', 'Brown', 'lisa.b@company.com', '5', 'Customer Service');

-- Insert product lines data
INSERT INTO productlines (productLine, textDescription) VALUES
('Classic Cars', 'Beautiful classic car replicas from 1920s to 1970s'),
('Motorcycles', 'Motorcycle models and replicas from various manufacturers'),
('Planes', 'Historical plane replicas from World War era'),
('Ships', 'Ocean liner and battleship models'),
('Trucks', 'Commercial truck models and replicas');

-- Insert products data
INSERT INTO products (productCode, productName, productVendor, productLine, buyPrice) VALUES
('S10_1001', '1969 Harley Davidson', 'Min Lin Diecast', 'Motorcycles', 95.00),
('S10_1002', '1950s Chicago', 'Autoart Studio Design', 'Classic Cars', 85.00),
('S10_1003', 'P-51-D Mustang', 'Gearbox Collectibles', 'Planes', 75.00),
('S10_1004', '1996 Moto Guzzi', 'Highway 66 Mini Classics', 'Motorcycles', 88.00),
('S10_1005', '1968 Ford Mustang', 'Autoart Studio Design', 'Classic Cars', 120.00),
('S10_1006', 'The Titanic', 'Carousel DieCast Legends', 'Ships', 150.00),
('S10_1007', 'The Queen Mary', 'Classic Metal Creations', 'Ships', 135.00);

-- Insert customers data
INSERT INTO customers (customerNumber, customerName, contactLastName, contactFirstName, phone, country) VALUES
(101, 'Atelier graphique', 'Schmitt', 'Carine', '40.32.2555', 'France'),
(102, 'La Rochelle Gifts', 'Labrune', 'Janine', '40.67.8555', 'France'),
(103, 'Baane Mini Imports', 'Bergulfsen', 'Jonas', '07-98 9555', 'Norway'),
(104, 'Mini Gifts Distributors', 'Nelson', 'Susan', '4155551450', 'USA'),
(105, 'Herkku Gifts', 'Ibsen', 'Petter', '07-98 9555', 'Norway');

-- Insert orders data
INSERT INTO orders (orderNumber, orderDate, shippedDate, status, customerNumber) VALUES
(10001, '2024-01-15', '2024-01-20', 'Shipped', 101),
(10002, '2024-01-18', '2024-01-22', 'Shipped', 102),
(10003, '2024-01-20', NULL, 'Processing', 103),
(10004, '2024-01-22', NULL, 'Processing', 101),
(10005, '2024-01-25', '2024-01-28', 'Shipped', 102),
(10006, '2024-01-28', '2024-02-01', 'Shipped', 104),
(10007, '2024-02-01', NULL, 'Processing', 105),
(10008, '2024-02-05', '2024-02-10', 'Shipped', 103),
(10009, '2024-02-10', NULL, 'Pending', 101),
(10010, '2024-02-15', '2024-02-20', 'Shipped', 104);

-- =============================================
-- STEP 4: ASSIGNMENT QUERIES
-- =============================================

-- QUESTION 1: INNER JOIN - Employees with office information
SELECT 
    e.firstName, 
    e.lastName, 
    e.email, 
    e.officeCode,
    o.city,
    o.country
FROM employees e
INNER JOIN offices o ON e.officeCode = o.officeCode;

-- QUESTION 2: LEFT JOIN - Products with categories
SELECT 
    p.productName, 
    p.productVendor, 
    p.productLine,
    pl.textDescription
FROM products p
LEFT JOIN productlines pl ON p.productLine = pl.productLine;

-- QUESTION 3: RIGHT JOIN - Orders with customer information
SELECT 
    o.orderDate, 
    o.shippedDate, 
    o.status, 
    o.customerNumber,
    c.customerName
FROM customers c
RIGHT JOIN orders o ON c.customerNumber = o.customerNumber
ORDER BY o.orderDate
LIMIT 10;

-- =============================================
-- STEP 5: VERIFICATION (Optional)
-- =============================================

-- Show all tables were created successfully
SELECT 'Database created successfully!' AS Status;
SHOW TABLES;

-- Count records in each table
SELECT 'Employees: ' AS Table_Name, COUNT(*) AS Record_Count FROM employees
UNION ALL
SELECT 'Offices: ', COUNT(*) FROM offices
UNION ALL
SELECT 'Products: ', COUNT(*) FROM products
UNION ALL
SELECT 'ProductLines: ', COUNT(*) FROM productlines
UNION ALL
SELECT 'Customers: ', COUNT(*) FROM customers
UNION ALL
SELECT 'Orders: ', COUNT(*) FROM orders;
