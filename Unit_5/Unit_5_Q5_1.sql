/*
Name: Arju Rahangdale
Roll Number: RU-25-10012
Unit Number: Unit 5
Question Number: Q5.1
Practical Title: PL/pgSQL Stored Procedure & Function Toolkit
*/
DROP SCHEMA IF EXISTS u5_q5_1 CASCADE;
CREATE SCHEMA u5_q5_1;
SET search_path TO u5_q5_1;

CREATE TABLE Employee (emp_id SERIAL PRIMARY KEY, full_name VARCHAR(100) NOT NULL, dept_name VARCHAR(50) NOT NULL, basic_pay NUMERIC(12, 2) NOT NULL CHECK (basic_pay >= 0), allowances NUMERIC(12, 2) NOT NULL DEFAULT 0 CHECK (allowances >= 0), deductions NUMERIC(12, 2) NOT NULL DEFAULT 0 CHECK (deductions >= 0));
CREATE TABLE Salary_Transaction (txn_id SERIAL PRIMARY KEY, emp_id INT NOT NULL REFERENCES Employee(emp_id), pay_period VARCHAR(10) NOT NULL, net_salary NUMERIC(12, 2) NOT NULL, processed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP, UNIQUE (emp_id, pay_period));

CREATE OR REPLACE FUNCTION calc_net_salary(p_basic NUMERIC, p_allowances NUMERIC, p_deductions NUMERIC) RETURNS NUMERIC
LANGUAGE plpgsql AS $$
BEGIN
    IF p_basic < 0 OR p_allowances < 0 OR p_deductions < 0 THEN RAISE EXCEPTION 'Salary components must be non-negative'; END IF;
    RETURN (p_basic + p_allowances - p_deductions);
END; $$;

CREATE OR REPLACE PROCEDURE process_department_payroll(p_dept_name VARCHAR, p_pay_period VARCHAR)
LANGUAGE plpgsql AS $$
DECLARE rec RECORD; v_net NUMERIC(12, 2);
BEGIN
    FOR rec IN SELECT emp_id, basic_pay, allowances, deductions FROM Employee WHERE dept_name = p_dept_name LOOP
        v_net := calc_net_salary(rec.basic_pay, rec.allowances, rec.deductions);
        INSERT INTO Salary_Transaction (emp_id, pay_period, net_salary) VALUES (rec.emp_id, p_pay_period, v_net)
        ON CONFLICT (emp_id, pay_period) DO UPDATE SET net_salary = EXCLUDED.net_salary;
    END LOOP;
END; $$;

INSERT INTO Employee (full_name, dept_name, basic_pay, allowances, deductions) VALUES ('Arju Rahangdale', 'Engineering', 45000, 8000, 3500);
CALL process_department_payroll('Engineering', '2026-12');
SELECT * FROM Salary_Transaction;
