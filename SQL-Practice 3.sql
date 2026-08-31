/* ============================================================
   PRACTICE ASSIGNMENT: CONSTRAINTS (PK, FK, NOT NULL, UNIQUE,
   CHECK, DEFAULT) ACROSS FOUR CONNECTED TABLES
   Scenario: Library Management System

   Tables and how they connect:
     Authors  --(author_id)-->  Books
     Books    --(book_id)-->    Transactions
     Members  --(member_id)-->  Transactions

   So Transactions is linked to BOTH Books and Members.
   ============================================================

   WHAT YOU NEED TO DO:
   1. Write the CREATE TABLE statement for each table below,
      following the constraint requirements given in the comments.
   2. Insert 10 rows of realistic data into EACH table.
   3. Create tables and insert data in this ORDER: Authors, Books,
      Members, Transactions (parent tables must exist and have
      data before child tables can reference them).
   4. Write the constraint-violation INSERT statements to test
      each constraint (they should fail when run).
   ============================================================ */


/* ------------------------------------------------------------
   TABLE 1: Authors  (Parent table)
   ------------------------------------------------------------
   1. author_id     -> uniquely identifies each author, cannot be empty
   2. author_name   -> cannot be left empty
   3. country        -> should default to 'India' if not specified
   4. birth_year     -> must only allow years between 1800 and 2015

   Write your CREATE TABLE statement below:
   ------------------------------------------------------------ */
   
   Create database Library;
   use Library;
CREATE TABLE Authors (
    author_id INT PRIMARY KEY,
    author_name VARCHAR(50) NOT NULL,
    country VARCHAR(50) DEFAULT 'India',
    birth_year INT CHECK (birth_year BETWEEN 1800 AND 2015)
);



/* Insert 10 rows into Authors.
   At least 2 rows should rely on the DEFAULT country. */
INSERT INTO Authors (author_id, author_name, country, birth_year)
VALUES
(1, 'G.N Rabi', 'India', 1995),
(2, 'Rahul Bajaj', 'India', 1988),
(3, 'Tarun Grover', 'India', 1999),
(4, 'James Anderson', 'United Kingdom', 1975),
(5, 'Joy root', 'United Kingdom', 1903),
(6, 'Mark Twain', 'USA', 1835),
(7, 'Paulo Coelho', 'Brazil', 1947),
(8, 'Chetan Bhagat', 'India', 1974);
INSERT INTO Authors (author_id, author_name, birth_year)
VALUES
(9, 'Amish Tripathi', 1976),
(10, 'Khaled Hosseini', 1965);
select * from Authors;




/* ------------------------------------------------------------
   TABLE 2: Books  (Child of Authors)
   ------------------------------------------------------------
   1. book_id         -> uniquely identifies each book, cannot be empty
   2. title            -> cannot be left empty
   3. isbn              -> must be unique across all books
   4. price              -> must only allow positive values, and
                             should default to 299.00 if not specified
   5. published_year     -> must only allow years between 1900 and 2026
   6. author_id           -> must reference a valid author from the
                              Authors table (Foreign Key)

   Write your CREATE TABLE statement below:
   ------------------------------------------------------------ */
CREATE TABLE Books(
    book_id INT PRIMARY KEY,
    title VARCHAR(50) NOT NULL,
    isbn VARCHAR(20) UNIQUE,
    price DECIMAL(10,2) DEFAULT 299.00 CHECK (price > 0),
    published_year INT CHECK (published_year BETWEEN 1900 AND 2026),
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);



/* Insert 10 rows into Books.
   Distribute books across the author_id values from Authors.
   At least 2 rows should rely on the DEFAULT price. */
