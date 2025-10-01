show databases;
use sakila_mini;  -- selecting the schema
show tables;
-- select * from customer;

drop function if exists GetCustomerTotalPayments;
DELIMITER $$

CREATE FUNCTION GetCustomerTotalPayments(customer_id_param INT)
RETURNS DECIMAL(8,2)
READS SQL DATA
DETERMINISTIC
BEGIN
    DECLARE total_payments DECIMAL(8,2) DEFAULT 0.00;
    
    SELECT COALESCE(SUM(p.amount), 0.00) INTO total_payments
    FROM payment p
    INNER JOIN rental r ON p.rental_id = r.rental_id
    WHERE r.customer_id = customer_id_param;
    
    RETURN total_payments;
END$$

DELIMITER ;
SELECT 
    customer_id,
    first_name,
    last_name,
    GetCustomerTotalPayments(customer_id) AS total_payments
FROM customer
ORDER BY total_payments DESC;
