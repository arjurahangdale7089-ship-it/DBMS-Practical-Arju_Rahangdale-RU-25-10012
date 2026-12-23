/*
Name: Arju Rahangdale
Roll Number: RU-25-10012
Unit Number: Unit 2
Question Number: Q2.1
Practical Title: ER Model for a Campus Placement System
*/
DROP SCHEMA IF EXISTS u2_q2_1 CASCADE;
CREATE SCHEMA u2_q2_1;
SET search_path TO u2_q2_1;

CREATE TABLE Department (dept_id SERIAL PRIMARY KEY, dept_name VARCHAR(100) NOT NULL UNIQUE);
CREATE TABLE Student (student_id SERIAL PRIMARY KEY, roll_no VARCHAR(25) NOT NULL UNIQUE, full_name VARCHAR(100) NOT NULL, dept_id INT NOT NULL REFERENCES Department(dept_id), cgpa NUMERIC(3, 2) NOT NULL CHECK (cgpa BETWEEN 0.00 AND 10.00), city VARCHAR(60));
CREATE TABLE Company (company_id SERIAL PRIMARY KEY, company_name VARCHAR(120) NOT NULL UNIQUE, hq_city VARCHAR(60), pincode VARCHAR(12));
CREATE TABLE Job (job_id SERIAL PRIMARY KEY, company_id INT NOT NULL REFERENCES Company(company_id) ON DELETE CASCADE, dept_id INT REFERENCES Department(dept_id), role_title VARCHAR(100) NOT NULL, ctc_lpa NUMERIC(6, 2) NOT NULL CHECK (ctc_lpa > 0), min_cgpa NUMERIC(3, 2) NOT NULL DEFAULT 6.00 CHECK (min_cgpa BETWEEN 0.00 AND 10.00));
CREATE TABLE Application (application_id SERIAL PRIMARY KEY, student_id INT NOT NULL REFERENCES Student(student_id) ON DELETE CASCADE, job_id INT NOT NULL REFERENCES Job(job_id) ON DELETE CASCADE, applied_on DATE NOT NULL DEFAULT CURRENT_DATE, status VARCHAR(25) NOT NULL DEFAULT 'Applied' CHECK (status IN ('Applied', 'Shortlisted', 'Rejected', 'Selected')), UNIQUE (student_id, job_id));
CREATE TABLE Interview (interview_id SERIAL PRIMARY KEY, application_id INT NOT NULL REFERENCES Application(application_id) ON DELETE CASCADE, round_no SMALLINT NOT NULL CHECK (round_no >= 1), scheduled_at TIMESTAMP NOT NULL, mode VARCHAR(20) CHECK (mode IN ('Online', 'On-Campus', 'Phone')), result VARCHAR(20) DEFAULT 'Pending' CHECK (result IN ('Pending', 'Pass', 'Fail')), UNIQUE (application_id, round_no));

INSERT INTO Department (dept_name) VALUES ('CSE'), ('IT');
INSERT INTO Student (roll_no, full_name, dept_id, cgpa, city) VALUES ('RU-25-10012', 'Arju Rahangdale', 1, 8.75, 'Bhilai'), ('RU-25-10045', 'Ananya Verma', 2, 9.10, 'Raipur');
INSERT INTO Company (company_name, hq_city, pincode) VALUES ('CloudScale Systems', 'Bengaluru', '560103');
INSERT INTO Job (company_id, dept_id, role_title, ctc_lpa, min_cgpa) VALUES (1, 1, 'Backend Engineer Intern', 8.50, 7.50);
INSERT INTO Application (student_id, job_id, status) VALUES (1, 1, 'Shortlisted');
INSERT INTO Interview (application_id, round_no, scheduled_at, mode, result) VALUES (1, 1, '2026-12-28 11:00:00', 'Online', 'Pending');

SELECT s.full_name, c.company_name, j.role_title, a.status, i.round_no, i.result FROM Application a JOIN Student s ON s.student_id = a.student_id JOIN Job j ON j.job_id = a.job_id JOIN Company c ON c.company_id = j.company_id LEFT JOIN Interview i ON i.application_id = a.application_id;
