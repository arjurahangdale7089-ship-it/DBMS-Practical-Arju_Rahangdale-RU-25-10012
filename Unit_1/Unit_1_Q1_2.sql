/*
Name: Arju Rahangdale
Roll Number: RU-25-10012
Unit Number: Unit 1
Question Number: Q1.2
Practical Title: Relational Database Design for a Clinic
*/
DROP SCHEMA IF EXISTS u1_q1_2 CASCADE;
CREATE SCHEMA u1_q1_2;
SET search_path TO u1_q1_2;

CREATE TABLE Patient (patient_id SERIAL PRIMARY KEY, full_name VARCHAR(100) NOT NULL, dob DATE NOT NULL, phone VARCHAR(20) NOT NULL UNIQUE, gender VARCHAR(10) CHECK (gender IN ('M', 'F', 'Other')));
CREATE TABLE Doctor (doctor_id SERIAL PRIMARY KEY, full_name VARCHAR(100) NOT NULL, specialization VARCHAR(80) NOT NULL, license_no VARCHAR(40) NOT NULL UNIQUE);
CREATE TABLE Appointment (appt_id SERIAL PRIMARY KEY, patient_id INT NOT NULL REFERENCES Patient(patient_id), doctor_id INT NOT NULL REFERENCES Doctor(doctor_id), appt_time TIMESTAMP NOT NULL, status VARCHAR(20) NOT NULL DEFAULT 'Scheduled' CHECK (status IN ('Scheduled', 'Completed', 'Cancelled')));
CREATE TABLE Prescription (rx_id SERIAL PRIMARY KEY, appt_id INT NOT NULL REFERENCES Appointment(appt_id) ON DELETE CASCADE, medication VARCHAR(120) NOT NULL, dosage VARCHAR(60) NOT NULL, notes TEXT);
CREATE TABLE Billing (bill_id SERIAL PRIMARY KEY, appt_id INT NOT NULL UNIQUE REFERENCES Appointment(appt_id), amount NUMERIC(10, 2) NOT NULL CHECK (amount >= 0), paid_status VARCHAR(15) NOT NULL DEFAULT 'Unpaid' CHECK (paid_status IN ('Unpaid', 'Paid', 'Partial')), paid_at TIMESTAMP);

INSERT INTO Patient (full_name, dob, phone, gender) VALUES ('Rohan Verma', '1998-04-12', '+91-9826000001', 'M'), ('Neha Joshi', '2001-09-23', '+91-9826000002', 'F');
INSERT INTO Doctor (full_name, specialization, license_no) VALUES ('Dr. Kavita Nair', 'General Physician', 'MED-CG-4410'), ('Dr. Amit Kulkarni', 'Dermatology', 'MED-CG-8821');
INSERT INTO Appointment (patient_id, doctor_id, appt_time, status) VALUES (1, 1, '2026-12-20 10:30:00', 'Completed'), (2, 2, '2026-12-24 15:00:00', 'Scheduled');
INSERT INTO Prescription (appt_id, medication, dosage, notes) VALUES (1, 'Azithromycin 500mg', '1 tab once daily x 3 days', 'After meals');
INSERT INTO Billing (appt_id, amount, paid_status, paid_at) VALUES (1, 650.00, 'Paid', '2026-12-20 11:00:00'), (2, 800.00, 'Unpaid', NULL);

SELECT p.full_name AS patient, d.full_name AS doctor, a.status, b.amount, b.paid_status
FROM Appointment a JOIN Patient p ON p.patient_id = a.patient_id JOIN Doctor d ON d.doctor_id = a.doctor_id LEFT JOIN Billing b ON b.appt_id = a.appt_id;
