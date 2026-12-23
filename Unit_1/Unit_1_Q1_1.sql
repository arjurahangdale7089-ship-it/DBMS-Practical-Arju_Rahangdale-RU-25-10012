/*
Name: Arju Rahangdale
Roll Number: RU-25-10012
Unit Number: Unit 1
Question Number: Q1.1
Practical Title: University Database Blueprint
*/
DROP SCHEMA IF EXISTS u1_q1_1 CASCADE;
CREATE SCHEMA u1_q1_1;
SET search_path TO u1_q1_1;

CREATE TABLE Department (dept_id SERIAL PRIMARY KEY, dept_code VARCHAR(10) NOT NULL UNIQUE, dept_name VARCHAR(100) NOT NULL UNIQUE);
CREATE TABLE Student (student_id SERIAL PRIMARY KEY, roll_no VARCHAR(25) NOT NULL UNIQUE, full_name VARCHAR(100) NOT NULL, email VARCHAR(120) NOT NULL UNIQUE, dept_id INT NOT NULL REFERENCES Department(dept_id), admission_yr SMALLINT NOT NULL CHECK (admission_yr BETWEEN 2000 AND 2100));
CREATE TABLE Course (course_id SERIAL PRIMARY KEY, course_code VARCHAR(15) NOT NULL UNIQUE, title VARCHAR(120) NOT NULL, credits SMALLINT NOT NULL CHECK (credits BETWEEN 1 AND 6), dept_id INT NOT NULL REFERENCES Department(dept_id));
CREATE TABLE Enrollment (enrollment_id SERIAL PRIMARY KEY, student_id INT NOT NULL REFERENCES Student(student_id) ON DELETE CASCADE, course_id INT NOT NULL REFERENCES Course(course_id) ON DELETE CASCADE, semester VARCHAR(15) NOT NULL, grade VARCHAR(2) CHECK (grade IN ('A+','A','B+','B','C','D','F','I')), UNIQUE (student_id, course_id, semester));

INSERT INTO Department (dept_code, dept_name) VALUES ('CSE', 'Computer Science and Engineering'), ('ECE', 'Electronics and Communication Engineering');
INSERT INTO Student (roll_no, full_name, email, dept_id, admission_yr) VALUES ('RU-25-10012', 'Arju Rahangdale', 'arju@example.edu', 1, 2025), ('RU-25-10019', 'Priya Sharma', 'priya@example.edu', 2, 2025);
INSERT INTO Course (course_code, title, credits, dept_id) VALUES ('CS301', 'Database Management Systems', 4, 1), ('EC302', 'Digital Signal Processing', 4, 2);
INSERT INTO Enrollment (student_id, course_id, semester, grade) VALUES (1, 1, '2026-SEM3', 'A'), (2, 2, '2026-SEM3', 'A+');

CREATE VIEW v_student_transcript AS
SELECT s.roll_no, s.full_name, d.dept_code, c.course_code, c.title, e.semester, e.grade
FROM Enrollment e JOIN Student s ON s.student_id = e.student_id JOIN Course c ON c.course_id = e.course_id JOIN Department d ON d.dept_id = s.dept_id;
SELECT * FROM v_student_transcript;
