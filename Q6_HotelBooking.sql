
-- Q6: Hotel Booking System
-- Student Name: Sandhya

CREATE TABLE sandhya_Branch (
    BranchID INT PRIMARY KEY,
    BranchName VARCHAR(100),
    Location VARCHAR(100)
);

CREATE TABLE sandhya_RoomType (
    RoomTypeID INT PRIMARY KEY,
    TypeName VARCHAR(50),
    Price DECIMAL(10,2)
);

CREATE TABLE sandhya_Room (
    RoomID INT PRIMARY KEY,
    BranchID INT,
    RoomTypeID INT,
    RoomNumber VARCHAR(20),
    FOREIGN KEY (BranchID) REFERENCES sandhya_Branch(BranchID),
    FOREIGN KEY (RoomTypeID) REFERENCES sandhya_RoomType(RoomTypeID)
);

CREATE TABLE sandhya_Guest (
    GuestID INT PRIMARY KEY,
    GuestName VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100)
);

CREATE TABLE sandhya_Reservation (
    ReservationID INT PRIMARY KEY,
    GuestID INT,
    RoomID INT,
    CheckInDate DATE,
    CheckOutDate DATE,
    FOREIGN KEY (GuestID) REFERENCES sandhya_Guest(GuestID),
    FOREIGN KEY (RoomID) REFERENCES sandhya_Room(RoomID)
);

CREATE TABLE sandhya_Service (
    ServiceID INT PRIMARY KEY,
    ServiceName VARCHAR(100),
    Price DECIMAL(10,2)
);

CREATE TABLE sandhya_ReservationService (
    ReservationServiceID INT PRIMARY KEY,
    ReservationID INT,
    ServiceID INT,
    FOREIGN KEY (ReservationID) REFERENCES sandhya_Reservation(ReservationID),
    FOREIGN KEY (ServiceID) REFERENCES sandhya_Service(ServiceID)
);

CREATE TABLE sandhya_Employee (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100),
    Position VARCHAR(50),
    BranchID INT,
    FOREIGN KEY (BranchID) REFERENCES sandhya_Branch(BranchID)
);

CREATE TABLE sandhya_Invoice (
    InvoiceID INT PRIMARY KEY,
    ReservationID INT,
    TotalAmount DECIMAL(10,2),
    InvoiceDate DATE,
    FOREIGN KEY (ReservationID) REFERENCES sandhya_Reservation(ReservationID)
);

CREATE TABLE sandhya_Payment (
    PaymentID INT PRIMARY KEY,
    InvoiceID INT,
    Amount DECIMAL(10,2),
    PaymentMethod VARCHAR(50),
    FOREIGN KEY (InvoiceID) REFERENCES sandhya_Invoice(InvoiceID)
);
