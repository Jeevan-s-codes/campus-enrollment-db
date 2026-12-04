CREATE TABLE Students (student_id INTEGER PRIMARY KEY, name TEXT NOT NULL, email TEXT UNIQUE, year INTEGER);
CREATE TABLE Courses (course_id INTEGER PRIMARY KEY, course_name TEXT NOT NULL, duration_weeks INTEGER);
CREATE TABLE Enrollments (enrollment_id INTEGER PRIMARY KEY, student_id INTEGER, course_id INTEGER,
 FOREIGN KEY (student_id) REFERENCES Students(student_id), FOREIGN KEY (course_id) REFERENCES Courses(course_id));
INSERT INTO Students VALUES (1,'Asha','asha@example.com',1),(2,'Rahul','rahul@example.com',2),(3,'Meera','meera@example.com',1),(4,'Kiran','kiran@example.com',2),(5,'Divya','divya@example.com',3);
INSERT INTO Courses VALUES (101,'SQL Foundations',2),(102,'Web Development',4),(103,'Python Basics',3);
INSERT INTO Enrollments VALUES (1,1,101),(2,2,102),(3,3,101),(4,4,103),(5,5,101),(6,1,102);

-- Q1: Display all students
SELECT * FROM Students;

-- Q2: Select chosen columns
SELECT name, year FROM Students;

-- Q3: Filter: students in year 1
SELECT * FROM Students WHERE year = 1;

-- Q4: Sort students A to Z
SELECT name, year FROM Students ORDER BY name ASC;

-- Q5: Limit to first 2 rows
SELECT * FROM Students LIMIT 2;

-- Q6: Count all students
SELECT COUNT(*) AS total_students FROM Students;

-- Q7: Students per year (GROUP BY)
SELECT year, COUNT(*) AS student_count FROM Students GROUP BY year ORDER BY year;

-- Q8: Available courses
SELECT course_name, duration_weeks FROM Courses;

-- Q9: Students with their courses (3-table JOIN)
SELECT Students.name, Courses.course_name FROM Enrollments INNER JOIN Students ON Enrollments.student_id = Students.student_id INNER JOIN Courses ON Enrollments.course_id = Courses.course_id;

-- Q10: Students enrolled in SQL Foundations
SELECT Students.name FROM Enrollments INNER JOIN Students ON Enrollments.student_id=Students.student_id INNER JOIN Courses ON Enrollments.course_id=Courses.course_id WHERE Courses.course_name='SQL Foundations';

-- Q11: Enrollments per course
SELECT Courses.course_name, COUNT(*) AS enrolled FROM Enrollments INNER JOIN Courses ON Enrollments.course_id=Courses.course_id GROUP BY Courses.course_name ORDER BY enrolled DESC;

-- Q12: Safe UPDATE, then verify
UPDATE Students SET year = 3 WHERE student_id = 2;
SELECT * FROM Students WHERE student_id = 2;