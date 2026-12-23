/*
Name: Arju Rahangdale
Roll Number: RU-25-10012
Unit Number: Unit 3
Question Number: Q3.1
Practical Title: Academic Records: DDL, DML & Constraints
*/
DROP SCHEMA IF EXISTS u3_q3_1 CASCADE;
CREATE SCHEMA u3_q3_1;
SET search_path TO u3_q3_1;

CREATE TABLE Department (dept_id SERIAL PRIMARY KEY, dept_code VARCHAR(10) NOT NULL UNIQUE, dept_name VARCHAR(100) NOT NULL UNIQUE);
CREATE TABLE Faculty (faculty_id SERIAL PRIMARY KEY, full_name VARCHAR(100) NOT NULL, email VARCHAR(120) NOT NULL UNIQUE, dept_id INT NOT NULL REFERENCES Department(dept_id));
CREATE TABLE Student (student_id SERIAL PRIMARY KEY, roll_no VARCHAR(25) NOT NULL UNIQUE, full_name VARCHAR(100) NOT NULL, email VARCHAR(120) NOT NULL UNIQUE, dept_id INT NOT NULL REFERENCES Department(dept_id), semester SMALLINT NOT NULL CHECK (semester BETWEEN 1 AND 8));
CREATE TABLE Course (course_id SERIAL PRIMARY KEY, course_code VARCHAR(15) NOT NULL UNIQUE, title VARCHAR(120) NOT NULL, credits SMALLINT NOT NULL CHECK (credits BETWEEN 1 AND 6), dept_id INT NOT NULL REFERENCES Department(dept_id), faculty_id INT REFERENCES Faculty(faculty_id));
CREATE TABLE Enrollment (enrollment_id SERIAL PRIMARY KEY, student_id INT NOT NULL REFERENCES Student(student_id) ON DELETE CASCADE, course_id INT NOT NULL REFERENCES Course(course_id) ON DELETE CASCADE, grade VARCHAR(2) CHECK (grade IN ('A+','A','B+','B','C','D','F')), UNIQUE (student_id, course_id));

INSERT INTO Department (dept_code, dept_name) VALUES ('CSE', 'Computer Science & Engineering'), ('DS', 'Data Science'), ('CY', 'Cyber Security');
INSERT INTO Faculty (full_name, email, dept_id) VALUES ('Dr. S. Kulkarni', 'skulkarni@edu.in', 1), ('Prof. M. Sen', 'msen@edu.in', 2), ('Dr. R. Tiwari', 'rtiwari@edu.in', 3), ('Prof. A. Nair', 'anair@edu.in', 1);
INSERT INTO Student (roll_no, full_name, email, dept_id, semester) VALUES ('RU-25-10012', 'Arju Rahangdale', 's1@edu.in', 1, 3), ('RU-25-10013', 'Aarav Patel', 's2@edu.in', 1, 3), ('RU-25-10014', 'Diya Sharma', 's3@edu.in', 2, 3), ('RU-25-10015', 'Kabir Verma', 's4@edu.in', 2, 3), ('RU-25-10016', 'Meera Iyer', 's5@edu.in', 3, 3), ('RU-25-10017', 'Vivaan Joshi', 's6@edu.in', 3, 3), ('RU-25-10018', 'Ananya Rao', 's7@edu.in', 1, 3), ('RU-25-10019', 'Rohan Das', 's8@edu.in', 2, 3);
INSERT INTO Course (course_code, title, credits, dept_id, faculty_id) VALUES ('CS301', 'DBMS', 4, 1, 1), ('CS302', 'Operating Systems', 4, 1, 4), ('DS301', 'Data Mining', 3, 2, 2), ('DS302', 'Statistical ML', 4, 2, 2), ('CY301', 'Network Security', 3, 3, 3), ('CY302', 'Cryptography', 4, 3, 3);
INSERT INTO Enrollment (student_id, course_id, grade) VALUES (1, 1, 'A'), (1, 2, 'A+'), (2, 1, 'B+'), (2, 2, 'A'), (3, 3, 'A'), (3, 4, 'A+'), (4, 3, 'B'), (4, 4, 'B+'), (5, 5, 'A'), (5, 6, 'A'), (6, 5, 'C'), (7, 1, 'A+');

ALTER TABLE Student ADD COLUMN phone VARCHAR(20);
ALTER TABLE Course ALTER COLUMN title TYPE VARCHAR(150);
UPDATE Enrollment SET grade = 'A+' WHERE student_id = 6 AND course_id = 5;
DELETE FROM Enrollment WHERE student_id = 4 AND course_id = 3;
SELECT COUNT(*) AS enr_cnt FROM Enrollment;
