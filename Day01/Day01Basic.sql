mysql -u root -p;
CREATE DATABASE college_db;
USE college_db;
CREATE TABLE students (
    id INT,
    name VARCHAR(100),
    course VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50),
    marks DECIMAL(5,2)
);
SHOW TABLES;
DESC students;
INSERT INTO students
(id, name, course, email, city, marks)
VALUES
(1, 'Rahul', 'MCA', 'rahul@gmail.com', 'Ranchi', 85);
INSERT INTO students
(id, name, course, email, city, marks)
VALUES
(2, 'Amit', 'B.Tech', 'amit@gmail.com', 'Patna', 90),
(3, 'Priya', 'MCA', 'priya@gmail.com', 'Bangalore', 92);
SELECT * FROM students;
SELECT name FROM students;
SELECT name, marks FROM students;
SELECT * FROM students
WHERE city = 'Ranchi';
SELECT * FROM students
WHERE marks > 80;
SELECT * FROM students
WHERE course = 'MCA';
SELECT * FROM students
ORDER BY marks ASC;
SELECT * FROM students
ORDER BY marks DESC;

SELECT * FROM students
ORDER BY marks DESC
LIMIT 5;
UPDATE students
SET marks = 95
WHERE id = 1;

DELETE FROM students
WHERE id = 3;
-- Assignmenet
CREATE DATABASE student_db;

USE student_db;
CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    course VARCHAR(50),
    marks INT
);
INSERT INTO students (name, email, city, course, marks)
VALUES
('Amit', 'amit@gmail.com', 'Bangalore', 'MCA', 85),
('Rahul', 'rahul@gmail.com', 'Ranchi', 'B.Tech', 72),
('Ankit', 'ankit@gmail.com', 'Patna', 'B.Tech', 90),
('Priya', 'priya@gmail.com', 'Bangalore', 'MCA', 45),
('Sneha', 'sneha@gmail.com', 'Ranchi', 'BCA', 95),
('Arjun', 'arjun@gmail.com', 'Patna', 'MCA', 38),
('Rohit', 'rohit@gmail.com', 'Delhi', 'B.Tech', 65),
('Anjali', 'anjali@gmail.com', 'Bangalore', 'B.Tech', 88),
('Vikash', 'vikash@gmail.com', 'Ranchi', 'MCA', 49),
('Pooja', 'pooja@gmail.com', 'Patna', 'BCA', 78);
1.
1.SELECT * FROM students;
2.SELECT name, email
FROM students;
3.SELECT *
FROM students
WHERE city = 'Bangalore';
4.SELECT *
FROM students
WHERE city = 'Ranchi';
5.SELECT *
FROM students
WHERE course = 'MCA';
6.SELECT *
FROM students
WHERE marks > 80;
7.SELECT *
FROM students
WHERE marks < 50;
8.SELECT *
FROM students
ORDER BY marks ASC;
9.SELECT *
FROM students
ORDER BY marks DESC;
10.SELECT *
FROM students
ORDER BY marks DESC
LIMIT 5;
11.SELECT *
FROM students
WHERE name LIKE 'A%';
12.SELECT *
FROM students
WHERE city = 'Patna'
AND course = 'B.Tech';
13.UPDATE students
SET marks = 95
WHERE id = 1;
14.UPDATE students
SET city = 'Bangalore'
WHERE id = 2;
15.DELETE FROM students
WHERE id = 10;