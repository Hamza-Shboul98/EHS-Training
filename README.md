# EHS-Training

Full-stack web development training tasks for my internship
at Electronic Health Solutions (EHS).

## Step 4 - SQL & MySQL

### Development Environment

- Laragon
- MySQL 8.4.3
- MySQL Workbench
- MySQL CLI
- Visual Studio Code
- Git & GitHub

### Database

Database name: `store_db`

The database represents a simple online store with five tables:

- users
- categories
- products
- orders
- order_items

### Project Files

| File | Description |
|---|---|
| [erd.png](sql/erd.png) | Entity Relationship Diagram |
| [01_schema.sql](sql/01_schema.sql) | Database and table creation |
| [02_seed.sql](sql/02_seed.sql) | Sample data insertion |
| [03_crud.sql](sql/03_crud.sql) | CRUD operations, search, and pagination |
| [04_reports.sql](sql/04_reports.sql) | Joins, aggregation, and reports |
| [05_indexes.sql](sql/05_indexes.sql) | Database indexes |
| [06_views.sql](sql/06_views.sql) | Order details view |
| [07_transactions.sql](sql/07_transactions.sql) | Transactions and automatic rollback |
| [NOTES.md](sql/NOTES.md) | Technical documentation and test results |
| [Certificates](sql/certificates/) | Previous database course certificates |

### How to Run

Use MySQL 8.4.3 or a compatible MySQL version.

Start with a clean database environment where the
store_db tables do not already exist.

Execute the SQL files in the following order:

1. 01_schema.sql
2. 02_seed.sql
3. 03_crud.sql
4. 04_reports.sql
5. 05_indexes.sql
6. 06_views.sql
7. 07_transactions.sql

Use MySQL CLI to execute the transactions script
because it contains DELIMITER statements.

The transaction test calls are commented out
to prevent unintended data changes.

### Seed Data

| Table | Records |
|---|---:|
| users | 5 |
| categories | 4 |
| products | 20 |
| orders | 10 |
| order_items | 25 |

### Bonus Tasks

- Database Views
- Transactions with COMMIT and ROLLBACK
- Automatic exception handling
- Database Normalization (1NF, 2NF, 3NF)

### Learning Resources

Previous SQL and relational database courses completed
on ProgrammingAdvices are documented in NOTES.md,
along with their certificates.

These are presented as an alternative learning resource
to SQLBolt for mentor review.

### Author

Hamza Al-Shboul

Software Development Intern at Electronic Health Solutions (EHS).
