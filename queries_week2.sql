-- 1. Display books with their authors
SELECT
    b.title,
    a.author_name
FROM books b
INNER JOIN book_authors ba
    ON b.book_id = ba.book_id
INNER JOIN authors a
    ON ba.author_id = a.author_id;


-- 2. Display loan details with member names
SELECT
    l.loan_id,
    m.name,
    b.title,
    l.issue_date,
    l.return_date
FROM loans l
INNER JOIN members m
    ON l.member_id = m.member_id
INNER JOIN books b
    ON l.book_id = b.book_id;


-- 3. Display members and their borrowed books
SELECT
    m.name,
    b.title
FROM members m
INNER JOIN loans l
    ON m.member_id = l.member_id
INNER JOIN books b
    ON l.book_id = b.book_id;


-- 4. Display books with their loan dates
SELECT
    b.title,
    l.issue_date,
    l.return_date
FROM books b
INNER JOIN loans l
    ON b.book_id = l.book_id;

-- 5. Find books that have never been borrowed

SELECT
    b.book_id,
    b.title
FROM books b
LEFT JOIN loans l
    ON b.book_id = l.book_id
WHERE l.loan_id IS NULL;

-- 6. Count books in each genre
SELECT genre, COUNT(*) AS total_books
FROM books
GROUP BY genre;


-- 7. Count loans for each member
SELECT member_id, COUNT(*) AS total_loans
FROM loans
GROUP BY member_id;


-- 8. Count books written by each author
SELECT a.author_name, COUNT(*) AS total_books
FROM authors a
JOIN book_authors ba
ON a.author_id = ba.author_id
GROUP BY a.author_id, a.author_name;


-- 9. Find members who have borrowed more than 3 books
SELECT m.name, COUNT(l.loan_id) AS total_loans
FROM members m
JOIN loans l
ON m.member_id = l.member_id
GROUP BY m.member_id, m.name
HAVING COUNT(l.loan_id) > 3;