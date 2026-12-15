CREATE TABLE sandhya_Author (
    AuthorID INT PRIMARY KEY,
    AuthorName VARCHAR(100)
);

CREATE TABLE sandhya_Book (
    BookID INT PRIMARY KEY,
    ISBN VARCHAR(20),
    Title VARCHAR(100),
    Price DECIMAL(10,2),
    AuthorID INT
);

CREATE TABLE sandhya_Member (
    MemberID INT PRIMARY KEY,
    MemberName VARCHAR(100)
);

CREATE TABLE sandhya_Staff (
    StaffID INT PRIMARY KEY,
    StaffName VARCHAR(100)
);

CREATE TABLE sandhya_Loan (
    LoanID INT PRIMARY KEY,
    BookID INT,
    MemberID INT,
    StaffID INT,
    IssueDate DATE,
    DueDate DATE,
    ReturnDate DATE
);

CREATE TABLE sandhya_Fine (
    FineID INT PRIMARY KEY,
    MemberID INT,
    FineAmount DECIMAL(10,2)
);
