USE banking_management_system;

-- 1. Display all customers.
SELECT * FROM customers;

-- 2. Find active savings accounts.
SELECT account_number, customer_id, balance
FROM accounts
WHERE account_type = 'SAVINGS' AND account_status = 'ACTIVE';

-- 3. Find accounts with a balance greater than 30,000.
SELECT account_number, balance
FROM accounts
WHERE balance > 30000
ORDER BY balance DESC;

-- 4. Update a customer's address (example; change the ID as needed).
-- UPDATE customers SET address = 'Bengaluru, Karnataka' WHERE customer_id = 1;

-- 5. Count customers in each branch.
SELECT branch_id, COUNT(*) AS customer_count
FROM customers
GROUP BY branch_id;

-- 6. Find the highest account balance.
SELECT MAX(balance) AS highest_balance FROM accounts;

-- 7. Find transactions in a date range.
SELECT *
FROM transactions
WHERE transaction_date >= '2025-01-01'
  AND transaction_date < '2025-03-01'
ORDER BY transaction_date;

-- 8. Find customers whose first name starts with A.
SELECT * FROM customers WHERE first_name LIKE 'A%';
