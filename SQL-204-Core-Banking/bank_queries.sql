-- ==========================================
-- SQL-204: CORE BANKING LEDGER
-- FILE 2: bank_queries.sql
-- ==========================================

USE core_banking;


-- ==========================================
-- TASK 1: RUNNING BALANCE FOR EVERY ACCOUNT
-- ==========================================

SELECT
    txn_id,
    account_no,
    txn_type,
    amount,
    txn_time,

    SUM(
        CASE
            WHEN txn_type = 'CREDIT' THEN amount
            WHEN txn_type = 'DEBIT' THEN -amount
        END
    ) OVER (
        PARTITION BY account_no
        ORDER BY txn_time, txn_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_balance

FROM transactions

ORDER BY account_no, txn_time, txn_id;


-- ==========================================
-- TASK 2: CURRENT BALANCE OF EACH ACCOUNT
-- ==========================================

SELECT
    a.account_no,
    a.holder,
    a.account_type,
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
    a.account_type,
    a.min_balance

ORDER BY a.account_no;


-- ==========================================
-- TASK 3: ACCOUNTS BELOW MINIMUM BALANCE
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

HAVING current_balance < a.min_balance

ORDER BY a.account_no;


-- ==========================================
-- TASK 4: MONTHLY SUMMARY PER ACCOUNT
-- ==========================================

SELECT
    account_no,

    DATE_FORMAT(txn_time, '%Y-%m') AS transaction_month,

    SUM(
        CASE
            WHEN txn_type = 'CREDIT' THEN amount
            ELSE 0
        END
    ) AS total_credit,

    SUM(
        CASE
            WHEN txn_type = 'DEBIT' THEN amount
            ELSE 0
        END
    ) AS total_debit,

    SUM(
        CASE
            WHEN txn_type = 'CREDIT' THEN amount
            WHEN txn_type = 'DEBIT' THEN -amount
        END
    ) AS net_amount

FROM transactions

GROUP BY
    account_no,
    DATE_FORMAT(txn_time, '%Y-%m')

ORDER BY
    account_no,
    transaction_month;
