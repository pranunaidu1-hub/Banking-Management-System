USE banking_management_system;

-- Indexes for common joins and filters.
CREATE INDEX idx_customers_branch ON customers(branch_id);
CREATE INDEX idx_accounts_customer ON accounts(customer_id);
CREATE INDEX idx_accounts_branch_status ON accounts(branch_id, account_status);
CREATE INDEX idx_transactions_account_date ON transactions(account_id, transaction_date);
CREATE INDEX idx_transactions_status_date ON transactions(transaction_status, transaction_date);
CREATE INDEX idx_loans_customer_status ON loans(customer_id, loan_status);
CREATE INDEX idx_loan_payments_loan_date ON loan_payments(loan_id, payment_date);

-- Inspect the query plan. Compare before and after creating relevant indexes.
EXPLAIN
SELECT transaction_id, amount, transaction_date
FROM transactions
WHERE account_id = 1
  AND transaction_date >= '2025-01-01'
ORDER BY transaction_date;

-- Show indexes on a table.
SHOW INDEX FROM transactions;
