/*
Name: Arju Rahangdale
Roll Number: RU-25-10012
Unit Number: Unit 5
Question Number: Q5.2
Practical Title: Automated Audit Trail Using Triggers
*/
DROP SCHEMA IF EXISTS u5_q5_2 CASCADE;
CREATE SCHEMA u5_q5_2;
SET search_path TO u5_q5_2;

CREATE TABLE Product (product_id SERIAL PRIMARY KEY, product_name VARCHAR(120) NOT NULL, price NUMERIC(10, 2) NOT NULL CHECK (price >= 0), stock_qty INT NOT NULL CHECK (stock_qty >= 0));
CREATE TABLE Product_Audit (audit_id SERIAL PRIMARY KEY, product_id INT, operation VARCHAR(10) NOT NULL, old_price NUMERIC(10, 2), new_price NUMERIC(10, 2), old_stock INT, new_stock INT, db_user VARCHAR(100) NOT NULL, changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP);

CREATE OR REPLACE FUNCTION fn_audit_product() RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN
    IF TG_OP = 'UPDATE' THEN
        INSERT INTO Product_Audit (product_id, operation, old_price, new_price, old_stock, new_stock, db_user)
        VALUES (OLD.product_id, 'UPDATE', OLD.price, NEW.price, OLD.stock_qty, NEW.stock_qty, CURRENT_USER);
        RETURN NEW;
    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO Product_Audit (product_id, operation, old_price, new_price, old_stock, new_stock, db_user)
        VALUES (OLD.product_id, 'DELETE', OLD.price, NULL, OLD.stock_qty, NULL, CURRENT_USER);
        RETURN OLD;
    END IF;
    RETURN NULL;
END; $$;

CREATE TRIGGER trg_audit_product AFTER UPDATE OR DELETE ON Product FOR EACH ROW EXECUTE FUNCTION fn_audit_product();
INSERT INTO Product (product_name, price, stock_qty) VALUES ('USB-C Hub', 1999.00, 25);
UPDATE Product SET price = 1799.00, stock_qty = 20 WHERE product_id = 1;
DELETE FROM Product WHERE product_id = 1;
SELECT * FROM Product_Audit;
