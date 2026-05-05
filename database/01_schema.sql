CREATE DATABASE IF NOT EXISTS SchoolDB;
USE SchoolDB;

CREATE TABLE Departments (
    Dept_ID INT AUTO_INCREMENT PRIMARY KEY,
    Dept_Name VARCHAR(100) NOT NULL,
    Office_Location VARCHAR(100)
);

CREATE TABLE Students (
    Student_ID INT AUTO_INCREMENT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    National_Code CHAR(10) UNIQUE NOT NULL,
    Date_Of_Birth DATE,
    Entrance_Year INT
);

CREATE TABLE Teachers (
    Teacher_ID INT AUTO_INCREMENT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Phone_Number VARCHAR(20),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

CREATE TABLE Courses (
    Course_ID INT AUTO_INCREMENT PRIMARY KEY,
    Course_Title VARCHAR(100) NOT NULL,
    Credits INT DEFAULT 3,
    Dept_ID INT,
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID)
);

CREATE TABLE Classes (
    Class_ID INT AUTO_INCREMENT PRIMARY KEY,
    Course_ID INT NOT NULL,
    Teacher_ID INT NOT NULL,
    Semester VARCHAR(20) NOT NULL,
    Schedule VARCHAR(50),
    Room_Number VARCHAR(20),
    FOREIGN KEY (Course_ID) REFERENCES Courses(Course_ID),
    FOREIGN KEY (Teacher_ID) REFERENCES Teachers(Teacher_ID)
);

CREATE TABLE Enrollments (
    Enrollment_ID INT AUTO_INCREMENT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Class_ID INT NOT NULL,
    Grade DECIMAL(4, 2),
    FOREIGN KEY (Student_ID) REFERENCES Students(Student_ID),
    FOREIGN KEY (Class_ID) REFERENCES Classes(Class_ID),
    UNIQUE (Student_ID, Class_ID)
);
