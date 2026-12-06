
-- ShelfWise Library Database
-- Sample Data Insertion

-- 20 Books
INSERT INTO books VALUES
(1, 'The Alchemist', 'Paulo Coelho', 'Fiction', 1988),
(2, 'Harry Potter', 'J.K. Rowling', 'Fantasy', 1997),
(3, 'Atomic Habits', 'James Clear', 'Self-Help', 2018),
(4, 'Wings of Fire', 'A.P.J. Abdul Kalam', 'Biography', 1999),
(5, 'The Great Gatsby', 'F. Scott Fitzgerald', 'Classic', 1925),
(6, '1984', 'George Orwell', 'Dystopian', 1949),
(7, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 1997),
(8, 'Pride and Prejudice', 'Jane Austen', 'Romance', 1813),
(9, 'The Hobbit', 'J.R.R. Tolkien', 'Fantasy', 1937),
(10, 'Ikigai', 'Hector Garcia', 'Self-Help', 2016),
(11, 'To Kill a Mockingbird', 'Harper Lee', 'Classic', 1960),
(12, 'The Power of Now', 'Eckhart Tolle', 'Self-Help', 1997),
(13, 'The Book Thief', 'Markus Zusak', 'Historical Fiction', 2005),
(14, 'Sapiens', 'Yuval Noah Harari', 'History', 2011),
(15, 'The Fault in Our Stars', 'John Green', 'Romance', 2012),
(16, 'Think and Grow Rich', 'Napoleon Hill', 'Finance', 1937),
(17, 'The Jungle Book', 'Rudyard Kipling', 'Adventure', 1894),
(18, 'A Brief History of Time', 'Stephen Hawking', 'Science', 1988),
(19, 'The Diary of a Young Girl', 'Anne Frank', 'Biography', 1947),
(20, 'Deep Work', 'Cal Newport', 'Productivity', 2016);

-- 10 Members
INSERT INTO members VALUES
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
INSERT INTO loans VALUES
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
(25, 15, 2, '2026-05-05', NULL);
