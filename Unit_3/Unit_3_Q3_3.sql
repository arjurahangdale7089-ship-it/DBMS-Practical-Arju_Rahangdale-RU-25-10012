/*
Name: Arju Rahangdale
Roll Number: RU-25-10012
Unit Number: Unit 3
Question Number: Q3.3
Practical Title: Views, Indexing, Set Operators & Transaction Control
*/
DROP SCHEMA IF EXISTS u3_q3_3 CASCADE;
CREATE SCHEMA u3_q3_3;
SET search_path TO u3_q3_3;

CREATE TABLE Member (member_id SERIAL PRIMARY KEY, full_name VARCHAR(100) NOT NULL, email VARCHAR(120) NOT NULL UNIQUE);
CREATE TABLE Book (book_id SERIAL PRIMARY KEY, title VARCHAR(150) NOT NULL, category VARCHAR(50) NOT NULL, copies_qty INT NOT NULL CHECK (copies_qty >= 0));
CREATE TABLE Book_Loan (loan_id SERIAL PRIMARY KEY, member_id INT NOT NULL REFERENCES Member(member_id), book_id INT NOT NULL REFERENCES Book(book_id), issued_on DATE NOT NULL DEFAULT CURRENT_DATE, due_date DATE NOT NULL, returned_on DATE);

INSERT INTO Member (full_name, email) VALUES ('Arju Rahangdale', 'arju@lib.edu'), ('Sneha Kapoor', 'sneha@lib.edu');
INSERT INTO Book (title, category, copies_qty) VALUES ('Database System Concepts', 'DBMS', 3), ('Clean Code', 'SE', 2), ('Designing Data-Intensive Applications', 'Systems', 4);
INSERT INTO Book_Loan (member_id, book_id, issued_on, due_date, returned_on) VALUES (1, 1, '2026-12-01', '2026-12-22', NULL), (2, 2, '2026-12-05', '2026-12-26', '2026-12-18');

CREATE VIEW v_issued_books AS
SELECT bl.loan_id, m.full_name AS member_name, m.email, b.title AS book_title, bl.issued_on, bl.due_date
FROM Book_Loan bl JOIN Member m ON m.member_id = bl.member_id JOIN Book b ON b.book_id = bl.book_id WHERE bl.returned_on IS NULL;

EXPLAIN SELECT * FROM Book_Loan WHERE due_date < '2026-12-25';
CREATE INDEX idx_book_loan_due_date ON Book_Loan(due_date);
EXPLAIN SELECT * FROM Book_Loan WHERE due_date < '2026-12-25';

SELECT book_id FROM Book_Loan WHERE member_id = 1 UNION SELECT book_id FROM Book_Loan WHERE member_id = 2;
SELECT book_id FROM Book_Loan WHERE member_id = 1 INTERSECT SELECT book_id FROM Book_Loan WHERE member_id = 1;
SELECT book_id FROM Book EXCEPT SELECT book_id FROM Book_Loan;

BEGIN;
UPDATE Book SET copies_qty = copies_qty - 1 WHERE book_id = 3 AND copies_qty > 0;
INSERT INTO Book_Loan (member_id, book_id, due_date) VALUES (1, 3, '2027-01-10');
COMMIT;
