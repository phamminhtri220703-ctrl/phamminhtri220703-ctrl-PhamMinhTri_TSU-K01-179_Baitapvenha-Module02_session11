CREATE TABLE accounts(
  account_id INT PRIMARY KEY ,
  customer_name VARCHAR(100),
  balance DECIMAL(10,2)
);

INSERT INTO accounts(account_id, customer_name, balance)
VALUES (4, 'A', 2000000),
(5, 'B', 0);

DELIMITER $$
CREATE PROCEDURE transfer_money(IN p_sender_id INT, IN p_receiver_id INT, IN p_amount DECIMAL(10,2))
BEGIN 
     DECLARE SO_DU_NGUOI_GUI DECIMAL(10,2);
     DECLARE EXIT HANDLER FOR SQLEXCEPTION
     BEGIN 
          ROLLBACK;
          SELECT 'GIAO DICH THAT BAI' AS MESSAGE;
	END;
    
    START TRANSACTION ;
    
    SELECT balance INTO SO_DU_NGUOI_GUI
    FROM accounts 
    WHERE account_id = p_sender_id;
    
    IF SO_DU_NGUOI_GUI >= p_amount THEN 
      UPDATE accounts 
      SET balance = balance - p_amount
      WHERE account_id = p_sender_id;
      
      UPDATE accounts 
      SET balance = balance + p_amount
      WHERE account_id = p_receiver_id;
      
      COMMIT;
      SELECT 'CHUYEN TIEN THANH CONG' AS MESSAGE;
      
	ELSE 
       ROLLBACK;
       SELECT'GIAO DICH THAT BAI! KHONG DU SO DU' AS MESSAGE;
	END IF;
END $$

DELIMITER ;

CALL transfer_money (4, 5, 300000);

SELECT * FROM accounts
    
	