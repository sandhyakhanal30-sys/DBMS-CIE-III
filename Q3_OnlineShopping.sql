
-- Q3: Online Shopping System
-- Student Name: Sandhya

CREATE TABLE sandhya_Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE sandhya_Category (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(100)
);

CREATE TABLE sandhya_Seller (
    SellerID INT PRIMARY KEY,
    SellerName VARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE sandhya_Product (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    CategoryID INT,
    SellerID INT,
    FOREIGN KEY (CategoryID) REFERENCES sandhya_Category(CategoryID),
    FOREIGN KEY (SellerID) REFERENCES sandhya_Seller(SellerID)
);

CREATE TABLE sandhya_Order (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES sandhya_Customer(CustomerID)
);

CREATE TABLE sandhya_OrderDetails (
    OrderDetailsID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES sandhya_Order(OrderID),
    FOREIGN KEY (ProductID) REFERENCES sandhya_Product(ProductID)
);

CREATE TABLE sandhya_Payment (
    PaymentID INT PRIMARY KEY,
    OrderID INT,
    Amount DECIMAL(10,2),
    PaymentMethod VARCHAR(50),
    FOREIGN KEY (OrderID) REFERENCES sandhya_Order(OrderID)
);

CREATE TABLE sandhya_Review (
    ReviewID INT PRIMARY KEY,
    CustomerID INT,
    ProductID INT,
    Rating INT,
    FOREIGN KEY (CustomerID) REFERENCES sandhya_Customer(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES sandhya_Product(ProductID)
);

CREATE TABLE sandhya_ShippingAddress (
    AddressID INT PRIMARY KEY,
    CustomerID INT,
    Address VARCHAR(200),
    FOREIGN KEY (CustomerID) REFERENCES sandhya_Customer(CustomerID)
);
