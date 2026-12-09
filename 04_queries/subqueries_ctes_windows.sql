USE banking_management_system;

-- 1. Accounts with balances above the average.
SELECT account_number, balance
FROM accounts
WHERE balance > (SELECT AVG(balance) FROM accounts);

-- 2. Customers who have at least one loan.
SELECT customer_id, first_name, last_name
FROM customers c
WHERE EXISTS (
    SELECT 1 FROM loans l WHERE l.customer_id = c.customer_id
);

-- 3. CTE: total successful transactions per account.
WITH account_totals AS (
    SELECT account_id, SUM(amount) AS successful_transaction_value
    FROM transactions
    WHERE transaction_status = 'SUCCESS'
    GROUP BY account_id
)
SELECT a.account_number, COALESCE(at.successful_transaction_value,0) AS total_value
FROM accounts a
LEFT JOIN account_totals at ON at.account_id = a.account_id;

-- 4. Window function: rank accounts by balance.
SELECT account_number, balance,
       DENSE_RANK() OVER (ORDER BY balance DESC) AS balance_rank
FROM accounts;

-- 5. Window function: running total of successful transactions per account.
SELECT account_id, transaction_date, amount,
       SUM(amount) OVER (
         PARTITION BY account_id
         ORDER BY transaction_date, transaction_id
         ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS running_transaction_total
FROM transactions
WHERE transaction_status = 'SUCCESS';

-- 6. Second-highest distinct account balance.
SELECT MAX(balance) AS second_highest_balance
FROM accounts
WHERE balance < (SELECT MAX(balance) FROM accounts);
