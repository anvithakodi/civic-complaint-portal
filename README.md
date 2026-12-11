
# Civic Complaint Portal

## 1. Project Overview

The Civic Complaint Portal is a DBMS mini project that helps citizens report civic issues such as water supply problems and damaged roads.

The system stores citizen details, ward information, officer details, complaints and complaint escalation records.

## 2. Objectives

- Allow citizens to register complaints.
- Categorise complaints into Water and Road issues.
- Assign officers to different wards.
- Track complaint status.
- Calculate average complaint resolution time.
- Maintain complaint escalation history.

## 3. Technologies Used

- MySQL
- SQL
- GitHub

## 4. Database Tables

1. Citizen
2. Ward
3. Officer
4. Complaint
5. Escalation_Log

## 5. Database Relationships

- One citizen can submit multiple complaints.
- One ward can receive multiple complaints.
- One officer can be assigned to multiple wards.
- One complaint can have multiple escalation records.

## 6. SQL Concepts Used

- Primary Keys and Foreign Keys
- NOT NULL and UNIQUE constraints
- CHECK constraints
- INNER JOIN
- GROUP BY and HAVING
- Subqueries
- Views
- Transactions
- COMMIT and ROLLBACK

## 7. Normalisation

The database is designed to follow Third Normal Form (3NF).

- Citizen information is stored separately.
- Officer information is stored separately.
- Ward information includes the assigned officer ID.
- Complaint records reference citizens and wards using foreign keys.
- Escalation history is maintained separately.

This reduces data duplication and improves consistency.

## 8. Project Files

- schema.sql – Creates database tables.
- seed.sql – Inserts sample records.
- queries.sql – Contains SQL queries.
- transaction.sql – Demonstrates COMMIT and ROLLBACK.
- README.md – Project documentation.

## 9. How to Run

1. Open MySQL Workbench.
2. Execute schema.sql.
3. Execute seed.sql.
4. Execute queries.sql.
5. Execute transaction.sql.

## 10. Author

Anvitha K

Alliance University
