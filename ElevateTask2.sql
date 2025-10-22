-- Task 2 : Data Insertion and Handling Nulls
-- Step 1: Create Tables Only

-- T1: Authors
CREATE TABLE Authors (
    author_id INTEGER PRIMARY KEY,
    author_name TEXT NOT NULL,
    country TEXT
);

-- T2: Books
CREATE TABLE Books (
    book_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    author_id INTEGER,
    price REAL,
    published_year INTEGER,
    genre TEXT DEFAULT 'Unknown',
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);

-- T3: Members
CREATE TABLE Members (
    member_id INTEGER PRIMARY KEY,
    member_name TEXT NOT NULL,
    phone TEXT,
    email TEXT
);

--step 2:
--Insert Data

INSERT INTO Authors (author_id, author_name, country)
VALUES
(1, 'Karan Jadhav', 'India'),
(2, 'Mark. Rowling', 'UK'),
(3, 'Newton', NULL);

INSERT INTO Books (book_id, title, author_id, price, published_year)
VALUES
(101, '1984', 1, 350.00, 1949),
(102, 'The Alchemist', 2, 500.00, 1988),
(103, 'To Kill a Mockingbird', 3, NULL, 1969);

INSERT INTO Members (member_id, member_name, phone, email)
VALUES
(1, 'Aditya', '9876543210', 'aditya@gmail.com'),
(2, 'Rohit', NULL, 'rohit@gmail.com'),
(3, 'Sneha', '9865321470', NULL);

-- Update Data
UPDATE Books SET price = 350.00 WHERE price IS NULL;
UPDATE Members SET phone = '9998887777' WHERE member_name = 'Rohit';

-- Delete Data
DELETE FROM Books WHERE book_id = 103;
DELETE FROM Members WHERE email IS NULL;
