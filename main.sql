CREATE TABLE Customers (
  CustomerID INT PRIMARY KEY,
  FirstName VARCHAR(255),
  LastName VARCHAR(255),
  Email VARCHAR(255),
  Phone VARCHAR(20),
  Address VARCHAR(255),
  City VARCHAR(100),
  PostalCode VARCHAR(10),
  Country VARCHAR(100)
);

CREATE TABLE Orders (
  OrderID INT PRIMARY KEY,
  CustomerID INT,
  OrderDate DATE,
  Total DECIMAL(10, 2),
  FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE OrderItems (
  OrderItemID INT PRIMARY KEY,
  OrderID INT,
  ProductID INT,
  Quantity INT,
  UnitPrice DECIMAL(10, 2),
  FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

CREATE TABLE Products (
  ProductID INT PRIMARY KEY,
  ProductName VARCHAR(255),
  SupplierID INT,
  CategoryID INT,
  UnitPrice DECIMAL(10, 2),
  FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID),
  FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

CREATE TABLE Suppliers (
  SupplierID INT PRIMARY KEY,
  CompanyName VARCHAR(255),
  ContactName VARCHAR(255),
  ContactTitle VARCHAR(100),
  Address VARCHAR(255),
  City VARCHAR(100),
  PostalCode VARCHAR(10),
  Country VARCHAR(100)
);

CREATE TABLE Categories (
  CategoryID INT PRIMARY KEY,
  CategoryName VARCHAR(255)
);

CREATE INDEX idx_Customers ON Customers (CustomerID, FirstName, LastName);
CREATE INDEX idx_Orders ON Orders (OrderID, CustomerID, OrderDate);
CREATE INDEX idx_OrderItems ON OrderItems (OrderItemID, OrderID, ProductID);
CREATE INDEX idx_Products ON Products (ProductID, ProductName, SupplierID);

SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.OrderDate, oi.ProductID, p.ProductName, oi.Quantity, oi.UnitPrice 
FROM Customers c 
JOIN Orders o ON c.CustomerID = o.CustomerID 
JOIN OrderItems oi ON o.OrderID = oi.OrderID 
JOIN Products p ON oi.ProductID = p.ProductID 
WHERE c.Country = 'USA' AND o.OrderDate > '2020-01-01' AND p.UnitPrice > 10.00;

SELECT c.CustomerID, c.FirstName, c.LastName, SUM(oi.Quantity * oi.UnitPrice) AS TotalSpent 
FROM Customers c 
JOIN Orders o ON c.CustomerID = o.CustomerID 
JOIN OrderItems oi ON o.OrderID = oi.OrderID 
JOIN Products p ON oi.ProductID = p.ProductID 
GROUP BY c.CustomerID, c.FirstName, c.LastName 
HAVING SUM(oi.Quantity * oi.UnitPrice) > 1000.00;

SELECT p.ProductID, p.ProductName, SUM(oi.Quantity) AS TotalQuantitySold 
FROM Products p 
JOIN OrderItems oi ON p.ProductID = oi.ProductID 
JOIN Orders o ON oi.OrderID = o.OrderID 
GROUP BY p.ProductID, p.ProductName 
ORDER BY SUM(oi.Quantity) DESC;

SELECT c.CategoryID, c.CategoryName, SUM(p.UnitPrice * oi.Quantity) AS TotalRevenue 
FROM Categories c 
JOIN Products p ON c.CategoryID = p.CategoryID 
JOIN OrderItems oi ON p.ProductID = oi.ProductID 
GROUP BY c.CategoryID, c.CategoryName 
ORDER BY SUM(p.UnitPrice * oi.Quantity) DESC;