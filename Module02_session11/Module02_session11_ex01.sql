CREATE TABLE accounts(
  account_id INT PRIMARY KEY AUTO_INCREMENT,
  balance DECIMAL(10,2)
);

INSERT INTO accounts (balance)
VALUES 
(5000000),
(3000000),
(7500000),
(2000000),
(1000000),
(4500000),
(6000000),
(2500000),
(8000000),
(3500000);

START TRANSACTION;

UPDATE accounts
SET balance = balance + 1000000
WHERE account_id = 1;

COMMIT;

SELECT balance FROM accounts WHERE account_id = 1