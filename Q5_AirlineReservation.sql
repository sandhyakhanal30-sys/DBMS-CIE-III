
-- Student Name: Sandhya

CREATE TABLE sandhya_Airport (
    AirportID INT PRIMARY KEY,
    AirportName VARCHAR(100),
    Location VARCHAR(100)
);

CREATE TABLE sandhya_Aircraft (
    AircraftID INT PRIMARY KEY,
    AircraftName VARCHAR(100),
    Capacity INT
);

CREATE TABLE sandhya_Flight (
    FlightID INT PRIMARY KEY,
    FlightNumber VARCHAR(20),
    DepartureTime DATETIME,
    ArrivalTime DATETIME,
    SourceAirportID INT,
    DestinationAirportID INT,
    AircraftID INT,
    FOREIGN KEY (SourceAirportID) REFERENCES sandhya_Airport(AirportID),
    FOREIGN KEY (DestinationAirportID) REFERENCES sandhya_Airport(AirportID),
    FOREIGN KEY (AircraftID) REFERENCES sandhya_Aircraft(AircraftID)
);

CREATE TABLE sandhya_Passenger (
    PassengerID INT PRIMARY KEY,
    PassengerName VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100)
);

CREATE TABLE sandhya_Ticket (
    TicketID INT PRIMARY KEY,
    PassengerID INT,
    FlightID INT,
    SeatNumber VARCHAR(10),
    Class VARCHAR(30),
    FOREIGN KEY (PassengerID) REFERENCES sandhya_Passenger(PassengerID),
    FOREIGN KEY (FlightID) REFERENCES sandhya_Flight(FlightID)
);

CREATE TABLE sandhya_Crew (
    CrewID INT PRIMARY KEY,
    CrewName VARCHAR(100),
    Position VARCHAR(50)
);

CREATE TABLE sandhya_FlightCrew (
    FlightCrewID INT PRIMARY KEY,
    FlightID INT,
    CrewID INT,
    FOREIGN KEY (FlightID) REFERENCES sandhya_Flight(FlightID),
    FOREIGN KEY (CrewID) REFERENCES sandhya_Crew(CrewID)
);

CREATE TABLE sandhya_Baggage (
    BaggageID INT PRIMARY KEY,
    TicketID INT,
    Weight DECIMAL(10,2),
    FOREIGN KEY (TicketID) REFERENCES sandhya_Ticket(TicketID)
);

CREATE TABLE sandhya_Payment (
    PaymentID INT PRIMARY KEY,
    TicketID INT,
    Amount DECIMAL(10,2),
    PaymentMethod VARCHAR(50),
    FOREIGN KEY (TicketID) REFERENCES sandhya_Ticket(TicketID)
);
