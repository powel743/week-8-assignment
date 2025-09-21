# Library Management System
## Overview
This project implements a Library Management System using MySQL. It manages library operations including members, books, staff, borrowing records, fines, and book categories. The database is fully relational with proper constraints and relationships.

## Features
- Manage Members with unique email addresses and join dates.
- Manage Books with details like author, publisher, year, and ISBN.
- Track Staff responsible for library operations.
- Record BorrowingRecords with borrowing and return dates.
- Assign Books to multiple Categories (Many-to-Many relationship).
- Manage Fines for overdue books (One-to-One relationship).

## Database Schema
### Tables
- Members – Stores member details.
- Books – Stores book details.
- Staff – Stores staff details.
- BorrowingRecords – Tracks borrowed books by members.
- Categories – Stores book categories.
- BookCategories – Many-to-Many mapping between books and categories.
- Fines – One-to-One relationship with borrowing records for overdue fines.

### Relationships
- One-to-Many: Members → BorrowingRecords, Books → BorrowingRecords
- Many-to-Many: Books ↔ Categories (via BookCategories)
- One-to-One: BorrowingRecords ↔ Fines

## Installation
- Make sure MySQL is installed and running on your machine.
- Open MySQL Workbench or your preferred MySQL client.
- Run the SQL file (mylibraryDb.sql) provided with this project.
- The database mylibraryDb.sql and all tables will be created with sample data.

## Usage 
### query members
SELECT * FROM Members;
### find borrowed books
SELECT b.title, br.borrow_date, br.return_date
FROM BorrowingRecords br
JOIN Books b ON br.book_id = b.book_id
WHERE br.member_id = 1;
### list books in category
SELECT b.title
FROM Books b
JOIN BookCategories bc ON b.book_id = bc.book_id
JOIN Categories c ON bc.category_id = c.category_id
WHERE c.category_name = 'Chemistry';

## Sample Data
#### The database comes with:
- 3 members
- 3 books
- 2 staff members
- 4 categories
- Borrowing records for sample transactions
- Sample fines for overdue books

## Author
Collin Powel Odira
Email: powelcollin40@gmail.com