USE banking_management_system;

-- 1. Customers with their branch names.
SELECT c.customer_id, CONCAT(c.first_name,' ',c.last_name) AS customer_name,
       b.branch_name, b.city
FROM customers c
INNER JOIN branches b ON b.branch_id = c.branch_id;

-- 2. All customers and any accounts they own (includes customers without accounts).
SELECT c.customer_id, c.first_name, c.last_name,
       a.account_number, a.balance
FROM customers c
LEFT JOIN accounts a ON a.customer_id = c.customer_id;

-- 3. Account transaction history.
SELECT a.account_number, t.transaction_ref, t.transaction_type,
       t.amount, t.transaction_status, t.transaction_date
FROM accounts a
JOIN transactions t ON t.account_id = a.account_id
ORDER BY t.transaction_date DESC;

-- 4. Total successful transaction value by transaction type.
SELECT transaction_type, SUM(amount) AS total_amount, COUNT(*) AS transaction_count
FROM transactions
WHERE transaction_status = 'SUCCESS'
GROUP BY transaction_type;

-- 5. Branch-wise total account balances.
SELECT b.branch_name, SUM(a.balance) AS total_balance
FROM branches b
JOIN accounts a ON a.branch_id = b.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY total_balance DESC;

-- 6. Customers with approved loans.
SELECT c.customer_id, c.first_name, c.last_name,
       l.loan_amount, l.interest_rate
FROM customers c
JOIN loans l ON l.customer_id = c.customer_id
WHERE l.loan_status = 'APPROVED';

-- 7. Self join: transfers and destination account numbers.
SELECT t.transaction_ref, src.account_number AS source_account,
       dest.account_number AS destination_account, t.amount
FROM transactions t
JOIN accounts src ON src.account_id = t.account_id
JOIN accounts dest ON dest.account_id = t.related_account_id
WHERE t.transaction_type = 'TRANSFER';
