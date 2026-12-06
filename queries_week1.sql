
-- ShelfWise Library Database
-- Week 1 SQL Queries

-- Query 1: Display all books.
SELECT * FROM books;

-- Query 2: Find all Fantasy books.
SELECT * FROM books
WHERE genre = 'Fantasy';

-- Query 3: Find books published after 2000.
SELECT * FROM books
WHERE publication_year > 2000;

-- Query 4: Find books whose title contains 'The'.
SELECT * FROM books
WHERE title LIKE '%The%';

-- Query 5: Display books in alphabetical order.
SELECT * FROM books
ORDER BY title ASC;

-- Query 6: Find members whose names start with A.
SELECT * FROM members
WHERE name LIKE 'A%';

-- Query 7: Display the five most recent loans.
SELECT * FROM loans
ORDER BY issue_date DESC
LIMIT 5;

-- Query 8: Display five latest published books.
SELECT * FROM books
WHERE publication_year > 1990
ORDER BY publication_year DESC
LIMIT 5;

-- Stretch Goal:
-- List all Fantasy books sorted by publication year.
SELECT title, author, genre, publication_year
FROM books
WHERE genre = 'Fantasy'
ORDER BY publication_year ASC;
