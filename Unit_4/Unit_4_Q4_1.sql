/*
Name: Arju Rahangdale
Roll Number: RU-25-10012
Unit Number: Unit 4
Question Number: Q4.1
Practical Title: Functional Dependency & Candidate-Key Analyzer
*/
DROP SCHEMA IF EXISTS u4_q4_1 CASCADE;
CREATE SCHEMA u4_q4_1;
SET search_path TO u4_q4_1;

CREATE TABLE department (dept_id VARCHAR(10) PRIMARY KEY, dept_name VARCHAR(100) NOT NULL);
CREATE TABLE student (student_id VARCHAR(20) PRIMARY KEY, student_name VARCHAR(100) NOT NULL, dept_id VARCHAR(10) NOT NULL REFERENCES department(dept_id));
CREATE TABLE course (course_id VARCHAR(20) PRIMARY KEY, course_name VARCHAR(120) NOT NULL);
CREATE TABLE faculty (faculty_id VARCHAR(20) PRIMARY KEY, faculty_name VARCHAR(100) NOT NULL);
CREATE TABLE enrollment (student_id VARCHAR(20) NOT NULL REFERENCES student(student_id), course_id VARCHAR(20) NOT NULL REFERENCES course(course_id), faculty_id VARCHAR(20) NOT NULL REFERENCES faculty(faculty_id), grade VARCHAR(2) NOT NULL, PRIMARY KEY (student_id, course_id));

INSERT INTO department VALUES ('CSE', 'Computer Science & Engineering');
INSERT INTO student VALUES ('S1', 'Arju Rahangdale', 'CSE');
INSERT INTO course VALUES ('C301', 'DBMS');
INSERT INTO faculty VALUES ('F1', 'Dr. S. Kulkarni');
INSERT INTO enrollment VALUES ('S1', 'C301', 'F1', 'A');
SELECT * FROM enrollment;
