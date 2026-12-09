USE banking_management_system;

DROP TRIGGER IF EXISTS trg_apply_successful_transaction;

DELIMITER $$

CREATE TRIGGER trg_apply_successful_transaction
AFTER INSERT ON transactions
FOR EACH ROW
BEGIN
    IF NEW.transaction_status = 'SUCCESS' THEN
        IF NEW.transaction_type = 'DEPOSIT' THEN
            UPDATE accounts
            SET balance = balance + NEW.amount
            WHERE account_id = NEW.account_id;

        ELSEIF NEW.transaction_type = 'WITHDRAWAL' THEN
            UPDATE accounts
            SET balance = balance - NEW.amount
            WHERE account_id = NEW.account_id;

        ELSEIF NEW.transaction_type = 'TRANSFER' THEN
            -- Both updates are part of the same statement transaction.
            UPDATE accounts
            SET balance = balance - NEW.amount
            WHERE account_id = NEW.account_id;

            UPDATE accounts
            SET balance = balance + NEW.amount
            WHERE account_id = NEW.related_account_id;
        END IF;
    END IF;
END$$

DELIMITER ;

-- The trigger is invoked automatically when a transaction row is inserted.
-- Test using the stored procedures after loading the sample data.
