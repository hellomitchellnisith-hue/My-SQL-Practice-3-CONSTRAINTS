# 📚 Library Management System – SQL

## 📌 Project Overview

This project demonstrates the design and implementation of a **Library Management System using SQL**. It focuses on relational database design, data integrity, table relationships, constraints, and transaction management.

The database manages information related to **Authors, Books, Members, and Library Transactions**, providing a structured foundation for managing library operations.

## 🎯 Objectives

* Design a structured relational database using SQL.
* Establish relationships between multiple tables.
* Implement Primary Keys and Foreign Keys.
* Apply data integrity constraints.
* Manage book borrowing and return transactions.
* Demonstrate constraint validation and error handling.

## 🗂️ Database Structure

The database consists of the following key tables:

| Table          | Description                                  |
| -------------- | -------------------------------------------- |
| `Authors`      | Stores author information                    |
| `Books`        | Stores book details and author relationships |
| `Members`      | Stores library member information            |
| `Transactions` | Records book borrowing and return activities |

## 🔗 Relationships

* **Authors → Books:** One author can be associated with multiple books.
* **Books → Transactions:** A book can have multiple transaction records.
* **Members → Transactions:** A member can have multiple borrowing transactions.
* Foreign Keys maintain referential integrity between related tables.

## 🛡️ SQL Constraints Used

The project demonstrates several SQL constraints, including:

* `PRIMARY KEY`
* `FOREIGN KEY`
* `UNIQUE`
* `NOT NULL`
* `CHECK`
* `DEFAULT`

These constraints help maintain **accuracy, consistency, and integrity** within the database.

## 🧪 Constraint Testing

The SQL script also includes test cases designed to demonstrate how the database handles invalid data and constraint violations.

Examples include:

* Duplicate values
* Missing required values
* Invalid foreign-key references
* Values that fail `CHECK` conditions

## 🛠️ Technologies Used

* **SQL**
* Relational Database Concepts
* Database Design
* Data Integrity & Constraints

## 📂 Project Files

```text
📁 Library-Management-System
│
├── 📄 Library_Management_System.sql
└── 📄 README.md
```

## 🚀 How to Use

1. Download or clone this repository.
2. Open the `.sql` file in your preferred SQL database environment.
3. Execute the SQL script.
4. Explore the database tables, relationships, constraints, and transaction records.

## 💡 Key Learning Outcomes

Through this project, I practiced:

* Relational database design
* SQL table creation
* Primary and foreign key implementation
* Data validation using constraints
* Database normalization concepts
* Maintaining referential integrity
* Testing database constraints

** DATA:
<img width="1231" height="845" alt="Screenshot 2026-08-31 161405" src="https://github.com/user-attachments/assets/36cf55a7-ce7a-4088-93b4-b427e7ad2f73" />

** DATA:
<img width="650" height="586" alt="Screenshot 2026-08-31 162201" src="https://github.com/user-attachments/assets/882fd3a1-5d19-445e-a6f8-ecfb6d1df2f1" />
---
⭐ If you find this project useful, feel free to explore the repository and connect with me!
