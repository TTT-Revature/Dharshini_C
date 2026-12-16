-- ==========================================
-- SQL-204: CORE BANKING LEDGER
-- FILE 3: bank_procedure.sql
-- ==========================================

USE core_banking;

-- Remove old procedure if it exists
DROP PROCEDURE IF EXISTS sp_transfer;

DELIMITER //

CREATE PROCEDURE sp_transfer(
    IN p_from_acc VARCHAR(10),
    IN p_to_acc VARCHAR(10),
    IN p_amount DECIMAL(12,2)
)

BEGIN

    -- Variables
    DECLARE v_balance DECIMAL(12,2);
    DECLARE v_min_balance DECIMAL(12,2);
    DECLARE v_locked_acc VARCHAR(10);

    -- Handle missing accounts
    DECLARE EXIT HANDLER FOR NOT FOUND
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Source or destination account does not exist';
    END;

    -- Handle other SQL errors
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;


    -- ======================================
    -- STEP 1: VALIDATE INPUT
    -- ======================================

    IF p_amount IS NULL OR p_amount <= 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Amount must be greater than zero';

    END IF;


    IF p_from_acc IS NULL OR p_to_acc IS NULL
       OR p_from_acc = p_to_acc THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid source or destination account';

    END IF;


    -- ======================================
    -- STEP 2: START TRANSACTION
    -- ======================================

    START TRANSACTION;


    -- ======================================
    -- STEP 3: LOCK BOTH ACCOUNT RECORDS
    -- Lock in consistent order to reduce
    -- deadlock possibilities.
    -- ======================================

    IF p_from_acc < p_to_acc THEN

        SELECT account_no
        INTO v_locked_acc
        FROM accounts
        WHERE account_no = p_from_acc
        FOR UPDATE;

        SELECT account_no
        INTO v_locked_acc
        FROM accounts
        WHERE account_no = p_to_acc
        FOR UPDATE;

    ELSE

        SELECT account_no
        INTO v_locked_acc
        FROM accounts
        WHERE account_no = p_to_acc
        FOR UPDATE;

        SELECT account_no
        INTO v_locked_acc
        FROM accounts
        WHERE account_no = p_from_acc
        FOR UPDATE;

    END IF;


    -- ======================================
    -- STEP 4: CALCULATE SENDER BALANCE
    -- ======================================

    SELECT
        COALESCE(
            SUM(
                CASE
                    WHEN txn_type = 'CREDIT' THEN amount
                    WHEN txn_type = 'DEBIT' THEN -amount
                END
            ), 0
        )
    INTO v_balance

    FROM transactions

    WHERE account_no = p_from_acc;


    -- ======================================
    -- STEP 5: GET MINIMUM BALANCE
    -- ======================================

    SELECT min_balance
    INTO v_min_balance

    FROM accounts

    WHERE account_no = p_from_acc;


    -- ======================================
    -- STEP 6: CHECK SUFFICIENT BALANCE
    -- ======================================

    IF v_balance - p_amount < v_min_balance THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Insufficient balance or minimum balance violation';

    END IF;


    -- ======================================
    -- STEP 7: INSERT DEBIT TRANSACTION
    -- ======================================

    INSERT INTO transactions
    (account_no, txn_type, amount, txn_time)

    VALUES
    (p_from_acc, 'DEBIT', p_amount, NOW());


    -- ======================================
    -- STEP 8: INSERT CREDIT TRANSACTION
    -- ======================================

    INSERT INTO transactions
    (account_no, txn_type, amount, txn_time)

    VALUES
    (p_to_acc, 'CREDIT', p_amount, NOW());


    -- ======================================
    -- STEP 9: COMMIT TRANSACTION
    -- ======================================

    COMMIT;

END //

DELIMITER ;


-- ==========================================
-- TEST 1: SUCCESSFUL TRANSFER
-- Meera transfers 1000 to Sanjay
-- ==========================================

CALL sp_transfer('AC101', 'AC102', 1000);


-- ==========================================
-- TEST 2: FAILED TRANSFER
-- Bharath Traders has only 3000.
-- Minimum balance is 5000.
-- ==========================================

CALL sp_transfer('AC103', 'AC101', 1);


-- ==========================================
-- STEP 10: VERIFY TRANSACTIONS
-- ==========================================

SELECT *
FROM transactions
ORDER BY txn_id;


-- ==========================================
-- STEP 11: VERIFY CURRENT BALANCES
-- ==========================================

SELECT
    a.account_no,
    a.holder,
    a.min_balance,

    COALESCE(
        SUM(
            CASE
                WHEN t.txn_type = 'CREDIT' THEN t.amount
                WHEN t.txn_type = 'DEBIT' THEN -t.amount
            END
        ), 0
    ) AS current_balance

FROM accounts a

LEFT JOIN transactions t
ON a.account_no = t.account_no

GROUP BY
    a.account_no,
    a.holder,
    a.min_balance

ORDER BY a.account_no;
