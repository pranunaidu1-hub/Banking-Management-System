# Banking Management System (MySQL)

A portfolio project for aspiring SQL Developers. It models a small bank's customers, branches, employees, accounts, transactions, loans and loan repayments using MySQL 8.0+.

## Features
- Relational schema with primary keys, foreign keys, UNIQUE and CHECK constraints.
- Sample data for hands-on practice.
- CRUD, joins, aggregates, subqueries, CTEs and window functions.
- Views for customer/account and branch reporting.
- Stored procedures for deposits, withdrawals and transfers.
- A transaction trigger that applies successful account transactions to balances.
- Indexes and EXPLAIN examples for query optimization.

> Educational project only. It is not production banking software. Use fictional data only. Production systems need authentication, authorization, audit controls, encryption, idempotency, reconciliation, and much more extensive testing.

## Requirements
- MySQL 8.0 or newer
- MySQL Workbench (recommended) or MySQL command-line client

## Run the project
Run these scripts in order from MySQL Workbench:

1. `01_database/create_database.sql`
2. `02_schema/create_tables.sql`
3. `03_sample_data/insert_sample_data.sql`
4. `04_queries/basic_queries.sql`
5. `04_queries/joins_and_aggregates.sql`
6. `04_queries/subqueries_ctes_windows.sql`
7. `05_views/create_views.sql`
8. `06_procedures/stored_procedures.sql`
9. `07_triggers/transaction_balance_trigger.sql`
10. `08_indexes/performance_indexes.sql`
11. `09_reports/business_reports.sql`

Run the trigger and procedure scripts after loading sample data. The sample data seeds account balances directly; subsequent successful rows inserted into `transactions` are applied to balances by the trigger.

## Suggested practice
- Change filters and sorting in the basic query file.
- Try INNER, LEFT and self joins.
- Compare correlated subqueries with CTEs.
- Use ROW_NUMBER, RANK and running totals.
- Test procedures with valid and invalid amounts.
- Run EXPLAIN before and after adding indexes.

## Repository structure
See the folders for schema, seed data, query exercises, views, procedures, triggers, indexes and reports.

## Resume description
**Banking Management System | MySQL 8.0**
- Designed a relational database for customers, branches, employees, accounts, transactions and loans.
- Implemented constraints, joins, aggregate queries, subqueries, CTEs and window functions.
- Developed stored procedures and a trigger for transactional account operations.
- Created reporting views and indexes, and used EXPLAIN to inspect query execution plans.

## License
This project is provided for learning and portfolio demonstration.
