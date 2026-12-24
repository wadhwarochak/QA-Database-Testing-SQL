
# QA Database Testing - SQL

## Project Overview
A SQL-only QA testing POC designed to validate
database schema, data integrity, data accuracy,
and application business rules using MySQL queries.

## Technology Stack
- Database: MySQL 8.0.44
- Language: SQL
- Execution: MySQL CLI
- Testing Approach: Manual SQL-based testing

## Database
Database Name: qa_testing_db

Tables:
1. customers
2. products
3. orders
4. order_items
5. payments

## Testing Scope
- Schema Testing
- Data Validation Testing
- NULL Testing
- Duplicate Testing
- Primary and Foreign Key Testing
- Business Logic Testing
- CRUD Testing
- Boundary Testing
- Negative Testing
- Data Reconciliation Testing

## Current Progress

Milestone 01: Database Foundation and Schema Testing

- Database created successfully.
- Five tables created.
- 27 columns verified.
- Five primary keys verified.
- Four foreign keys verified.
- Unique email constraint verified.
- Five schema test cases executed.
- Execution result: 5 PASS, 0 FAIL.

## Project Scope
This project uses SQL queries exclusively.
No Python, Java, Pytest or API automation.
