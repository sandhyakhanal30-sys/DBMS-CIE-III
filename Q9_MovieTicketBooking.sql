
-- Q9: Movie Ticket Booking System
-- Student Name: Sandhya

CREATE TABLE sandhya_Theatre (
    TheatreID INT PRIMARY KEY,
    TheatreName VARCHAR(100),
    Location VARCHAR(100)
);

CREATE TABLE sandhya_Screen (
    ScreenID INT PRIMARY KEY,
    TheatreID INT,
    ScreenNumber INT,
    FOREIGN KEY (TheatreID) REFERENCES sandhya_Theatre(TheatreID)
);

CREATE TABLE sandhya_Seat (
    SeatID INT PRIMARY KEY,
    ScreenID INT,
    SeatNumber VARCHAR(20),
    FOREIGN KEY (ScreenID) REFERENCES sandhya_Screen(ScreenID)
);

CREATE TABLE sandhya_Movie (
    MovieID INT PRIMARY KEY,
    MovieName VARCHAR(100),
    Genre VARCHAR(50),
    Language VARCHAR(50),
    Duration INT
);

CREATE TABLE sandhya_ShowTime (
    ShowID INT PRIMARY KEY,
    MovieID INT,
    ScreenID INT,
    ShowDate DATE,
    ShowTime TIME,
    FOREIGN KEY (MovieID) REFERENCES sandhya_Movie(MovieID),
    FOREIGN KEY (ScreenID) REFERENCES sandhya_Screen(ScreenID)
);

CREATE TABLE sandhya_Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE sandhya_Booking (
    BookingID INT PRIMARY KEY,
    CustomerID INT,
    ShowID INT,
    BookingDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES sandhya_Customer(CustomerID),
    FOREIGN KEY (ShowID) REFERENCES sandhya_ShowTime(ShowID)
);

CREATE TABLE sandhya_Ticket (
    TicketID INT PRIMARY KEY,
    BookingID INT,
    SeatID INT,
    TicketPrice DECIMAL(10,2),
    FOREIGN KEY (BookingID) REFERENCES sandhya_Booking(BookingID),
    FOREIGN KEY (SeatID) REFERENCES sandhya_Seat(SeatID)
);

CREATE TABLE sandhya_Payment (
    PaymentID INT PRIMARY KEY,
    BookingID INT,
    Amount DECIMAL(10,2),
    PaymentMethod VARCHAR(50),
    FOREIGN KEY (BookingID) REFERENCES sandhya_Booking(BookingID)
);

CREATE TABLE sandhya_Offer (
    OfferID INT PRIMARY KEY,
    OfferName VARCHAR(100),
    Discount DECIMAL(5,2)
);

CREATE TABLE sandhya_FoodCombo (
    ComboID INT PRIMARY KEY,
    ComboName VARCHAR(100),
    Price DECIMAL(10,2)
);
