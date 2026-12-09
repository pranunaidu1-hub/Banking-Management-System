USE banking_management_system;

-- 1. Total active customer accounts and total balances.
SELECT COUNT(*) AS active_account_count,
       COALESCE(SUM(balance),0) AS total_active_balance
FROM accounts
WHERE account_status = 'ACTIVE';

-- 2. Monthly successful transaction volume.
SELECT DATE_FORMAT(transaction_date,'%Y-%m') AS transaction_month,
       COUNT(*) AS transaction_count,
       SUM(amount) AS total_amount
FROM transactions
WHERE transaction_status = 'SUCCESS'
GROUP BY DATE_FORMAT(transaction_date,'%Y-%m')
ORDER BY transaction_month;

-- 3. Top five customers by combined account balance.
SELECT c.customer_id, CONCAT(c.first_name,' ',c.last_name) AS customer_name,
       SUM(a.balance) AS total_balance
FROM customers c
JOIN accounts a ON a.customer_id = c.customer_id
GROUP BY c.customer_id, customer_name
ORDER BY total_balance DESC
LIMIT 5;

-- 4. Loan portfolio by status.
SELECT loan_status, COUNT(*) AS loan_count,
       SUM(loan_amount) AS total_loan_amount
FROM loans
GROUP BY loan_status;

-- 5. Successful loan repayments by loan.
SELECT l.loan_id, c.first_name, c.last_name,
       l.loan_amount,
       COALESCE(SUM(CASE WHEN lp.payment_status='SUCCESS'
                         THEN lp.payment_amount ELSE 0 END),0) AS amount_repaid
FROM loans l
JOIN customers c ON c.customer_id = l.customer_id
LEFT JOIN loan_payments lp ON lp.loan_id = l.loan_id
GROUP BY l.loan_id, c.first_name, c.last_name, l.loan_amount
ORDER BY l.loan_id;

-- 6. Employees earning above their branch's average salary.
SELECT e.employee_name, e.designation, e.salary, b.branch_name
FROM employees e
JOIN branches b ON b.branch_id = e.branch_id
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.branch_id = e.branch_id
);
