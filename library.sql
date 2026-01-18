-- 1️⃣ Create Database
CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

-- 2️⃣ Create Tables

-- Books table
CREATE TABLE IF NOT EXISTS books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    author VARCHAR(100),
    category VARCHAR(50),
    available_copies INT
);

-- Members table
CREATE TABLE IF NOT EXISTS members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15)
);

-- Issued Books table
CREATE TABLE IF NOT EXISTS issued_books (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    member_id INT,
    issue_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

-- 3️⃣ Insert Sample Data

-- Books
INSERT INTO books (title, author, category, available_copies) VALUES
('Database Systems', 'Raghu Ramakrishnan', 'Education', 5),
('Python Basics', 'Guido van Rossum', 'Programming', 3),
('Java Complete Guide', 'Herbert Schildt', 'Programming', 4),
('Algorithms Unlocked', 'Thomas Cormen', 'Education', 2),
('Clean Code', 'Robert Martin', 'Programming', 3);

-- Members
INSERT INTO members (name, email, phone) VALUES
('Ramya', 'ramya@gmail.com', '9876543210'),
('Anil', 'anil@gmail.com', '9876501234'),
('Sita', 'sita@gmail.com', '9876505678');

-- 4️⃣ Issue a Book
-- Member 1 (Ramya) issues Book 1 (Database Systems)
INSERT INTO issued_books (book_id, member_id, issue_date)
VALUES (1, 1, CURDATE());

-- Update available copies
UPDATE books
SET available_copies = available_copies - 1
WHERE book_id = 1;

-- 5️⃣ Return a Book
-- Member 1 returns Book 1
UPDATE issued_books
SET return_date = CURDATE()
WHERE issue_id = 1;

-- Update available copies back
UPDATE books
SET available_copies = available_copies + 1
WHERE book_id = 1;

-- 6️⃣ Useful Queries

-- View all books
SELECT * FROM books;

-- View available books only
SELECT title, author, available_copies
FROM books
WHERE available_copies > 0;

-- View all members
SELECT * FROM members;

-- View issued books with member name
SELECT m.name AS Member, b.title AS Book, i.issue_date, i.return_date
FROM issued_books i
JOIN members m ON i.member_id = m.member_id
JOIN books b ON i.book_id = b.book_id;

-- Count books by category
SELECT category, COUNT(*) AS total_books
FROM books
GROUP BY category;
