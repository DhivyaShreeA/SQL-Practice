
-- SQL PRACTICE

CREATE DATABASE CollegeDB;
USE CollegeDB;

-- 1. Create a Student Table

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(30),
    age INT,
    marks INT
);

-- 2. Insert Records

INSERT INTO Student VALUES
(1, 'Arun', 'CSE', 20, 85),
(2, 'Priya', 'IT', 21, 90),
(3, 'Rahul', 'ECE', 20, 75),
(4, 'Divya', 'CSE', 21, 95),
(5, 'Sneha', 'IT', 22, 88),
(6, 'Karthik', 'CSE', 20, 65);

-- 3. Display All Student Records

SELECT * FROM Student;

-- 4. Display Students From CSE Department

SELECT * FROM Student
WHERE department = 'CSE';

-- 5. Display Students Who Scored More Than 80

SELECT * FROM Student
WHERE marks > 80;

-- 6. Sort Students Based on Marks

SELECT * FROM Student
ORDER BY marks DESC;

-- 7. Find Unique Departments

SELECT DISTINCT department
FROM Student;

-- 8. Find Total Number of Students

SELECT COUNT(*) AS Total_Students
FROM Student;

-- 9. Find Highest and Lowest Marks

SELECT MAX(marks), MIN(marks)
FROM Student;

-- 10. Find Average Marks

SELECT AVG(marks) AS Average_Marks
FROM Student;

-- 11. Count Students in Each Department

SELECT department, COUNT(*)
FROM Student
GROUP BY department;

-- 12. Departments Having More Than One Student

SELECT department, COUNT(*)
FROM Student
GROUP BY department
HAVING COUNT(*) > 1;

-- 13. Find Students Whose Names Start With 'A'

SELECT * FROM Student
WHERE name LIKE 'A%';

-- 14. Find Students Within an Age Range

SELECT * FROM Student
WHERE age BETWEEN 20 AND 21;

-- 15. Update Student Marks

UPDATE Student
SET marks = 92
WHERE student_id = 2;

-- 16. Add a New Column

ALTER TABLE Student
ADD email VARCHAR(100);

-- 17. Display Students With Marks Above Average

SELECT * FROM Student
WHERE marks > (
    SELECT AVG(marks)
    FROM Student
);

-- 18. Create a Department Table

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(30)
);

INSERT INTO Department VALUES
(1, 'CSE'),
(2, 'IT'),
(3, 'ECE');

-- 19. Perform INNER JOIN

SELECT Student.name, Department.dept_name
FROM Student
INNER JOIN Department
ON Student.department = Department.dept_name;

-- 20. Delete a Student Record

DELETE FROM Student
WHERE student_id = 6;
