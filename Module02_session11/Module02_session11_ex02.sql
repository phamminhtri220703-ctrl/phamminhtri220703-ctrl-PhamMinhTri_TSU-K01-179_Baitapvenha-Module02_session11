CREATE TABLE accounts(
  id INT PRIMARY KEY AUTO_INCREMENT,
  customers_name VARCHAR(100) NOT NULL,
  balances DECIMAL(10,2)
);

INSERT INTO accounts(customers_name, balances)
VALUES ('THUONG', 5000000);

DELIMITER $$

CREATE PROCEDURE withdraw_money(
    IN p_account_id INT, 
    IN p_amount DECIMAL(10,2)
)
BEGIN 
    DECLARE so_du_sau_khi_tru DECIMAL(10,2);
    
    START TRANSACTION;
    
    UPDATE accounts 
    SET balances = balances - p_amount 
    WHERE id = p_account_id;
    
    SELECT balances INTO so_du_sau_khi_tru
    FROM accounts
    WHERE id = p_account_id;
    
    IF so_du_sau_khi_tru < 0 THEN
        ROLLBACK;
        SELECT 'Giao dịch thất bại! Số dư không đủ. Tài khoản vẫn giữ nguyên.' AS message;
    ELSE
        COMMIT;
        SELECT 'Rút tiền thành công!' AS message;
    END IF;
END $$

DELIMITER ;

SELECT * FROM accounts