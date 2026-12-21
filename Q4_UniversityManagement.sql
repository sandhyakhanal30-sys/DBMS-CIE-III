
-- Q4: University Management System
-- Student Name: Sandhya

CREATE TABLE sandhya_Faculty (
    FacultyID INT PRIMARY KEY,
    FacultyName VARCHAR(100)
);

CREATE TABLE sandhya_Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100),
    FacultyID INT,
    FOREIGN KEY (FacultyID) REFERENCES sandhya_Faculty(FacultyID)
);

CREATE TABLE sandhya_Program (
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES sandhya_Department(DepartmentID)
);

CREATE TABLE sandhya_Student (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Email VARCHAR(100),
    ProgramID INT,
    FOREIGN KEY (ProgramID) REFERENCES sandhya_Program(ProgramID)
);

CREATE TABLE sandhya_Teacher (
    TeacherID INT PRIMARY KEY,
    TeacherName VARCHAR(100),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES sandhya_Department(DepartmentID)
);

CREATE TABLE sandhya_Course (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES sandhya_Department(DepartmentID)
);

CREATE TABLE sandhya_Enrollment (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    Semester VARCHAR(30),
    Grade VARCHAR(5),
    FOREIGN KEY (StudentID) REFERENCES sandhya_Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES sandhya_Course(CourseID)
);

CREATE TABLE sandhya_TeacherCourse (
    TeacherCourseID INT PRIMARY KEY,
    TeacherID INT,
    CourseID INT,
    FOREIGN KEY (TeacherID) REFERENCES sandhya_Teacher(TeacherID),
    FOREIGN KEY (CourseID) REFERENCES sandhya_Course(CourseID)
);

CREATE TABLE sandhya_Classroom (
    ClassroomID INT PRIMARY KEY,
    RoomNumber VARCHAR(20),
    Capacity INT
);

CREATE TABLE sandhya_Timetable (
    TimetableID INT PRIMARY KEY,
    CourseID INT,
    ClassroomID INT,
    ClassTime VARCHAR(50),
    FOREIGN KEY (CourseID) REFERENCES sandhya_Course(CourseID),
    FOREIGN KEY (ClassroomID) REFERENCES sandhya_Classroom(ClassroomID)
);

CREATE TABLE sandhya_Examination (
    ExamID INT PRIMARY KEY,
    CourseID INT,
    ExamDate DATE,
    ExamType VARCHAR(50),
    FOREIGN KEY (CourseID) REFERENCES sandhya_Course(CourseID)
);

CREATE TABLE sandhya_Prerequisite (
    PrerequisiteID INT PRIMARY KEY,
    CourseID INT,
    PrerequisiteCourseID INT,
    FOREIGN KEY (CourseID) REFERENCES sandhya_Course(CourseID),
    FOREIGN KEY (PrerequisiteCourseID) REFERENCES sandhya_Course(CourseID)
);
