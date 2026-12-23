/*
Name: Arju Rahangdale
Roll Number: RU-25-10012
Unit Number: Unit 2
Question Number: Q2.2
Practical Title: Relational Model, Keys & Integrity Constraints
*/
DROP SCHEMA IF EXISTS u2_q2_2 CASCADE;
CREATE SCHEMA u2_q2_2;
SET search_path TO u2_q2_2;

CREATE TABLE Subject (subject_id SERIAL PRIMARY KEY, subject_code VARCHAR(15) NOT NULL UNIQUE, subject_name VARCHAR(100) NOT NULL);
CREATE TABLE Student (student_id SERIAL PRIMARY KEY, email VARCHAR(120) NOT NULL UNIQUE, full_name VARCHAR(100) NOT NULL);
CREATE TABLE Exam (exam_id SERIAL PRIMARY KEY, subject_id INT NOT NULL REFERENCES Subject(subject_id), title VARCHAR(120) NOT NULL, total_marks INT NOT NULL CHECK (total_marks > 0), exam_date DATE NOT NULL);
CREATE TABLE Question (question_id SERIAL PRIMARY KEY, exam_id INT NOT NULL REFERENCES Exam(exam_id) ON DELETE CASCADE, question_text TEXT NOT NULL, max_marks INT NOT NULL CHECK (max_marks > 0), correct_opt CHAR(1) NOT NULL CHECK (correct_opt IN ('A', 'B', 'C', 'D')));
CREATE TABLE Student_Response (response_id SERIAL PRIMARY KEY, student_id INT NOT NULL REFERENCES Student(student_id), question_id INT NOT NULL REFERENCES Question(question_id), selected_opt CHAR(1) CHECK (selected_opt IN ('A', 'B', 'C', 'D')), submitted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP, UNIQUE (student_id, question_id));

INSERT INTO Subject (subject_code, subject_name) VALUES ('DBMS101', 'Database Systems');
INSERT INTO Student (email, full_name) VALUES ('arju@example.edu', 'Arju Rahangdale');
INSERT INTO Exam (subject_id, title, total_marks, exam_date) VALUES (1, 'Midterm Quiz', 20, '2026-12-20');
INSERT INTO Question (exam_id, question_text, max_marks, correct_opt) VALUES (1, 'What is 3NF?', 5, 'B');
INSERT INTO Student_Response (student_id, question_id, selected_opt) VALUES (1, 1, 'B');
SELECT * FROM Student_Response;
