
-- =====================================
-- LIBRARY MANAGEMENT SYSTEM
-- DAY 2: DATABASE SCHEMA
-- =====================================

USE library_db;


-- 1. MEMBERS TABLE

CREATE TABLE members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    address VARCHAR(255),
    joined_date DATE DEFAULT (CURRENT_DATE)
);


-- 2. CATEGORIES TABLE

CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL UNIQUE
);


-- 3. BOOKS TABLE

CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    category_id INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    author VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    total_copies INT NOT NULL DEFAULT 1,
    available_copies INT NOT NULL DEFAULT 1,

    CONSTRAINT chk_total_copies
    CHECK (total_copies >= 0),

    CONSTRAINT chk_available_copies
    CHECK (available_copies >= 0
           AND available_copies <= total_copies),

    FOREIGN KEY (category_id)
    REFERENCES categories(category_id)
);


-- 4. ISSUES TABLE

CREATE TABLE issues (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    issue_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    due_date DATE NOT NULL,
    return_date DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'ISSUED',

    CONSTRAINT chk_issue_status
    CHECK (status IN ('ISSUED', 'RETURNED')),

    CONSTRAINT chk_due_date
    CHECK (due_date >= issue_date),

    CONSTRAINT chk_return_date
    CHECK (return_date IS NULL OR return_date >= issue_date),

    FOREIGN KEY (member_id)
    REFERENCES members(member_id),

    FOREIGN KEY (book_id)
    REFERENCES books(book_id)
);


-- 5. FINES TABLE

CREATE TABLE fines (
    fine_id INT PRIMARY KEY AUTO_INCREMENT,
    issue_id INT NOT NULL UNIQUE,
    fine_amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(20) NOT NULL DEFAULT 'UNPAID',
    paid_date DATE,

    CONSTRAINT chk_fine_amount
    CHECK (fine_amount >= 0),

    CONSTRAINT chk_payment_status
    CHECK (payment_status IN ('PAID', 'UNPAID')),

    FOREIGN KEY (issue_id)
    REFERENCES issues(issue_id)
);


-- VERIFY TABLES

SHOW TABLES;

DESC members;
DESC categories;
DESC books;
DESC issues;
DESC fines;




USE library_db;

-- MEMBERS

INSERT INTO members
(name, email, phone, address)
VALUES
('Rahul', 'rahul@gmail.com', '9876543210', 'Ranchi'),
('Amit', 'amit@gmail.com', '9876543211', 'Patna'),
('Priya', 'priya@gmail.com', '9876543212', 'Bangalore');


-- CATEGORIES

INSERT INTO categories (category_name)
VALUES
('Java'),
('Python'),
('Database'),
('Web Development');


-- BOOKS

INSERT INTO books
(category_id, title, author, isbn, total_copies, available_copies)
VALUES
(1, 'Core Java', 'James Gosling', 'ISBN001', 5, 5),
(2, 'Python Basics', 'Guido van Rossum', 'ISBN002', 4, 4),
(3, 'SQL Fundamentals', 'John Smith', 'ISBN003', 3, 3),
(4, 'HTML and CSS', 'David Brown', 'ISBN004', 2, 2);


-- ISSUES

INSERT INTO issues
(member_id, book_id, due_date)
VALUES
(1, 1, '2026-12-25'),
(1, 2, '2026-12-26'),
(2, 3, '2026-12-27');


-- FINES

INSERT INTO fines
(issue_id, fine_amount, payment_status)
VALUES
(1, 25.00, 'UNPAID');