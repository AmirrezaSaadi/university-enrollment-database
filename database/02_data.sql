USE SchoolDB;

INSERT INTO Departments (Dept_Name, Office_Location) VALUES
('Computer Engineering', 'Building A - Room 101'),
('Mathematics', 'Building B - Room 205'),
('Physics', 'Building C - Room 310');

INSERT INTO Students (First_Name, Last_Name, National_Code, Date_Of_Birth, Entrance_Year) VALUES
('Ali', 'Rezaei', '0011223344', '2003-05-15', 1401),
('Sara', 'Mohammadi', '5566778899', '2004-08-20', 1402),
('Reza', 'Kamali', '9988776655', '2002-01-10', 1400),
('Maryam', 'Hosseini', '1234567890', '2003-11-05', 1401);

INSERT INTO Teachers (First_Name, Last_Name, Phone_Number, Dept_ID) VALUES
('Dr. Hamed', 'Jalali', '09121111111', 1),
('Prof. Nahid', 'Karimi', '09122222222', 2),
('Ing. Sohrab', 'Sepehr', '09123333333', 1);

INSERT INTO Courses (Course_Title, Credits, Dept_ID) VALUES
('Database Design', 3, 1),
('Data Structures', 3, 1),
('Calculus I', 3, 2),
('General Physics', 3, 3);

INSERT INTO Classes (Course_ID, Teacher_ID, Semester, Schedule, Room_Number) VALUES
(1, 1, 'Fall 2025', 'Sat-Mon 10:00-12:00', 'Class A-1'),
(2, 3, 'Fall 2025', 'Sun-Tue 14:00-16:00', 'Lab 2'),
(3, 2, 'Fall 2025', 'Sat-Mon 08:00-10:00', 'Class B-1');

INSERT INTO Enrollments (Student_ID, Class_ID, Grade) VALUES
(1, 1, 18.5),
(1, 3, 16.0),
(2, 1, 19.75),
(3, 2, 14.0),
(4, 3, NULL),
(1, 2, 8.0);
