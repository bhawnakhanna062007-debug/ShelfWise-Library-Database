-- ============================================
-- ShelfWise Library Database
-- Week 3: Subqueries, CTEs, Views and Indexes
-- ============================================

-- 1. SUBQUERY:
-- Members who borrowed more books than the average member

SELECT
    m.member_id,
    m.name,
    COUNT(l.loan_id) AS total_loans
FROM members m
JOIN loans l
    ON m.member_id = l.member_id
GROUP BY m.member_id, m.name
HAVING COUNT(l.loan_id) > (
    SELECT AVG(member_total)
    FROM (
        SELECT COUNT(*) AS member_total
        FROM loans
        GROUP BY member_id
    )
);


-- 2. SUBQUERY:
-- Books borrowed more than the average

SELECT
    b.book_id,
    b.title,
    (
        SELECT COUNT(*)
        FROM loans l
        WHERE l.book_id = b.book_id
    ) AS total_loans
FROM books b
WHERE (
    SELECT COUNT(*)
    FROM loans l
    WHERE l.book_id = b.book_id
) > (
    SELECT AVG(book_total)
    FROM (
        SELECT COUNT(*) AS book_total
        FROM loans
        GROUP BY book_id
    )
);


-- 3. SUBQUERY:
-- Members who have never borrowed a book

SELECT
    m.member_id,
    m.name
FROM members m
WHERE NOT EXISTS (
    SELECT 1
    FROM loans l
    WHERE l.member_id = m.member_id
);


-- 4. CTE:
-- Members who borrowed more than average

WITH member_loans AS (
    SELECT
        member_id,
        COUNT(*) AS total_loans
    FROM loans
    GROUP BY member_id
),
average_loans AS (
    SELECT AVG(total_loans) AS avg_loans
    FROM member_loans
)
SELECT
    m.member_id,
    m.name,
    ml.total_loans
FROM members m
JOIN member_loans ml
    ON m.member_id = ml.member_id
CROSS JOIN average_loans a
WHERE ml.total_loans > a.avg_loans;


-- 5. VIEW:
-- Create overdue_loans view
-- Assumption: Loan period is 14 days

CREATE VIEW overdue_loans AS
SELECT
    l.loan_id,
    m.name AS member_name,
    b.title AS book_title,
    l.issue_date,
    date(l.issue_date, '+14 days') AS due_date
FROM loans l
JOIN members m
    ON l.member_id = m.member_id
JOIN books b
    ON l.book_id = b.book_id
WHERE l.return_date IS NULL
AND date(l.issue_date, '+14 days') < date('now');


-- Test overdue_loans view

SELECT * FROM overdue_loans;


-- 6. VIEW:
-- Create member_activity view

CREATE VIEW member_activity AS
SELECT
    m.member_id,
    m.name,
    COUNT(l.loan_id) AS total_loans,
    MAX(l.issue_date) AS last_loan_date
FROM members m
LEFT JOIN loans l
    ON m.member_id = l.member_id
GROUP BY m.member_id, m.name;


-- Test member_activity view

SELECT * FROM member_activity;


-- 7. QUERY PLAN BEFORE INDEX

EXPLAIN QUERY PLAN
SELECT *
FROM loans
WHERE member_id = 1;


-- 8. CREATE INDEX

CREATE INDEX idx_loans_member_id
ON loans(member_id);


-- 9. QUERY PLAN AFTER INDEX

EXPLAIN QUERY PLAN
SELECT *
FROM loans
WHERE member_id = 1;


-- 10. OPTIONAL STRETCH GOAL:
-- Rank members by monthly loan count

SELECT
    strftime('%Y-%m', issue_date) AS loan_month,
    member_id,
    COUNT(*) AS total_loans,
    RANK() OVER (
        PARTITION BY strftime('%Y-%m', issue_date)
        ORDER BY COUNT(*) DESC
    ) AS member_rank
FROM loans
GROUP BY
    strftime('%Y-%m', issue_date),
    member_id
ORDER BY
    loan_month,
    member_rank;