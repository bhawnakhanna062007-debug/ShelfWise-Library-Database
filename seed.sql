
-- ShelfWise Library Database
-- Week 2: Sample Data Insertion

PRAGMA foreign_keys = ON;

-- 20 Authors
INSERT INTO authors (author_id, author_name) VALUES
(1, 'A.P.J. Abdul Kalam'),
(2, 'Anne Frank'),
(3, 'Cal Newport'),
(4, 'Eckhart Tolle'),
(5, 'F. Scott Fitzgerald'),
(6, 'George Orwell'),
(7, 'Harper Lee'),
(8, 'Hector Garcia'),
(9, 'J.K. Rowling'),
(10, 'J.R.R. Tolkien'),
(11, 'James Clear'),
(12, 'Jane Austen'),
(13, 'John Green'),
(14, 'Markus Zusak'),
(15, 'Napoleon Hill'),
(16, 'Paulo Coelho'),
(17, 'Robert Kiyosaki'),
(18, 'Rudyard Kipling'),
(19, 'Stephen Hawking'),
(20, 'Yuval Noah Harari');

-- 20 Books
INSERT INTO books
(book_id, title, genre, publication_year) VALUES
(1, 'The Alchemist', 'Fiction', 1988),
(2, 'Harry Potter', 'Fantasy', 1997),
(3, 'Atomic Habits', 'Self-Help', 2018),
(4, 'Wings of Fire', 'Biography', 1999),
(5, 'The Great Gatsby', 'Classic', 1925),
(6, '1984', 'Dystopian', 1949),
(7, 'Rich Dad Poor Dad', 'Finance', 1997),
(8, 'Pride and Prejudice', 'Romance', 1813),
(9, 'The Hobbit', 'Fantasy', 1937),
(10, 'Ikigai', 'Self-Help', 2016),
(11, 'To Kill a Mockingbird', 'Classic', 1960),
(12, 'The Power of Now', 'Self-Help', 1997),
(13, 'The Book Thief', 'Historical Fiction', 2005),
(14, 'Sapiens', 'History', 2011),
(15, 'The Fault in Our Stars', 'Romance', 2012),
(16, 'Think and Grow Rich', 'Finance', 1937),
(17, 'The Jungle Book', 'Adventure', 1894),
(18, 'A Brief History of Time', 'Science', 1988),
(19, 'The Diary of a Young Girl', 'Biography', 1947),
(20, 'Deep Work', 'Productivity', 2016);

-- Book and Author Relationships
-- Stretch Goal: Multiple authors per book supported
INSERT INTO book_authors (book_id, author_id) VALUES
(1, 16),
(2, 9),
(3, 11),
(4, 1),
(5, 5),
(6, 6),
(7, 17),
(8, 12),
(9, 10),
(10, 8),
(11, 7),
(12, 4),
(13, 14),
(14, 20),
(15, 13),
(16, 15),
(17, 18),
(18, 19),
(19, 2),
(20, 3);

-- 10 Members
INSERT INTO members
(member_id, name, email, join_date) VALUES
(1, 'Aarav Sharma', 'aarav@example.com', '2026-01-05'),
(2, 'Priya Verma', 'priya@example.com', '2026-01-10'),
(3, 'Rahul Singh', 'rahul@example.com', '2026-01-15'),
(4, 'Ananya Gupta', 'ananya@example.com', '2026-02-01'),
(5, 'Rohan Mehta', 'rohan@example.com', '2026-02-08'),
(6, 'Sneha Kapoor', 'sneha@example.com', '2026-02-12'),
(7, 'Arjun Patel', 'arjun@example.com', '2026-03-01'),
(8, 'Isha Malhotra', 'isha@example.com', '2026-03-05'),
(9, 'Kabir Joshi', 'kabir@example.com', '2026-03-10'),
(10, 'Meera Nair', 'meera@example.com', '2026-03-15');

-- 25 Loans
INSERT INTO loans
(loan_id, book_id, member_id, issue_date, return_date) VALUES
(1, 1, 1, '2026-04-01', '2026-04-10'),
(2, 2, 2, '2026-04-02', '2026-04-12'),
(3, 3, 3, '2026-04-03', NULL),
(4, 4, 4, '2026-04-04', '2026-04-14'),
(5, 5, 5, '2026-04-05', NULL),
(6, 6, 6, '2026-04-06', '2026-04-16'),
(7, 7, 7, '2026-04-07', NULL),
(8, 8, 8, '2026-04-08', '2026-04-18'),
(9, 9, 9, '2026-04-09', NULL),
(10, 10, 10, '2026-04-10', '2026-04-20'),
(11, 11, 1, '2026-04-11', NULL),
(12, 12, 2, '2026-04-12', '2026-04-22'),
(13, 13, 3, '2026-04-13', NULL),
(14, 14, 4, '2026-04-14', '2026-04-24'),
(15, 15, 5, '2026-04-15', NULL),
(16, 16, 6, '2026-04-16', '2026-04-26'),
(17, 17, 7, '2026-04-17', NULL),
(18, 18, 8, '2026-04-18', '2026-04-28'),
(19, 19, 9, '2026-04-19', NULL),
(20, 20, 10, '2026-04-20', '2026-04-30'),
(21, 1, 3, '2026-05-01', NULL),
(22, 4, 5, '2026-05-02', NULL),
(23, 7, 7, '2026-05-03', NULL),
(24, 10, 9, '2026-05-04', NULL),
(25, 15, 2, '2026-05-05', NULL),
(26, 2, 1, '2026-05-06', NULL),
(27, 3, 1, '2026-05-07', NULL);