-- Library Management System - Complete SQL

-- Create the database
CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;

-- Table Definitions

-- Table for storing library members
CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    join_date DATE NOT NULL
);

-- Table for storing books
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author VARCHAR(100) NOT NULL,
    publisher VARCHAR(100),
    published_year YEAR,
    isbn VARCHAR(20) UNIQUE
);

-- Table for storing staff
CREATE TABLE Staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    role VARCHAR(50) NOT NULL
);

-- Table for borrowing records (Many-to-Many relationship between Members and Books)
CREATE TABLE BorrowingRecords (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    return_date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE,
    UNIQUE(member_id, book_id, borrow_date) -- Prevent duplicate borrow entries
);

-- Table for book categories (Many-to-Many relationship between Books and Categories)
CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE BookCategories (
    book_id INT NOT NULL,
    category_id INT NOT NULL,
    PRIMARY KEY (book_id, category_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id) ON DELETE CASCADE
);

-- Optional: Table for fines (One-to-One relationship with BorrowingRecords)
CREATE TABLE Fines (
    fine_id INT AUTO_INCREMENT PRIMARY KEY,
    record_id INT UNIQUE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    paid BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (record_id) REFERENCES BorrowingRecords(record_id) ON DELETE CASCADE
);

-- Sample Data

-- Members
INSERT INTO Members (first_name, last_name, email, phone, join_date)
VALUES
('John', 'Agui', 'john.doe@example.com', '0712345678', '2025-01-15'),
('Jane', 'Wambui', 'jane.smith@example.com', '0723456789', '2025-02-10'),
('Alice', 'Brown', 'alice.brown@example.com', '0734567890', '2025-03-05');

-- Books
INSERT INTO Books (title, author, publisher, published_year, isbn)
VALUES
('Introduction to Chemistry', 'J. McMurry', 'McGraw Hill', 2023, '978-0-07-802151-7'),
('Organic Chemistry Essentials', 'F. Carey', 'Wiley', 2019, '978-1-119-50810-5'),
('Data Structures in Python', 'M. Weiss', 'Pearson', 2021, '978-0-13-469310-5');

-- Staff
INSERT INTO Staff (first_name, last_name, email, role)
VALUES
('Robert', 'King', 'robert.king@example.com', 'Librarian'),
('Emma', 'Kituo', 'emma.kituo@example.com', 'Assistant Librarian');

-- Categories
INSERT INTO Categories (category_name)
VALUES
('Science'),
('Programming'),
('Chemistry'),
('Fiction');

-- BookCategories
INSERT INTO BookCategories (book_id, category_id)
VALUES
(1, 1), -- Introduction to Chemistry → Science
(1, 3), -- Introduction to Chemistry → Chemistry
(2, 3), -- Organic Chemistry Essentials → Chemistry
(3, 2); -- Data Structures in Python → Programming

-- BorrowingRecords
INSERT INTO BorrowingRecords (member_id, book_id, borrow_date, return_date)
VALUES
(1, 1, '2025-08-01', '2025-08-15'),
(2, 3, '2025-08-05', NULL),
(3, 2, '2025-08-07', NULL);

-- Fines
INSERT INTO Fines (record_id, amount, paid)
VALUES
(1, 5.00, TRUE),
(2, 0.00, FALSE); -- no fine yet
