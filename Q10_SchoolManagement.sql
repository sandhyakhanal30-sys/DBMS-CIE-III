
-- Q10: School Management System
-- Student Name: Sandhya

CREATE TABLE sandhya_Student (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    DateOfBirth DATE,
    Phone VARCHAR(20)
);

CREATE TABLE sandhya_Parent (
    ParentID INT PRIMARY KEY,
    ParentName VARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE sandhya_StudentParent (
    StudentParentID INT PRIMARY KEY,
    StudentID INT,
    ParentID INT,
 
);

CREATE TABLE sandhya_Teacher (
    TeacherID INT PRIMARY KEY,
    TeacherName VARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE sandhya_Class (
    ClassID INT PRIMARY KEY,
    ClassName VARCHAR(50),
    TeacherID INT,

);

CREATE TABLE sandhya_Section (
    SectionID INT PRIMARY KEY,
    SectionName VARCHAR(50),
    ClassID INT,
 
);

CREATE TABLE sandhya_Subject (
    SubjectID INT PRIMARY KEY,
    SubjectName VARCHAR(100)
);

CREATE TABLE sandhya_StudentSection (
    StudentSectionID INT PRIMARY KEY,
    StudentID INT,
    SectionID INT,

);

CREATE TABLE sandhya_TeacherSubject (
    TeacherSubjectID INT PRIMARY KEY,
    TeacherID INT,
    SubjectID INT,
  
);

CREATE TABLE sandhya_Attendance (
    AttendanceID INT PRIMARY KEY,
    StudentID INT,
    AttendanceDate DATE,
    Status VARCHAR(20),

);

CREATE TABLE sandhya_ExamResult (
    ResultID INT PRIMARY KEY,
    StudentID INT,
    SubjectID INT,
    Marks DECIMAL(5,2),

);

CREATE TABLE sandhya_FeePayment (
    PaymentID INT PRIMARY KEY,
    StudentID INT,
    Amount DECIMAL(10,2),
    PaymentDate DATE,
   
);

CREATE TABLE sandhya_BusRoute (
    RouteID INT PRIMARY KEY,
    RouteName VARCHAR(100),
    DriverName VARCHAR(100)
);

CREATE TABLE sandhya_StudentBus (
    StudentBusID INT PRIMARY KEY,
    StudentID INT,
    RouteID INT,
);
