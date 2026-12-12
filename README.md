
# ShelfWise - Library Management Database

## 1. Project Overview
ShelfWise is a Library Management Database developed
using SQLite. It stores information about books,
library members, and book borrowing records.

## 2. Technologies Used
- SQLite
- DB Browser for SQLite
- SQL

## 3. Database Tables

### Books
Stores book details:
- Book ID
- Title
- Author
- Genre
- Publication Year

### Members
Stores library member details:
- Member ID
- Name
- Email
- Join Date

### Loans
Stores borrowing records:
- Loan ID
- Book ID
- Member ID
- Issue Date
- Return Date

## 4. Sample Data
- 20 Books
- 10 Members
- 25 Loan Records

## 5. SQL Concepts Used
- CREATE TABLE
- INSERT INTO
- SELECT
- WHERE
- ORDER BY
- LIMIT
- LIKE
- PRIMARY KEY
- FOREIGN KEY

## 6. Stretch Goal
Implemented genre-based book filtering and sorting
by publication year using WHERE and ORDER BY.

## 7. Project Files
- shelfwise.db
- schema.sql
- seed.sql
- queries_week1.sql
- README.md

## 8. How to Run
1. Open DB Browser for SQLite.
2. Create or open shelfwise.db.
3. Execute schema.sql.
4. Execute seed.sql.
5. Run queries from queries_week1.sql.


## Week 2 – Database Normalisation and Relationships

### 1. Database Normalisation

In Week 1, author names were stored directly in the `books` table.

In Week 2, the database was normalised by creating a separate `authors` table. The `book_authors` table connects books and authors using foreign keys.

This reduces repeated author information and supports multiple authors for a single book.

### 2. Tables and Relationships

The database contains five tables:

- `authors` – stores author details.
- `books` – stores book information.
- `book_authors` – connects books with authors.
- `members` – stores library member details.
- `loans` – stores book borrowing records.

### 3. Constraints

The database uses:

- Primary Keys to uniquely identify records.
- Foreign Keys to connect related tables.
- NOT NULL to prevent missing required values.
- UNIQUE to prevent duplicate member emails.
- CHECK to ensure the return date is later than the issue date.

### 4. SQL Concepts Practised

- INNER JOIN
- LEFT JOIN
- GROUP BY
- COUNT()
- HAVING
- Foreign Key validation
- CHECK constraint testing

### 5. Testing

All five tables were populated successfully. Foreign Key and CHECK constraint tests were also performed successfully.


## Author
Bhawna Khanna
