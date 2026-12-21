
-- Q8: Online Food Delivery System
-- Student Name: Sandhya

CREATE TABLE sandhya_Restaurant (
    RestaurantID INT PRIMARY KEY,
    RestaurantName VARCHAR(100),
    Location VARCHAR(150)
);

CREATE TABLE sandhya_Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE sandhya_Address (
    AddressID INT PRIMARY KEY,
    CustomerID INT,
    Address VARCHAR(200),
    FOREIGN KEY (CustomerID) REFERENCES sandhya_Customer(CustomerID)
);

CREATE TABLE sandhya_DeliveryRider (
    RiderID INT PRIMARY KEY,
    RiderName VARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE sandhya_MenuItem (
    ItemID INT PRIMARY KEY,
    RestaurantID INT,
    ItemName VARCHAR(100),
    Price DECIMAL(10,2),
    FOREIGN KEY (RestaurantID) REFERENCES sandhya_Restaurant(RestaurantID)
);

CREATE TABLE sandhya_Order (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    RestaurantID INT,
    RiderID INT,
    AddressID INT,
    OrderDate DATE,
    Status VARCHAR(30),
    FOREIGN KEY (CustomerID) REFERENCES sandhya_Customer(CustomerID),
    FOREIGN KEY (RestaurantID) REFERENCES sandhya_Restaurant(RestaurantID),
    FOREIGN KEY (RiderID) REFERENCES sandhya_DeliveryRider(RiderID),
    FOREIGN KEY (AddressID) REFERENCES sandhya_Address(AddressID)
);

CREATE TABLE sandhya_OrderDetails (
    OrderDetailsID INT PRIMARY KEY,
    OrderID INT,
    ItemID INT,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES sandhya_Order(OrderID),
    FOREIGN KEY (ItemID) REFERENCES sandhya_MenuItem(ItemID)
);

CREATE TABLE sandhya_Coupon (
    CouponID INT PRIMARY KEY,
    CouponCode VARCHAR(30),
    Discount DECIMAL(5,2)
);

CREATE TABLE sandhya_Payment (
    PaymentID INT PRIMARY KEY,
    OrderID INT,
    Amount DECIMAL(10,2),
    PaymentMethod VARCHAR(50),
    FOREIGN KEY (OrderID) REFERENCES sandhya_Order(OrderID)
);

CREATE TABLE sandhya_Rating (
    RatingID INT PRIMARY KEY,
    CustomerID INT,
    RestaurantID INT,
    Rating INT,
    FOREIGN KEY (CustomerID) REFERENCES sandhya_Customer(CustomerID),
    FOREIGN KEY (RestaurantID) REFERENCES sandhya_Restaurant(RestaurantID)
);
