-- Requesito previo: Crear una nueva tabla con al menos 1 millon de registros
--DROP TABLE IF EXISTS payment_big;
--CREATE TABLE payment_big AS SELECT * FROM payment;

--INSERT INTO payment_big SELECT * FROM payment_big;

--SELECT COUNT(*) FROM payment_big;


-- Demo Practica (El "Peor" Caso)
--EXPLAIN ANALYZE
--SELECT * FROM payment_big WHERE customer_id = 120;


-- Creacion de el indice
--CREATE INDEX idx_customer_id_big ON payment_big(customer_id);

--EXPLAIN ANALYZE
--SELECT * FROM payment_big WHERE customer_id = 120;

-- Creacion del indice compuesto
--CREATE INDEX idx_customer_staff_big ON payment_big(customer_id, staff_id);

--EXPLAIN ANALYZE 
--SELECT * FROM payment_big WHERE customer_id = 120 AND staff_id = 1;

--EXPLAIN ANALYZE 
--SELECT * FROM payment_big WHERE staff_id = 1;

--Covering Index
--CREATE INDEX idx_covering_customer_id ON payment_big(customer_id,staff_id) INCLUDE (amount);

--EXPLAIN ANALYZE 
--SELECT amount FROM payment_big WHERE customer_id = 120 AND staff_id = 1;

--EXPLAIN ANALYZE 
--SELECT customer_id, staff_id,amount FROM payment_big WHERE customer_id = 120;

EXPLAIN ANALYZE
INSERT INTO payment_big (payment_id, customer_id, staff_id, rental_id, amount, payment_date)
SELECT payment_id, customer_id, staff_id, rental_id, amount, payment_date
FROM payment
LIMIT 50000;

DROP INDEX idx_customer_staff_big;
DROP INDEX idx_customer_id_big;
DROP INDEX idx_customer_id;