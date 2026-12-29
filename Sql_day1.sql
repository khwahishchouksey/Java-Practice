CREATE DATABASE School;
USE School;
CREATE TABLE Student(
name VARCHAR(50),
roll_no INT PRIMARY KEY,
class VARCHAR(10)
);
SHOW tables;
-- INSERT 
INSERT INTO Student
(name ,roll_no ,class )
VALUES
('Aarav', 101, '10th'),
('Priya', 102, '10th'),
('Rahul', 103, '11th'),
('Ananya', 104, '12th'),
('Rohan', 105, '11th'),
('Sneha', 106, '10th'),
('Karan', 107, '12th'),
('Ishita', 108, '11th'),
('Aditya', 109, '12th'),
('Meera', 110, '10th');
-- SELECT
SELECT * FROM Student;
SELECT name FROM Student;
SELECT * FROM Student
WHERE class = '12th';

-- UPDATE
UPDATE Student
SET class = '12th'
WHERE roll_no = 101;
Select * FROM Student;

-- DELETE
delete from Student
WHERE roll_no = 101;

-- Sorting

select * from Student
ORDER BY name desc;

-- Pattern matching (LIKE)
select * from Student;

-- Adding new column
ALTER table Student 
ADD marks int;
UPDATE student SET marks = 92 WHERE roll_no = 102;
UPDATE student SET marks = 76 WHERE roll_no = 103;
UPDATE student SET marks = 95 WHERE roll_no = 104;
UPDATE student SET marks = 68 WHERE roll_no = 105;
UPDATE student SET marks = 88 WHERE roll_no = 106;
UPDATE student SET marks = 79 WHERE roll_no = 107;
UPDATE student SET marks = 91 WHERE roll_no = 108;
UPDATE student SET marks = 73 WHERE roll_no = 109;
UPDATE student SET marks = 84 WHERE roll_no = 110;

-- Aggregate functions
-- count()

select count(*) from Student;

-- AVG()

select avg(marks),class from Student
group by class;

-- min()
select min(marks),class from Student
group by class;

-- max()
SELECT class, MAX(marks) AS highest_marks
FROM Student
GROUP BY class
ORDER BY class;

CREATE TABLE Subject(
Subject_name VARCHAR(50),
code INT PRIMARY KEY,
St_id int
);