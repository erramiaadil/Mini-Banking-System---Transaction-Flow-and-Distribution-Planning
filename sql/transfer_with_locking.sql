-- MySQL 8+
-- Example of a money transfer using pessimistic locking.
--
-- Account 1: source account
-- Account 2: destination account
-- Transfer amount: 200.00

START TRANSACTION;

-- Lock both accounts before reading/updating their balances.
-- Lock rows in a consistent account_id order to reduce deadlock risk.
SELECT account_id, balance
FROM accounts
WHERE account_id IN (1, 2)
ORDER BY account_id
FOR UPDATE;

-- Verify the source account has sufficient funds.
-- The application should check the returned balance before continuing.

UPDATE accounts
SET balance = balance - 200.00
WHERE account_id = 1
  AND balance >= 200.00;

-- The application should verify that exactly one source row was updated.
-- If not, ROLLBACK.

UPDATE accounts
SET balance = balance + 200.00
WHERE account_id = 2;

-- Record the transfer in a transaction-history table in a real system.
-- Example:
-- INSERT INTO transactions (source_account_id, destination_account_id, amount)
-- VALUES (1, 2, 200.00);

COMMIT;

-- If any validation or update fails:
-- ROLLBACK;
