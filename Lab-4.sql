create  database NorthWind ;
use NorthWind ;
-- ================================
-- 2. CREATE TABLES
-- ================================

CREATE TABLE Category (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(50),
    Description VARCHAR(100)
);

CREATE TABLE Supplier (
    SupplierID INT PRIMARY KEY,
    CompanyName VARCHAR(50),
    ContactName VARCHAR(50),
    City VARCHAR(50),
    Country VARCHAR(50)
);

CREATE TABLE Product (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    SupplierID INT,
    CategoryID INT,
    Unit VARCHAR(50),
    Price NUMERIC(10,2),
    FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID),
    FOREIGN KEY (CategoryID) REFERENCES Category(CategoryID)
);

CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    LastName VARCHAR(20),
    FirstName VARCHAR(20),
    Title VARCHAR(30),
    City VARCHAR(30),
    Country VARCHAR(30)
);

CREATE TABLE Customer (
    CustomerID VARCHAR(5) PRIMARY KEY,
    CompanyName VARCHAR(50),
    ContactName VARCHAR(50),
    City VARCHAR(50),
    Country VARCHAR(50)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID VARCHAR(5),
    EmployeeID INT,
    OrderDate DATE,
    ShipCity VARCHAR(50),
    ShipCountry VARCHAR(50),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

CREATE TABLE OrderDetail (
    OrderID INT,
    ProductID INT,
    UnitPrice NUMERIC(10,2),
    Quantity INT,
    PRIMARY KEY (OrderID, ProductID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

-- ================================
-- 3. INSERT DATA
-- ================================

-- Categories
INSERT INTO Category VALUES
(1, 'Beverages', 'Soft drinks, coffees, teas, beers'),
(2, 'Condiments', 'Sweet and savory sauces, relishes'),
(3, 'Seafood', 'Seaweed and fish');

-- Suppliers
INSERT INTO Supplier VALUES
(1, 'Exotic Liquids', 'Charlotte Cooper', 'London', 'UK'),
(2, 'New Orleans Cajun Delights', 'Shelley Burke', 'New Orleans', 'USA'),
(3, 'Tokyo Traders', 'Yoshi Nagase', 'Tokyo', 'Japan');

-- Products
INSERT INTO Product VALUES
(1, 'Chais', 1, 1, '10 boxes x 20 bags', 18.00),
(2, 'Chang', 1, 1, '24 - 12 oz bottles', 19.00),
(3, 'Aniseed Syrup', 1, 2, '12 - 550 ml bottles', 10.00),
(4, 'Ikura', 3, 3, '12 - 200 ml jars', 31.00);

-- Employees
INSERT INTO Employee VALUES
(1, 'Davolio', 'Nancy', 'Sales Rep', 'Seattle', 'USA'),
(2, 'Fuller', 'Andrew', 'Vice President', 'Tacoma', 'USA'),
(3, 'Leverling', 'Janet', 'Sales Rep', 'Kirkland', 'USA');

-- Customers
INSERT INTO Customer VALUES
('ALFKI', 'Alfreds Futterkiste', 'Maria Anders', 'Berlin', 'Germany'),
('ANATR', 'Ana Trujillo Emparedados', 'Ana Trujillo', 'Mexico D.F.', 'Mexico'),
('AROUT', 'Around the Horn', 'Thomas Hardy', 'London', 'UK');

-- Orders
INSERT INTO Orders VALUES
(10248, 'ALFKI', 1, '2025-07-04', 'Berlin', 'Germany'),
(10249, 'ANATR', 1, '2025-07-05', 'Mexico D.F.', 'Mexico'),
(10250, 'AROUT', 2, '2025-07-08', 'London', 'UK');

-- Order Details
INSERT INTO OrderDetail VALUES
(10248, 1, 18.00, 10),
(10248, 3, 10.00, 5),
(10249, 4, 31.00, 2),
(10250, 2, 19.00, 10);

-- Beginner --
select ProductName,Unit,Price
from product;

select CategoryID,CategoryName
from category
where Description like '%Soft drinks%';

select ProductName
from product
where price<15;

select FirstName,LastName,City
from employee
where Title='Sales Rep';

-- Medium level ---

select Productname,Price
from product
where SupplierID=1 and Price>18;

select CompanyName
from customer 
where Country='Germany' Or Country='Mexico';

select CompanyName,Country
from customer 
where City!='London';

select OrderID,CustomerID
from orders
where OrderDate>='2025-07-05';

-- Advanced level ---

select p.ProductName,c.CategoryName
from product p
inner join category c
on p.CategoryID=c.CategoryID;

select p.ProductName,s.City
from  product p
inner join supplier s
on p.SupplierId=s.SupplierID;

select o.OrderID,e.LastName
from orders o
inner join employee e
on o.EmployeeID=e.EmployeeID;

select p.ProductName,c.CategoryName
from product p
inner join category c
on p.CategoryID=c.CategoryID
where CategoryName!='Seafood';
