# 📚 Library Management System – Advanced SQL Project

An advanced SQL project built in **MySQL**, modelling a fully normalised library database from scratch. Covers relational schema design, foreign key constraints, CRUD operations, CTAS, multi-table JOINs, and real-world business query solving.


---

## 📌 Project Overview

This project simulates a real library management system — the kind used by public libraries, universities, and institutions to track books, members, employees, branches, and borrowing activity. Rather than working with a flat dataset, this project builds the entire relational database from the ground up, enforces data integrity through foreign keys, and solves 11 business problems through structured SQL queries.

**Tool:** MySQL Workbench  
**Dataset source:** GitHub (open-source library dataset)  
**Tables designed:** 6 (Branch, Books, Employees, Members, Issued Status, Return Status)  
**Relationships modelled:** 6 foreign key constraints  

---

## 🗂️ Database Schema

The database `library_management_system` consists of 6 interrelated tables:

```
branch          ← manages → employees
employees       ← issues  → issued_status
members         ← issues  → issued_status
books           ← tracked → issued_status
issued_status   ← tracked → return_status
books           ← tracked → return_status
```

### Table Definitions

| Table | Primary Key | Description |
|---|---|---|
| `branch` | `branch_id` | Library branches and their managers |
| `books` | `isbn` | Book catalogue with pricing and availability |
| `employees` | `emp_id` | Staff records linked to branches |
| `members` | `member_id` | Registered library members |
| `issued_status` | `issued_id` | Records of books issued to members |
| `return_status` | `return_id` | Records of books returned |

### Entity Relationship Summary

```
branch (1) ──── (M) employees
members (1) ──── (M) issued_status
books (1) ──── (M) issued_status
employees (1) ──── (M) issued_status
issued_status (1) ──── (M) return_status
books (1) ──── (M) return_status
```

---



## 🎯 Business Problems Solved

11 real-world library management tasks solved through SQL:

| # | Task | Concept Used |
|---|---|---|
| 1 | Insert a new book record into the catalogue | INSERT, DML |
| 2 | Update a member's registered address | UPDATE, DML |
| 3 | Delete a specific issued record | DELETE, DML |
| 4 | Retrieve all books issued by a specific employee | SELECT, WHERE filter |
| 5 | List employees who have issued more than one book | GROUP BY, HAVING |
| 6 | Generate a book issue count summary table | CTAS, JOIN, GROUP BY |
| 7 | Retrieve all books in a specific category | SELECT, WHERE filter |
| 8 | Calculate total rental income by category | JOIN, GROUP BY, SUM |
| 9 | List employees with their branch manager's name | Self JOIN, Multi-table JOIN |
| 10 | Create a table of premium-priced books | CTAS, WHERE filter |
| 11 | Identify books not yet returned | LEFT JOIN, NULL check |

---

## 🔍 Key Insights & Findings

### 1. Full CRUD operations on a live relational database
Unlike flat-file analysis projects, this database enforces referential integrity — meaning a DELETE or INSERT that violates a foreign key constraint will be rejected by the engine. This mirrors real production database behaviour and demonstrates understanding of data integrity beyond just querying.

### 2. Self-JOIN reveals organisational hierarchy
Task 9 uses a self-join on the `employees` table — joining it to itself using `branch.manager_id` — to display each employee alongside their branch manager's name. This is a classic pattern used in HR systems, org chart tools, and any hierarchical data model.

### 3. LEFT JOIN with NULL check for unreturned books (Task 11)
Identifying books that have been issued but never returned requires a LEFT JOIN between `issued_status` and `return_status`, filtering for rows where `return_status.return_id IS NULL`. This is the standard pattern for finding "missing" records across related tables — a technique used in inventory management, logistics, and any system tracking item movement.

### 4. CTAS (Create Table As Select) for derived reporting tables
Tasks 6 and 10 use CTAS to materialise query results as new tables (`book_cnt`, `expensive_books`). This is a common data warehousing technique used to persist aggregated or filtered datasets for downstream reporting — equivalent to creating a summary view in a BI tool.

### 5. Rental income analysis reveals category-level revenue
Task 8 joins `books` and `issued_status` to compute total rental income per category. This tells library administrators which genres are generating the most revenue — directly informing procurement decisions (buy more of what gets borrowed) and pricing strategy.

### 6. Employee issue activity identifies high-volume staff
Task 5 surfaces employees who have issued more than one book using `HAVING COUNT(*) > 1`. Scaled to a real library, this query identifies the busiest staff members — useful for workload balancing, performance tracking, and shift planning.

---

## 💡 Recommendations

- **Automate overdue detection:** Extend Task 11 (unreturned books) by adding a date filter — books issued more than 14/30 days ago with no return record are overdue. A stored procedure running this query daily would replace manual tracking.
- **Dynamic pricing model:** The `expensive_books` table (Task 10) uses a static threshold. A more robust approach would calculate the threshold dynamically as `AVG(rental_price) + 1 STDEV` — flagging books that are statistically expensive relative to the catalogue.
- **Member activity segmentation:** Combine member data with `issued_status` to classify members as Active (issued in last 30 days), Lapsing (31–90 days), or Dormant (90+ days) — enabling targeted re-engagement campaigns.
- **Branch performance dashboard:** Join `branch`, `employees`, and `issued_status` to compare book issue volumes across branches — identifying high-performing locations and flagging underperforming ones.

---



## 📁 Repository Structure

```
Library_Management_SQL/
│
├── data/
│   ├── books.csv
│   ├── branch.csv
│   ├── employees.csv
│   ├── members.csv
│   ├── issued_status.csv
│   └── return_status.csv
│
├── Library_P2.sql          # Full SQL script — schema + tasks
└── README.md
```



---

## 👤 Author

**Sayed Ahtramul Haque**  
BBA Graduate 

---

## 📄 License

Dataset sourced from GitHub under open-source license. Project code is free to use for educational and portfolio purposes.
