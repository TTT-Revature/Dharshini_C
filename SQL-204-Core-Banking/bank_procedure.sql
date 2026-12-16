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

    IF p_amount IS NULL OR p_amount <= 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Amount must be greater than zero';

    END IF;


    IF p_from_acc IS NULL OR p_to_acc IS NULL
       OR p_from_acc = p_to_acc THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid source or destination account';

    END IF;

    -- STEP 2: START TRANSACTION

    START TRANSACTION;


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


    SELECT min_balance
    INTO v_min_balance

    FROM accounts

    WHERE account_no = p_from_acc;


    IF v_balance - p_amount < v_min_balance THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Insufficient balance or minimum balance violation';

    END IF;

    INSERT INTO transactions
    (account_no, txn_type, amount, txn_time)

    VALUES
    (p_from_acc, 'DEBIT', p_amount, NOW());


    INSERT INTO transactions
    (account_no, txn_type, amount, txn_time)

    VALUES
    (p_to_acc, 'CREDIT', p_amount, NOW());


    COMMIT;

END //

DELIMITER ;


CALL sp_transfer('AC101', 'AC102', 1000);


CALL sp_transfer('AC103', 'AC101', 1);


SELECT *
FROM transactions
ORDER BY txn_id;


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
