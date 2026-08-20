CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT,
    age INTEGER,
    department TEXT,
    cgpa REAL
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT,
    building TEXT
);

CREATE TABLE courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT,
    department TEXT,
    credits INTEGER
);

INSERT INTO students (id, name, age, department, cgpa) VALUES
(1, 'Aarav Sharma', 19, 'Computer Science', 8.7),
(2, 'Diya Patel', 20, 'Computer Science', 9.1),
(3, 'Kabir Singh', 19, 'Mathematics', 7.8),
(4, 'Meera Nair', 21, 'Mathematics', 8.4),
(5, 'Rohan Gupta', 20, 'Physics', 7.5),
(6, 'Ananya Iyer', 19, 'Physics', 8.9),
(7, 'Vivaan Das', 22, 'English', 8.1),
(8, 'Ishita Roy', 20, 'English', 9.3),
(9, 'Arjun Verma', 21, 'Computer Science', 7.9),
(10, 'Sneha Kapoor', 19, 'Mathematics', 8.6);

INSERT INTO departments (department_id, department_name, building) VALUES
(1, 'Computer Science', 'Technology Block'),
(2, 'Mathematics', 'Science Block'),
(3, 'Physics', 'Science Block'),
(4, 'English', 'Humanities Block');

INSERT INTO courses (course_id, course_name, department, credits) VALUES
(101, 'Database Systems', 'Computer Science', 4),
(102, 'Calculus', 'Mathematics', 3),
(103, 'Classical Mechanics', 'Physics', 3),
(104, 'Academic Writing', 'English', 2);

-- 1. Basic Queries

SELECT * FROM students;

SELECT name, cgpa FROM students;

SELECT * FROM students
WHERE cgpa > 8.0;

-- 2. Aggregate Functions

SELECT COUNT(*) AS total_students
FROM students;

SELECT AVG(cgpa) AS average_cgpa
FROM students;

SELECT MAX(cgpa) AS highest_cgpa
FROM students;

SELECT MIN(cgpa) AS lowest_cgpa
FROM students;

SELECT SUM(cgpa) AS total_cgpa
FROM students;

-- 3. GROUP BY Queries

SELECT department, COUNT(*) AS student_count
FROM students
GROUP BY department;

SELECT department, AVG(cgpa) AS average_cgpa
FROM students
GROUP BY department;

