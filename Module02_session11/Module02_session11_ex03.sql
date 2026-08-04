CREATE TABLE accounts(
  account_id INT PRIMARY KEY AUTO_INCREMENT,
  customer_name VARCHAR(100),
  balance DECIMAL(10,2)
);

INSERT INTO accounts (customer_name, balance)
VALUES
('THUONG', 1000000),
('TRI', 2000000),
('THAI', 3000000);
       

CREATE TABLE transactions(
  transaction_id INT PRIMARY KEY AUTO_INCREMENT,
  account_id INT,
  amount DECIMAL(10,2),
  log_message VARCHAR(100),
  transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE transactions
ADD FOREIGN KEY (account_id) REFERENCES accounts(account_id);

DELIMITER $$ 
CREATE PROCEDURE deposit_with_logging (IN p_account_id INT , IN p_amount DECIMAL(10,2))
BEGIN 
     DECLARE EXIT HANDLER FOR SQLEXCEPTION
     BEGIN 
          ROLLBACK;
          SELECT 'GIAO DICH THAT BAI!' AS message;
	 END;
     START TRANSACTION;
     
     UPDATE accounts
     SET balance = balance + p_amount
     WHERE account_id = p_account_id;
     
     INSERT INTO transactions(account_id, amount, log_message)
     VALUES (p_account_id, p_amount, 'NAP TIEN VAO TAI KHOAN');
     
     COMMIT;
     SELECT 'NAP TIEN THANH CONG' AS MESSAGE;
	
END $$
DELIMITER ;

CALL deposit_with_logging (3, 1000000);

SELECT * FROM accounts 
WHERE account_id = 3;

SELECT * FROM transactions;