INSERT INTO Books
(book_id, title, isbn, price, published_year, author_id)
VALUES
(1, 'Harry Potter and the Philosopher’s Stone', 'ISBN1001', 350.00, 1997, 1),
(2, 'Harry Potter and the Chamber of Secrets', 'ISBN1002', 250.00, 1998, 2),
(3, 'Harry Potter and the Prisoner of Azkaban', 'ISBN1003', 450.00, 1999, 3),
(4, 'Harry Potter and the Goblet of Fire', 'ISBN1004', 550.00, 2000, 4),
(5, 'Harry Potter and the Order of the Phoenix', 'ISBN1005', 300.00, 2003, 5),
(6, 'Harry Potter and the Half-Blood Prince', 'ISBN1006', 400.00, 2005, 6),
(7, 'Harry Potter and the Deathly Hallows', 'ISBN1007', 299.00, 2007, 7),
(8, 'No new main book', 'ISBN1008', 280.00, 2006, 8);

INSERT INTO Books
(book_id, title, isbn, published_year, author_id)
VALUES
(11, 'The Road', 'ISBN1011', 2006, 6),
(12, 'The Hunger Games', 'ISBN1012', 2008, 10);
select * from Books;


/* ------------------------------------------------------------
   TABLE 3: Members  (Parent table)
   ------------------------------------------------------------
   1. member_id      -> uniquely identifies each member, cannot be empty
   2. member_name    -> cannot be left empty
   3. age              -> must only allow members aged 12 or older
   4. email             -> must be unique across all members
   5. membership_type   -> should default to 'Standard' if not specified

   Write your CREATE TABLE statement below:
   ------------------------------------------------------------ */
   CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(50) NOT NULL,
    age INT CHECK (age >= 12),
    email VARCHAR(50) UNIQUE,
    membership_type VARCHAR(50) DEFAULT 'Standard'
);




/* Insert 10 rows into Members.
   At least 2 rows should rely on the DEFAULT membership_type.
   At least 1 row should have a NULL email (optional but unique
   when provided). */
INSERT INTO Members
(member_id, member_name, age, email, membership_type)
VALUES
(1, 'Rahul Sharma', 22, 'rahul@gmail.com', 'Premium'),
(2, 'Priya Das', 25, 'priya@gmail.com', 'Standard'),
(3, 'Amit Kumar', 19, 'amit@gmail.com', 'Premium'),
(4, 'Sneha Patel', 28, 'sneha@gmail.com', 'Student'),
(5, 'Rohan Singh', 21, 'rohan@gmail.com', 'Standard'),
(6, 'Anjali Mishra', 24, 'anjali@gmail.com', 'Premium'),
(7, 'Suman Roy', 30, NULL, 'Standard'),
(8, 'Karan Mehta', 18, 'karan@gmail.com', 'Student');

INSERT INTO Members
(member_id, member_name, age, email)
VALUES
(11, 'Nisth Rabi', 31, 'nisith@gmail.com'),
(12, 'Ronit Bajaj', 23, 'ronit@gmail.com');
Select * from Members;


/* ------------------------------------------------------------
   TABLE 4: Transactions  (Child of Books AND Members)
   ------------------------------------------------------------
   1. transaction_id  -> uniquely identifies each transaction, cannot be empty
   2. book_id           -> must reference a valid book from the
                            Books table (Foreign Key)
   3. member_id          -> must reference a valid member from the
                             Members table (Foreign Key)
   4. issue_date          -> cannot be left empty
   5. return_date          -> no constraint (can be NULL if not yet returned)
   6. status                -> should default to 'Issued' if not specified
   7. fine                   -> must only allow values of 0 or more, and
                                 should default to 0.00 if not specified

   Write your CREATE TABLE statement below:
   
   
   
   ------------------------------------------------------------ */
CREATE TABLE Transactions_1 (
    transaction_id INT PRIMARY KEY,
    book_id INT,
    member_id INT,
    issue_date DATE NOT NULL,
    return_date DATE,
    status VARCHAR(30) DEFAULT 'Issued',
    fine DECIMAL(10,2) DEFAULT 0.00 CHECK (fine >= 0),
    
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);



/* Insert 10 rows into Transactions.
   Mix book_id and member_id values from the tables above.
   At least 2 rows should rely on the DEFAULT status and/or fine.
   At least 2 rows should have a NULL return_date (not yet returned). */
