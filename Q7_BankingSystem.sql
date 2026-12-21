
-- Q7: Banking System
-- Student Name: Sandhya

CREATE TABLE sandhya_Branch (
    BranchID INT PRIMARY KEY,
    BranchName VARCHAR(100),
    Location VARCHAR(100)
);

CREATE TABLE sandhya_Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Phone VARCHAR(20),
    Address VARCHAR(200)
);

CREATE TABLE sandhya_Employee (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(100),
    Position VARCHAR(50),
    BranchID INT,
    FOREIGN KEY (BranchID) REFERENCES sandhya_Branch(BranchID)
);

CREATE TABLE sandhya_Account (
    AccountID INT PRIMARY KEY,
    AccountNumber VARCHAR(30),
    AccountType VARCHAR(50),
    Balance DECIMAL(12,2),
    BranchID INT,
    FOREIGN KEY (BranchID) REFERENCES sandhya_Branch(BranchID)
);

CREATE TABLE sandhya_AccountHolder (
    AccountHolderID INT PRIMARY KEY,
    CustomerID INT,
    AccountID INT,
    FOREIGN KEY (CustomerID) REFERENCES sandhya_Customer(CustomerID),
    FOREIGN KEY (AccountID) REFERENCES sandhya_Account(AccountID)
);

CREATE TABLE sandhya_Transaction (
    TransactionID INT PRIMARY KEY,
    AccountID INT,
    TransactionType VARCHAR(30),
    Amount DECIMAL(12,2),
    TransactionDate DATE,
    FOREIGN KEY (AccountID) REFERENCES sandhya_Account(AccountID)
);

CREATE TABLE sandhya_Loan (
    LoanID INT PRIMARY KEY,
    CustomerID INT,
    LoanAmount DECIMAL(12,2),
    InterestRate DECIMAL(5,2),
    FOREIGN KEY (CustomerID) REFERENCES sandhya_Customer(CustomerID)
);

CREATE TABLE sandhya_Guarantor (
    GuarantorID INT PRIMARY KEY,
    LoanID INT,
    GuarantorName VARCHAR(100),
    Phone VARCHAR(20),
    FOREIGN KEY (LoanID) REFERENCES sandhya_Loan(LoanID)
);

CREATE TABLE sandhya_Repayment (
    RepaymentID INT PRIMARY KEY,
    LoanID INT,
    Amount DECIMAL(12,2),
    RepaymentDate DATE,
    FOREIGN KEY (LoanID) REFERENCES sandhya_Loan(LoanID)
);

CREATE TABLE sandhya_Card (
    CardID INT PRIMARY KEY,
    AccountID INT,
    CardNumber VARCHAR(30),
    CardType VARCHAR(30),
    FOREIGN KEY (AccountID) REFERENCES sandhya_Account(AccountID)
);
