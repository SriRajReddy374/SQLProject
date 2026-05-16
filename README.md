# SQL Student Database Management System 🗄️

![SQL](https://img.shields.io/badge/SQL-MySQL-blue?style=flat-square&logo=mysql)
![Version](https://img.shields.io/badge/Version-1.0.0-green?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-orange?style=flat-square)

## 📖 Description

A complete **SQL project** demonstrating database design and query writing skills using a **Student Database Management System**. Built with **MySQL**, this project covers all core SQL concepts from table creation to advanced queries.

---

## ✨ SQL Concepts Covered

| Concept | Details |
|---------|---------|
| 🏗️ DDL | `CREATE TABLE`, `CREATE DATABASE`, `CREATE VIEW` |
| ✏️ DML | `INSERT`, `UPDATE`, `DELETE`, `SELECT` |
| 🔗 JOINs | `INNER JOIN`, `LEFT JOIN` across 3 tables |
| 📊 Aggregates | `COUNT`, `AVG`, `SUM`, `GROUP BY`, `HAVING` |
| 🔍 Subqueries | Nested `SELECT` for filtered results |
| 👁️ Views | Virtual tables for reusable queries |
| 🔒 Constraints | `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `CHECK` |

---

## 🗂️ Database Schema

```
Students       Enrollments      Courses
----------     ------------     ----------
StudentID (PK) EnrollmentID(PK) CourseID (PK)
FirstName      StudentID (FK)   CourseName
LastName       CourseID  (FK)   Credits
Email          Grade            Department
Age
EnrollDate
```

---

## ▶️ How to Run

```sql
-- Open MySQL Workbench or any SQL client
-- Run the StudentDB.sql file

source StudentDB.sql;
```

Or paste the contents of `StudentDB.sql` into:
- [DB Fiddle](https://www.db-fiddle.com/)
- [SQLiteOnline](https://sqliteonline.com/)
- MySQL Workbench

---

## 👤 Author

**Srira** — [@SriRajReddy374](https://github.com/SriRajReddy374)
