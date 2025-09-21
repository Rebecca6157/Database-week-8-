-- Week 8 Final Project: Library Management System
-- File: week8.sql

-- Create Database
CREATE DATABASE LibraryDB;
USE LibraryDB;

-- Authors Table
CREATE TABLE Authors (
    AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    BirthYear YEAR
);

-- Sample data for Authors
INSERT INTO Authors (FirstName, LastName, BirthYear) VALUES
('George', 'Orwell', 1903),
('J.K.', 'Rowling', 1965),
('F. Scott', 'Fitzgerald', 1896);

-- Books Table
CREATE TABLE Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    AuthorID INT,
    Genre VARCHAR(50),
    PublishedYear YEAR,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);

-- Sample data for Books
INSERT INTO Books (Title, AuthorID, Genre, PublishedYear) VALUES
('1984', 1, 'Dystopian', 1949),
('Animal Farm', 1, 'Political Satire', 1945),
('Harry Potter and the Sorcerer''s Stone', 2, 'Fantasy', 1997),
('The Great Gatsby', 3, 'Classic', 1925);

-- Members Table
CREATE TABLE Members (
    MemberID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    JoinDate DATE NOT NULL
);

-- Sample data for Members
INSERT INTO Members (FullName, Email, JoinDate) VALUES
('John Doe', 'johndoe@example.com', '2025-01-10'),
('Jane Smith', 'janesmith@example.com', '2025-03-15'),
('Emily Clark', 'emilyclark@example.com', '2025-05-20');

-- Loans Table
CREATE TABLE Loans (
    LoanID INT AUTO_INCREMENT PRIMARY KEY,
    BookID INT,
    MemberID INT,
    LoanDate DATE NOT NULL,
    ReturnDate DATE,
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);

-- Sample data for Loans
INSERT INTO Loans (BookID, MemberID, LoanDate, ReturnDate) VALUES
(1, 1, '2025-09-01', '2025-09-10'),
(3, 2, '2025-09-05', NULL),
(4, 3, '2025-09-07', '2025-09-14');

-- Librarians Table
CREATE TABLE Librarians (
    LibrarianID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    HireDate DATE NOT NULL
);

-- Sample data for Librarians
INSERT INTO Librarians (FullName, Email, HireDate) VALUES
('Alice Johnson', 'alice@example.com', '2020-06-15'),
('Bob Williams', 'bob@example.com', '2019-09-01');
