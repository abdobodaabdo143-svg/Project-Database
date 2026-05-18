-- 1. Create Database
CREATE DATABASE UniversityDB;

-- 2. Use the Database
USE UniversityDB;

-- 3. Users Table
CREATE TABLE Users (
    User_ID INT PRIMARY KEY,
    Name NVARCHAR(50) Not Null,
    Email NVARCHAR(50),
    Password NVARCHAR(50),
    Role NVARCHAR(20),
    Phone NVARCHAR(20)
);

-- 4. Student Table linked to Users
CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Full_Name NVARCHAR(50) Not Null,
    Department NVARCHAR(50),
    Year INT,
    User_ID INT,
    Phone NVARCHAR(20),
    Email NVARCHAR(50),
    FOREIGN KEY (User_ID) REFERENCES Users(User_ID)
);

-- 5. Courses Table
CREATE TABLE Courses (
    Course_ID INT PRIMARY KEY,
    Course_Name NVARCHAR(50),
    Credits INT,
    Department NVARCHAR(50),
    Instructor NVARCHAR(50)
);

-- 6. Enrollment Table linked to Student and Courses
CREATE TABLE Enrollment (
    Enrolled_ID INT PRIMARY KEY,
    Student_ID INT,
    Course_ID INT,
    Enroll_Date DATE,
    Year_Of_Term NVARCHAR(20),
    Academic_Advisor NVARCHAR(50),
    FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID),
    FOREIGN KEY (Course_ID) REFERENCES Courses(Course_ID)
);

-- 7. Grade Table linked to Enrollment
CREATE TABLE Grade (
    Grade_ID INT PRIMARY KEY,
    Enroll_ID INT,
    Mark FLOAT,
    Grade NVARCHAR(5),
    FOREIGN KEY (Enroll_ID) REFERENCES Enrollment(Enrolled_ID)
);

-- 8. Attendance Table linked to Enrollment
CREATE TABLE Attendance (
    Att_ID INT PRIMARY KEY,
    Class_Date DATE,
    Status NVARCHAR(20),
    Enroll_ID INT,
    FOREIGN KEY (Enroll_ID) REFERENCES Enrollment(Enrolled_ID)
);

-----------------------------------
-- 9. Example of ALTER TABLE and ADD
-- Add a new column to Users
ALTER TABLE Users
ADD Date_Of_Birth DATE;

-- Change data type of a column
ALTER TABLE Student
ALTER COLUMN Year NVARCHAR(10);

-- Drop a column
ALTER TABLE Users
DROP COLUMN Phone;

-----------------------------------
-- 10. Example of INSERT INTO
INSERT INTO Users (User_ID, Name, Email, Password, Role)
VALUES (1, 'Ahmed Ali', 'ahmed@gmail.com', 'pass123', 'Admin');

INSERT INTO Student (Student_ID, Full_Name, Department, Year, User_ID, Email)
VALUES (1, 'Ahmed Ali', 'CS', 3, 1, 'ahmed@gmail.com');

INSERT INTO Courses (Course_ID, Course_Name, Credits, Department, Instructor)
VALUES (1, 'Database', 3, 'CS', 'Dr. Sara');

INSERT INTO Enrollment (Enrolled_ID, Student_ID, Course_ID, Enroll_Date, Year_Of_Term, Academic_Advisor)
VALUES (1, 1, 1, '2026-05-17', '2026 Spring', 'Dr. Sara');

INSERT INTO Grade (Grade_ID, Enroll_ID, Mark, Grade)
VALUES (1, 1, 95, 'A');

INSERT INTO Attendance (Att_ID, Class_Date, Status, Enroll_ID)
VALUES (1, '2026-05-17', 'Present', 1);

-----------------------------------
-- 11. Example of SELECT
-- Get all students
SELECT * FROM Student;

-- Get student names and emails
SELECT Full_Name, Email FROM Student;

-- Get students in CS department
SELECT Full_Name FROM Student
WHERE Department = 'CS';

-- Get students with their grades
SELECT s.Full_Name, g.Mark, g.Grade
FROM Student s
JOIN Enrollment e ON s.Student_ID = e.Student_ID
JOIN Grade g ON e.Enrolled_ID = g.Enroll_ID;