
-- =====================================================
-- Project: QA-Database-Testing-SQL
-- Module: 01 - Schema Testing
-- Database: qa_testing_db
-- MySQL: 8.0.44
-- =====================================================

USE qa_testing_db;

-- TC_SCHEMA_001: Verify total number of tables
SELECT
    'TC_SCHEMA_001' AS test_case,
    'Verify 5 tables exist' AS test_description,
    COUNT(*) AS actual_result,
    5 AS expected_result,
    CASE WHEN COUNT(*) = 5
         THEN 'PASS' ELSE 'FAIL'
    END AS test_status
FROM information_schema.tables
WHERE table_schema = 'qa_testing_db'
AND table_type = 'BASE TABLE'

UNION ALL

-- TC_SCHEMA_002: Verify total number of columns
SELECT
    'TC_SCHEMA_002',
    'Verify 27 columns exist',
    COUNT(*),
    27,
    CASE WHEN COUNT(*) = 27
         THEN 'PASS' ELSE 'FAIL'
    END
FROM information_schema.columns
WHERE table_schema = 'qa_testing_db'

UNION ALL

-- TC_SCHEMA_003: Verify primary keys
SELECT
    'TC_SCHEMA_003',
    'Verify 5 primary keys exist',
    COUNT(*),
    5,
    CASE WHEN COUNT(*) = 5
         THEN 'PASS' ELSE 'FAIL'
    END
FROM information_schema.table_constraints
WHERE table_schema = 'qa_testing_db'
AND constraint_type = 'PRIMARY KEY'

UNION ALL

-- TC_SCHEMA_004: Verify foreign keys
SELECT
    'TC_SCHEMA_004',
    'Verify 4 foreign keys exist',
    COUNT(*),
    4,
    CASE WHEN COUNT(*) = 4
         THEN 'PASS' ELSE 'FAIL'
    END
FROM information_schema.table_constraints
WHERE table_schema = 'qa_testing_db'
AND constraint_type = 'FOREIGN KEY'

UNION ALL

-- TC_SCHEMA_005: Verify unique email constraint
SELECT
    'TC_SCHEMA_005',
    'Verify unique email constraint',
    COUNT(*),
    1,
    CASE WHEN COUNT(*) = 1
         THEN 'PASS' ELSE 'FAIL'
    END
FROM information_schema.table_constraints
WHERE table_schema = 'qa_testing_db'
AND table_name = 'customers'
AND constraint_type = 'UNIQUE'
AND constraint_name = 'email';
