
# Test Strategy

## 1. Objective
Validate database structure, data quality,
integrity and business rules using SQL queries.

## 2. Testing Approach
Manual SQL-based testing using MySQL 8.0.44.

## 3. Database
qa_testing_db

## 4. Testing Areas
- Schema validation
- Data completeness
- Duplicate detection
- Referential integrity
- Business rule validation
- CRUD validation
- Boundary and negative testing
- Data reconciliation

## 5. Test Execution
Execute SQL test scripts through MySQL CLI.

## 6. Expected Results
Each test case should compare actual database
results against defined expected results.

Test outcomes:
- PASS: Actual result matches expected result.
- FAIL: Actual result does not match expected result.

## 7. Scope Exclusions
- Python automation
- API testing
- UI testing
- Performance automation
