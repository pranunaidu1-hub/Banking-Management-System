USE banking_management_system;

DROP PROCEDURE IF EXISTS sp_deposit;
DROP PROCEDURE IF EXISTS sp_withdraw;
DROP PROCEDURE IF EXISTS sp_transfer;

DELIMITER $$

CREATE PROCEDURE sp_deposit(
    IN p_account_id BIGINT,
    IN p_amount DECIMAL(15,2),
    IN p_reference VARCHAR(36)
)
BEGIN
    DECLARE v_status VARCHAR(10);
    SELECT account_status INTO v_status
    FROM accounts WHERE account_id = p_account_id FOR UPDATE;

    IF v_status IS NULL OR v_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Account does not exist or is not active';
    END IF;
    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Amount must be greater than zero';
    END IF;

    INSERT INTO transactions
      (transaction_ref,account_id,transaction_type,amount,transaction_status,description)
    VALUES
      (p_reference,p_account_id,'DEPOSIT',p_amount,'SUCCESS','Deposit via stored procedure');
END$$

CREATE PROCEDURE sp_withdraw(
    IN p_account_id BIGINT,
    IN p_amount DECIMAL(15,2),
    IN p_reference VARCHAR(36)
)
BEGIN
    DECLARE v_balance DECIMAL(15,2);
    DECLARE v_status VARCHAR(10);
    SELECT balance, account_status INTO v_balance, v_status
    FROM accounts WHERE account_id = p_account_id FOR UPDATE;

    IF v_status IS NULL OR v_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Account does not exist or is not active';
    END IF;
    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Amount must be greater than zero';
    END IF;
    IF v_balance < p_amount THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Insufficient funds';
    END IF;

    INSERT INTO transactions
      (transaction_ref,account_id,transaction_type,amount,transaction_status,description)
    VALUES
      (p_reference,p_account_id,'WITHDRAWAL',p_amount,'SUCCESS','Withdrawal via stored procedure');
END$$

CREATE PROCEDURE sp_transfer(
    IN p_source_account_id BIGINT,
    IN p_destination_account_id BIGINT,
    IN p_amount DECIMAL(15,2),
    IN p_reference VARCHAR(36)
)
BEGIN
    DECLARE v_source_balance DECIMAL(15,2);
    DECLARE v_source_status VARCHAR(10);
    DECLARE v_destination_status VARCHAR(10);

    IF p_source_account_id = p_destination_account_id THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Source and destination must differ';
    END IF;
    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Amount must be greater than zero';
    END IF;

    SELECT balance, account_status INTO v_source_balance, v_source_status
    FROM accounts WHERE account_id = p_source_account_id FOR UPDATE;
    SELECT account_status INTO v_destination_status
    FROM accounts WHERE account_id = p_destination_account_id FOR UPDATE;

    IF v_source_status IS NULL OR v_source_status <> 'ACTIVE'
       OR v_destination_status IS NULL OR v_destination_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Both accounts must exist and be active';
    END IF;
    IF v_source_balance < p_amount THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Insufficient funds';
    END IF;

    INSERT INTO transactions
      (transaction_ref,account_id,related_account_id,transaction_type,amount,transaction_status,description)
    VALUES
      (p_reference,p_source_account_id,p_destination_account_id,
       'TRANSFER',p_amount,'SUCCESS','Transfer via stored procedure');
END$$

DELIMITER ;

-- Example calls (use unique references each time):
-- CALL sp_deposit(1, 500.00, 'TXN-DEMO-DEP-001');
-- CALL sp_withdraw(1, 200.00, 'TXN-DEMO-WD-001');
-- CALL sp_transfer(1, 2, 100.00, 'TXN-DEMO-TR-001');
