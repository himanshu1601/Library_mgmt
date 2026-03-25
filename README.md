# Library_mgmt

# 📚 Library Management System (SQL Project)

## 🚀 Project Overview

This project is a **Library Management System built using SQL (PostgreSQL)**. It demonstrates real-world database operations including **CRUD operations, data analysis, reporting, and stored procedures**. The goal is to simulate how a library manages books, members, employees, and transactions like issuing and returning books.

This project is highly useful for **Data Analyst / SQL Developer roles**, as it showcases practical database handling, query optimization, and business logic implementation.

---

## 🗂️ Database Schema

The project consists of the following tables:

* **book** → Stores book details (ISBN, title, category, price, availability, author, publisher)
* **members** → Stores library member information
* **employee** → Employee details
* **branch** → Branch and manager details
* **issued_status** → Tracks issued books
* **return_status** → Tracks returned books

---

## ⚙️ Features Implemented

### 🔹 1. CRUD Operations

Basic database operations are implemented:

* **Create**

  * Insert new books and members
* **Read**

  * Fetch issued books, employee data, etc.
* **Update**

  * Update member address
* **Delete**

  * Remove issued records

---

### 🔹 2. Data Analysis Queries

Key business insights generated using SQL:

* 📖 Books issued by a specific employee
* 👥 Members with more than one book issued
* 💰 Total rental income by category
* 📅 Members registered in last 180 days
* 📚 Books not yet returned
* ⏰ Overdue books (more than 30 days)

---

### 🔹 3. Advanced SQL Concepts

This project demonstrates:

* **JOINs (INNER JOIN, LEFT JOIN)**
* **GROUP BY & HAVING**
* **Aggregate Functions (COUNT, SUM)**
* **Date Operations**
* **Filtering (WHERE conditions)**

---

### 🔹 4. CTAS (Create Table As Select)

Created derived tables for reporting:

* `book_count` → Tracks number of times each book is issued
* `expensive_book` → Books above rental price threshold
* `active_members` → Members active in last 2 months
* `branch_report` → Branch performance summary

---

### 🔹 5. Stored Procedures (PL/pgSQL)

#### 📌 Book Return Procedure

* Inserts return record
* Updates book availability
* Displays confirmation message

#### 📌 Book Issue Procedure

* Checks if book is available
* Issues book if available
* Updates status
* Handles unavailable cases

---

## 📊 Sample Business Problems Solved

* Identify **overdue books**
* Track **branch performance**
* Find **top employees handling book issues**
* Monitor **inventory availability**
* Analyze **revenue generation**

---

## 🧠 Key Learnings

Through this project, you will understand:

* How to design a **relational database**
* Writing efficient and optimized SQL queries
* Handling **real-world business logic**
* Using **stored procedures for automation**
* Performing **data analysis using SQL**

---

## 🛠️ Technologies Used

* **PostgreSQL**
* **SQL (DDL, DML, DQL)**
* **PL/pgSQL (Stored Procedures)**

---

## ▶️ How to Run This Project

1. Install PostgreSQL
2. Open **pgAdmin** or SQL client
3. Create a new database
4. Run the SQL script step by step:

   * Create tables
   * Insert data
   * Execute queries
   * Run stored procedures

---

## 📌 Example Queries

### 🔍 Find Books Not Returned

```sql
SELECT *
FROM issued_status ist
LEFT JOIN return_status rst
ON rst.issued_id = ist.issued_id
WHERE rst.return_id IS NULL;
```

### 🏆 Top 3 Employees by Book Issues

```sql
SELECT 
    e.emp_name,
    COUNT(ist.issued_id) AS no_book_issued
FROM issued_status ist
JOIN employee e
    ON e.emp_id = ist.issued_emp_id
GROUP BY e.emp_name
ORDER BY no_book_issued DESC
LIMIT 3;
```

---

## 📈 Future Improvements

* Add **indexes** for performance optimization
* Implement **views** for reporting
* Integrate with **Power BI dashboard**
* Add **user authentication layer**
* Build a **frontend UI (React / Streamlit)**

---

## 🙌 Conclusion

This project is a complete demonstration of how SQL can be used not just for querying data, but for building **end-to-end data-driven systems**. It highlights both **technical skills and business understanding**, making it a strong addition to any data analytics portfolio.

---

⭐ If you found this project helpful, feel free to **star the repository** and share feedback!