INSERT INTO Transactions_1
(transaction_id, book_id, member_id, issue_date, return_date, status, fine)
VALUES
(1, 1, 1, '2026-07-01', '2026-07-10', 'Returned', 0.00),
(2, 2, 2, '2026-07-03', NULL, 'Issued', 0.00),
(3, 3, 3, '2026-07-05', '2026-07-15', 'Returned', 20.00),
(4, 4, 4, '2026-07-08', NULL, 'Issued', 0.00),
(5, 5, 5, '2026-07-10', '2026-07-20', 'Returned', 10.00),
(6, 6, 6, '2026-07-12', NULL, 'Issued', 0.00),
(7, 7, 7, '2026-07-15', '2026-07-25', 'Returned', 5.00),
(8, 8, 8, '2026-07-18', NULL, 'Issued', 0.00);

INSERT INTO Transactions_1
(transaction_id, book_id, member_id, issue_date, return_date)
VALUES
(9, 11, 11, '2026-07-20', NULL),
(10, 12, 12, '2026-07-22', NULL);
select * from Transactions_1;


/* ============================================================
   CONSTRAINT-BREAKING DEMOS
   Write ONE INSERT statement for each case below. Run it,
   note the error, then write down (as a comment) which
   constraint caused it to fail.
   ============================================================ */

-- 1. Insert an Author with a NULL author_name
INSERT INTO Authors
(author_id, author_name, country, birth_year)
VALUES
(20, NULL, 'India', 1990);

-- 2. Insert an Author with birth_year = 1750 (violates CHECK)
INSERT INTO Authors
(author_id, author_name, country, birth_year)
VALUES
(21, 'Test Author', 'India', 1750);

-- 3. Insert a Book with a duplicate isbn
INSERT INTO Books
(book_id, title, isbn, price, published_year, author_id)
VALUES
(20, 'Duplicate ISBN Book', 'ISBN1001', 300.00, 2020, 1);

-- 4. Insert a Book with price = -100 (violates CHECK)
INSERT INTO Books
(book_id, title, isbn, price, published_year, author_id)
VALUES
(21, 'Negative Price Book', 'ISBN2021', -100.00, 2020, 1);

-- 5. Insert a Book with an author_id that does not exist in Authors
--    (violates FOREIGN KEY)
INSERT INTO Books
(book_id, title, isbn, price, published_year, author_id)
VALUES
(22, 'Invalid Author Book', 'ISBN2022', 300.00, 2020, 999);

-- 6. Insert a Member with a duplicate member_id
INSERT INTO Members
(member_id, member_name, age, email, membership_type)
VALUES
(1, 'Duplicate Member', 25, 'duplicate@gmail.com', 'Standard');

-- 7. Insert a Member with age = 9 (violates CHECK)
INSERT INTO Members
(member_id, member_name, age, email, membership_type)
VALUES
(20, 'Young Member', 9, 'young@gmail.com', 'Student');

-- 8. Insert a Member with a duplicate email
INSERT INTO Members
(member_id, member_name, age, email, membership_type)
VALUES
(21, 'Duplicate Email', 25, 'rahul@gmail.com', 'Standard');

-- 9. Insert a Transaction with a book_id that does not exist in Books
--    (violates FOREIGN KEY)
INSERT INTO Transactions
(transaction_id, book_id, member_id, issue_date, return_date)
VALUES
(20, 999, 1, '2026-08-01', NULL);

-- 10. Insert a Transaction with a member_id that does not exist in Members
--     (violates FOREIGN KEY)
INSERT INTO Transactions
(transaction_id, book_id, member_id, issue_date, return_date)
VALUES
(21, 1, 999, '2026-08-01', NULL);

-- 11. Insert a Transaction with a NULL issue_date
INSERT INTO Transactions
(transaction_id, book_id, member_id, issue_date, return_date)
VALUES
(22, 1, 1, NULL, NULL);

-- 12. Insert a Transaction with fine = -50 (violates CHECK)
INSERT INTO Transactions
(transaction_id, book_id, member_id, issue_date, return_date, fine)
VALUES
(23, 1, 1, '2026-08-01', NULL, -50.00);
