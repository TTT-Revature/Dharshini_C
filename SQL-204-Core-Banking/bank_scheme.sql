-- 1. Create database
CREATE DATABASE core_banking;

USE core_banking;

-- 2. Create accounts table
CREATE TABLE accounts (
    account_no VARCHAR(10) PRIMARY KEY,
    holder VARCHAR(100) NOT NULL,
    account_type VARCHAR(20) NOT NULL,
    opened_on DATE NOT NULL,
    min_balance DECIMAL(12,2) NOT NULL,

    CONSTRAINT chk_account_type
    CHECK (account_type IN ('SAVINGS', 'CURRENT')),

    CONSTRAINT chk_min_balance
    CHECK (min_balance >= 0)
) ENGINE = InnoDB;


-- 3. Create transactions table
CREATE TABLE transactions (
    txn_id INT AUTO_INCREMENT PRIMARY KEY,
    account_no VARCHAR(10) NOT NULL,
    txn_type VARCHAR(10) NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    txn_time DATETIME NOT NULL,

    CONSTRAINT chk_amount
    CHECK (amount > 0),

    CONSTRAINT chk_txn_type
    CHECK (txn_type IN ('CREDIT', 'DEBIT')),

    CONSTRAINT fk_account
    FOREIGN KEY (account_no)
    REFERENCES accounts(account_no)
) ENGINE = InnoDB;


-- 4. Insert account records
INSERT INTO accounts
(account_no, holder, account_type, opened_on, min_balance)
VALUES
('AC101', 'Meera', 'SAVINGS', '2024-04-01', 1000),
('AC102', 'Sanjay', 'SAVINGS', '2025-01-15', 1000),
('AC103', 'Bharath Traders', 'CURRENT', '2023-08-10', 5000),
('AC104', 'Nirmala', 'SAVINGS', '2026-06-20', 1000);


-- 5. Insert transaction records
INSERT INTO transactions
(txn_id, account_no, txn_type, amount, txn_time)
VALUES
(1, 'AC101', 'CREDIT', 20000, '2026-10-01 10:00:00'),
(2, 'AC102', 'CREDIT', 5000, '2026-10-02 11:00:00'),
(3, 'AC103', 'CREDIT', 50000, '2026-10-03 09:30:00'),
(4, 'AC101', 'DEBIT', 4500, '2026-10-15 14:00:00'),
(5, 'AC103', 'DEBIT', 47000, '2026-11-05 16:20:00'),
(6, 'AC102', 'DEBIT', 4200, '2026-11-10 12:00:00'),
(7, 'AC104', 'CREDIT', 3000, '2026-11-12 10:10:00'),
(8, 'AC101', 'DEBIT', 2500, '2026-12-01 18:45:00'),
(9, 'AC104', 'DEBIT', 500, '2026-12-03 13:00:00');


-- 6. Verify inserted data
SELECT * FROM accounts;

SELECT * FROM transactions;
