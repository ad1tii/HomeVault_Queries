# 🏠 HomeVault – Household Asset Management System

> A relational database for tracking household assets, their purchases, warranties and maintenance history, built with **Microsoft SQL Server (T-SQL)**.

**Course:** Advanced Database Management Systems (ADBMS) &nbsp;|&nbsp; **Course Code:** 26MCAA06

---

## 📑 Table of Contents

- [Overview](#-overview)
- [Features](#-features)
- [Tech Stack](#-tech-stack)
- [Database Design](#-database-design)
- [Project Phases](#-project-phases)
- [Repository Structure](#-repository-structure)
- [How to Run](#-how-to-run)
- [Presentation](#-presentation)

---

## 📌 Overview

Households own many valuable items, like TVs, refrigerators and laptops, but details such as purchase invoices, warranty end dates and service history are usually scattered or lost.

**HomeVault** brings all of this into one structured database. It records:

- **What** each asset is (category, brand, model, serial number)
- **Where** it is kept (room)
- **Who** owns it (user)
- **When and where** it was bought (vendor, invoice, amount, payment method)
- **Warranty** coverage and status
- **Maintenance** history, cost and next service date

---

## ✨ Features

- Normalized schema with **9 related tables**
- Data integrity through **primary keys, foreign keys, UNIQUE, composite UNIQUE and CHECK constraints**
- Reporting with **joins, subqueries and aggregate functions**
- Reusable logic through a **view**, a **user-defined function** and a **stored procedure**
- Safe updates through **transactions** (`COMMIT`, `ROLLBACK`, `SAVEPOINT`), with demonstrations of **ACID** properties

---

## 🛠 Tech Stack

| Component | Technology |
|---|---|
| Database | Microsoft SQL Server |
| Language | T-SQL |
| Tool | SQL Server Management Studio (SSMS) |

---

## 🗄 Database Design

**Database name:** `HomeVaultDB`

### Entity-Relationship Diagram

```mermaid
erDiagram
    USERS ||--o{ ROOMS : owns
    USERS ||--o{ ASSETS : owns
    ROOMS ||--o{ ASSETS : contains
    CATEGORIES ||--o{ ASSETS : classifies
    BRANDS ||--o{ ASSETS : manufactures
    ASSETS ||--|| PURCHASES : "bought via"
    VENDORS ||--o{ PURCHASES : sells
    ASSETS ||--o{ WARRANTIES : "covered by"
    ASSETS ||--o{ MAINTENANCE : "serviced in"
```

### Tables

| # | Table | Description | References |
|---|---|---|---|
| 1 | `users` | Household members with Admin / User roles | – |
| 2 | `categories` | Asset categories (Electronics, Kitchen Appliances, …) | – |
| 3 | `brands` | Manufacturers (Samsung, LG, Sony, …) | – |
| 4 | `vendors` | Stores where assets were bought | – |
| 5 | `rooms` | Rooms in a user's home | `users` |
| 6 | `assets` | Each household item, with model and serial number | `users`, `rooms`, `categories`, `brands` |
| 7 | `purchases` | Invoice, date, amount and payment method | `assets`, `vendors` |
| 8 | `warranties` | Warranty provider, period and status | `assets` |
| 9 | `maintenance` | Service records, cost and next service date | `assets` |

### Key Constraints

| Constraint | Example |
|---|---|
| Primary Key | `asset_id`, `purchase_id`, `warranty_id` |
| Foreign Key | `assets.user_id → users.user_id` |
| UNIQUE | `assets.serial_number`, `users.email` |
| Composite UNIQUE | `purchases (vendor_id, invoice_number)`, `rooms (user_id, room_name)` |
| CHECK | `cost >= 0`, `purchase_amount > 0`, `end_date >= start_date`, `role IN ('Admin','User')` |

---

## 🚀 Project Phases

### Phase 1 – Proposal & Design
Problem statement, requirements and schema design.

### Phase 2 – Schema Creation & Basic Queries
| Topic | File(s) |
|---|---|
| Create database | `CREATE DB.sql` |
| Create tables and insert data | `* TABLE CREATION AND INSERTION.sql` |
| `SELECT`, `WHERE`, `ORDER BY` | `BASIC QUERIES (SELECT WHERE AND ORDER BY).sql` |
| `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY … HAVING` | `AGGREGATE FUNCTIONS.sql` |
| Data cleaning (NULL checks) | `CHECK NULL VALUES DATA CLEANING.sql` |

### Phase 3 – Advanced SQL
| Topic | File |
|---|---|
| `INNER JOIN`, `LEFT JOIN` | `Phase3_01_Joins.sql` |
| Nested and correlated subqueries | `Phase3_02_Subqueries.sql` |
| View: `AssetDetails` | `Phase3_03_Views.sql` |
| Query execution order | `Phase3_04_Execution.sql` |
| Function: `dbo.GetMaintenanceCost` | `Phase3_05.01_Function.sql` |
| Stored procedure: `GetMaintenance` | `Phase3_05.02_Procedure.sql` |

### Phase 4 – Transactions & Data Integrity
| Topic | File |
|---|---|
| `COMMIT` / `ROLLBACK` / `SAVEPOINT` | `Phase4_01_*.sql` |
| Atomicity | `Phase4_02_Atomicity.sql` |
| Concurrency | `Phase4_03_Concurrency.sql` |
| Constraint violation tests | `Phase4_04.01_Constraints.sql`, `Phase4_04.02_Constraints.sql` |
| Final validation | `Phase4_05_FinalValidation.sql` |

---

## 📂 Repository Structure

```
HomeVault/
├── 26MCAA06_ALL PHASES PPT_ADBMS.pptx   # Final presentation (all phases)
├── PHASE 1/                             # Proposal & design presentation
├── PHASE 2/
│   ├── PHASE 2 QUERIES/                 # DDL, DML, basic & aggregate queries
│   ├── PHASE 2 SCREENSHOTS/             # Query outputs
│   └── display all tables.sql
├── PHASE 3/
│   ├── PHASE 3 QUERIES/                 # Joins, subqueries, view, function, procedure
│   └── PHASE 3 SCREENSHOTS/
└── PHASE 4/
    ├── PHASE 4 QUERIES/                 # Transactions & constraints
    └── PHASE 4 SCREENSHOTS/
```

---

## ▶️ How to Run

1. Open **SQL Server Management Studio**.
2. Run `PHASE 2/PHASE 2 QUERIES/CREATE DB.sql` to create `HomeVaultDB`.
3. Run the table scripts **in this order** so that foreign keys resolve:

   `users` → `categories` → `brands` → `vendors` → `rooms` → `assets` → `purchases` → `warranties` → `maintenance`

4. Run `PHASE 2/display all tables.sql` to check the data.
5. Run the Phase 2, Phase 3 and Phase 4 query files.

> **Note:** The sample data uses dummy emails, phone numbers and passwords.

---

## 📊 Presentation

The complete project presentation, covering all four phases, is in
[`26MCAA06_ALL PHASES PPT_ADBMS.pptx`](26MCAA06_ALL%20PHASES%20PPT_ADBMS.pptx).
