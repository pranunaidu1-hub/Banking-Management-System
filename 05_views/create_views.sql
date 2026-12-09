USE banking_management_system;

CREATE OR REPLACE VIEW vw_customer_accounts AS
SELECT c.customer_id,
       CONCAT(c.first_name,' ',c.last_name) AS customer_name,
       c.email, c.phone, b.branch_name,
       a.account_number, a.account_type, a.balance, a.account_status
FROM customers c
JOIN branches b ON b.branch_id = c.branch_id
LEFT JOIN accounts a ON a.customer_id = c.customer_id;

CREATE OR REPLACE VIEW vw_branch_summary AS
SELECT b.branch_id, b.branch_name, b.city,
       COUNT(DISTINCT c.customer_id) AS customer_count,
       COUNT(DISTINCT a.account_id) AS account_count,
       COALESCE(SUM(a.balance),0) AS total_account_balance
FROM branches b
LEFT JOIN customers c ON c.branch_id = b.branch_id
LEFT JOIN accounts a ON a.branch_id = b.branch_id
GROUP BY b.branch_id, b.branch_name, b.city;

SELECT * FROM vw_customer_accounts;
SELECT * FROM vw_branch_summary;
