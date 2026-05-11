USE SchoolDB;

SELECT
    s.First_Name AS First_Name,
    s.Last_Name AS Last_Name,
    c.Course_Title AS Course,
    t.Last_Name AS Teacher,
    e.Grade
FROM Enrollments e
JOIN Students s ON e.Student_ID = s.Student_ID
JOIN Classes cl ON e.Class_ID = cl.Class_ID
JOIN Courses c ON cl.Course_ID = c.Course_ID
JOIN Teachers t ON cl.Teacher_ID = t.Teacher_ID;

SELECT
    s.First_Name AS First_Name,
    s.Last_Name AS Last_Name,
    c.Course_Title AS Course,
    e.Grade,
    CASE
        WHEN e.Grade >= 10 THEN 'Passed'
        WHEN e.Grade < 10 THEN 'Failed'
        ELSE 'Pending'
    END AS Status
FROM Enrollments e
JOIN Students s ON e.Student_ID = s.Student_ID
JOIN Classes cl ON e.Class_ID = cl.Class_ID
JOIN Courses c ON cl.Course_ID = c.Course_ID;
