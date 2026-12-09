USE banking_management_system;

INSERT INTO branches (branch_name, city, ifsc_code) VALUES
('MG Road Branch','Bengaluru','BANK0000001'),
('Jayanagar Branch','Bengaluru','BANK0000002'),
('Mysuru Main Branch','Mysuru','BANK0000003');

INSERT INTO customers (first_name,last_name,email,phone,address,branch_id) VALUES
('Aarav','Sharma','aarav.sharma@example.com','9000000001','Bengaluru',1),
('Diya','Rao','diya.rao@example.com','9000000002','Bengaluru',2),
('Kabir','Patel','kabir.patel@example.com','9000000003','Mysuru',3),
('Ananya','Iyer','ananya.iyer@example.com','9000000004','Bengaluru',1),
('Ishaan','Kumar','ishaan.kumar@example.com','9000000005','Mysuru',3),
('Meera','Nair','meera.nair@example.com','9000000006','Bengaluru',2),
('Rohan','Das','rohan.das@example.com','9000000007','Bengaluru',1),
('Sara','Khan','sara.khan@example.com','9000000008','Mysuru',3);

INSERT INTO employees (employee_name,designation,salary,branch_id,hire_date) VALUES
('Nisha Menon','Branch Manager',65000,1,'2021-04-12'),
('Arjun Rao','Relationship Manager',42000,1,'2022-08-01'),
('Kavya Shetty','Branch Manager',63000,2,'2020-11-15'),
('Rahul Jain','Cashier',30000,2,'2023-02-10'),
('Pooja Hegde','Branch Manager',61000,3,'2021-07-20');

INSERT INTO accounts (customer_id,branch_id,account_number,account_type,balance) VALUES
(1,1,'100000000001','SAVINGS',25000.00),
(2,2,'100000000002','SAVINGS',42000.00),
(3,3,'100000000003','CURRENT',85000.00),
(4,1,'100000000004','SAVINGS',15000.00),
(5,3,'100000000005','CURRENT',62000.00),
(6,2,'100000000006','SAVINGS',33000.00),
(7,1,'100000000007','SAVINGS',18000.00),
(8,3,'100000000008','SAVINGS',51000.00);

INSERT INTO transactions
(transaction_ref,account_id,related_account_id,transaction_type,amount,transaction_status,description,transaction_date) VALUES
('TXN-SEED-0001',1,NULL,'DEPOSIT',5000,'SUCCESS','Opening sample deposit','2025-01-05 10:00:00'),
('TXN-SEED-0002',2,NULL,'WITHDRAWAL',2000,'SUCCESS','Sample cash withdrawal','2025-01-06 11:00:00'),
('TXN-SEED-0003',3,NULL,'DEPOSIT',10000,'SUCCESS','Sample deposit','2025-01-07 12:00:00'),
('TXN-SEED-0004',4,NULL,'DEPOSIT',3000,'FAILED','Failed sample deposit','2025-01-08 09:00:00'),
('TXN-SEED-0005',5,NULL,'WITHDRAWAL',5000,'SUCCESS','Sample withdrawal','2025-01-09 14:00:00'),
('TXN-SEED-0006',6,NULL,'DEPOSIT',2500,'SUCCESS','Sample deposit','2025-02-01 10:30:00'),
('TXN-SEED-0007',7,NULL,'WITHDRAWAL',1000,'SUCCESS','Sample withdrawal','2025-02-03 15:00:00'),
('TXN-SEED-0008',8,NULL,'DEPOSIT',7000,'PENDING','Pending sample deposit','2025-02-05 16:00:00');

INSERT INTO loans (customer_id,branch_id,loan_amount,interest_rate,loan_term_months,loan_status,applied_at) VALUES
(1,1,300000,8.50,60,'APPROVED','2024-11-01'),
(2,2,150000,9.00,36,'APPROVED','2025-01-10'),
(3,3,500000,8.25,84,'PENDING','2025-02-12'),
(5,3,250000,10.00,48,'CLOSED','2023-06-20');

INSERT INTO loan_payments (loan_id,payment_amount,payment_date,payment_status) VALUES
(1,6200,'2025-01-05','SUCCESS'),
(1,6200,'2025-02-05','SUCCESS'),
(2,4800,'2025-02-10','SUCCESS'),
(3,5000,'2025-02-15','PENDING'),
(4,6500,'2024-12-20','SUCCESS');

-- Verify sample data.
SELECT 'branches' AS table_name, COUNT(*) AS row_count FROM branches
UNION ALL SELECT 'customers', COUNT(*) FROM customers
UNION ALL SELECT 'employees', COUNT(*) FROM employees
UNION ALL SELECT 'accounts', COUNT(*) FROM accounts
UNION ALL SELECT 'transactions', COUNT(*) FROM transactions
UNION ALL SELECT 'loans', COUNT(*) FROM loans
UNION ALL SELECT 'loan_payments', COUNT(*) FROM loan_payments;
