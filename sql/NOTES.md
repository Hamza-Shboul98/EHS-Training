# SQL & MySQL - Training Notes

## Learning Resources & Certificates

Prior to this training task, I completed three database
courses on the ProgrammingAdvices platform by
Mohammed Abu-Hadhoud.

| Course | Completion Date | Certificate |
|---|---|---|
| Database Level 1 - SQL (Concepts and Practice) | 2026-03-08 | [View Certificate](certificates/database-level-1.pdf) |
| Database - SQL (Projects & Practice) | 2026-03-28 | [View Certificate](certificates/sql-projects-practice.pdf) |
| Database Level 2 - Concepts & T-SQL | 2026-09-27 | [View Certificate](certificates/database-level-2.pdf) |

These courses provided the SQL and relational database
foundation for this training task.

The practical tasks in this repository were implemented
and tested using MySQL 8.4.3.

The completed ProgrammingAdvices courses are documented
as an alternative learning resource to SQLBolt.
SQLBolt lessons were not completed as part of this task.

---

## 1. Indexes

The following indexes were created to optimize
product searches and customer order queries.

```sql
CREATE INDEX idx_products_name
ON products (name);

CREATE INDEX idx_orders_user_status
ON orders (user_id, status);
```

The first index supports product name searches.

The second is a composite index that supports
filtering orders by user ID and order status.

MySQL InnoDB already provides supporting indexes
for foreign keys when required. Therefore, a
separate index on user_id was not necessary.

## 2. Query 1 - Product Name Search

```sql
EXPLAIN
SELECT *
FROM products
WHERE name LIKE 'Key%';
```

### Before and After

| Metric | Before | After |
|---|---|---|
| type | ALL | range |
| key | NULL | idx_products_name |
| rows | 20 | 1 |
| filtered | 11.11% | 100% |
| Extra | Using where | Using index condition |

The estimated number of examined rows decreased
from 20 to 1, a reduction of 95%.

The query changed from a full table scan to
an index range scan.

## 3. Query 2 - Customer Orders by Status

```sql
EXPLAIN
SELECT *
FROM orders
WHERE user_id = 2
  AND status = 'paid';
```

### Before and After

| Metric | Before | After |
|---|---|---|
| type | ref | ref |
| key | fk_orders_users | idx_orders_user_status |
| rows | 3 | 2 |
| filtered | 25% | 100% |
| Extra | Using where | Using index condition |

The estimated number of examined rows decreased
from 3 to 2, a reduction of approximately 33.33%.

The composite index allows MySQL to search using
both user_id and status.

## 4. Indexing Conclusion

Indexes can improve query efficiency by reducing
the number of rows that MySQL needs to examine.

However, indexes require additional storage and
may increase the cost of INSERT, UPDATE, and
DELETE operations.

The results above are optimizer estimates from
EXPLAIN, not measured execution-time improvements.

---

## 5. Foreign Keys and ON DELETE Rules

The database uses foreign keys to maintain referential
integrity between related tables.

| Relationship | ON DELETE | Reason |
|---|---|---|
| categories → products | RESTRICT | Prevent deleting a category that contains products. |
| users → orders | RESTRICT | Preserve customer order history. |
| orders → order_items | CASCADE | Automatically delete related items when an order is deleted. |
| products → order_items | RESTRICT | Preserve historical order details. |

RESTRICT prevents deleting a parent record while related
child records exist.

CASCADE automatically deletes related child records
when the parent record is deleted.

These rules maintain referential integrity and prevent
orphaned records.

---

## Bonus - Transactions

The `07_transactions.sql` file demonstrates how to create
an order, insert order items, and decrease product stock
within a single transaction.

### Transaction Features

- START TRANSACTION to begin the transaction.
- COMMIT to save all changes when successful.
- ROLLBACK to undo all changes when an error occurs.
- EXIT HANDLER to handle SQL exceptions automatically.
- SIGNAL to raise custom errors.
- RESIGNAL to return the original error.
- LAST_INSERT_ID() to retrieve the newly created order ID.
- Conditional stock updates to prevent insufficient stock.

### Test Results

| Test | Result |
|---|---|
| Manual COMMIT | Passed |
| Manual ROLLBACK | Passed |
| Stored Procedure Creation | Passed |
| Automatic Error Detection | Passed |
| Automatic ROLLBACK | Passed |
| Stored Procedure Success | Passed |

### Automatic ROLLBACK Test

Executing `CALL create_test_order(100);` produced:

`ERROR 1644 (45000): Insufficient mouse stock`

| Property | Before | After |
|---|---:|---:|
| Total Orders | 11 | 11 |
| Total Order Items | 27 | 27 |
| Keyboard Stock | 28 | 28 |
| Mouse Stock | 49 | 49 |

All previous changes within the failed transaction
were rolled back successfully.

### Successful Transaction Test

Executing `CALL create_test_order(2);` completed successfully.

| Property | Before | After |
|---|---:|---:|
| Total Orders | 11 | 12 |
| Total Order Items | 27 | 29 |
| Keyboard Stock | 28 | 26 |
| Mouse Stock | 49 | 47 |

The new order total was 100.00.

### Implementation Notes

- This example demonstrates the Atomicity principle of ACID.
- AUTO_INCREMENT values may contain gaps after a rollback.
- Product IDs and prices are fixed for educational purposes.
- The procedure was created and tested using MySQL CLI 8.4.3
  after encountering a DELIMITER execution issue in MySQL Workbench.
- Test calls are commented out to prevent unintended data changes.

---

## Bonus - Database Normalization

The store_db database is designed using normalization principles
to reduce data redundancy and improve data integrity.

### First Normal Form (1NF)

- Each column contains a single atomic value.
- There are no repeating groups of columns.
- Each table has a primary key.
- Order items are stored in a separate table instead of storing
  multiple products in a single column.

### Second Normal Form (2NF)

- The tables satisfy 1NF.
- Non-key attributes depend on the entire candidate key.
- Product information is stored in the products table.
- Order information is stored in the orders table.
- Order item information is stored in the order_items table.
- Partial dependencies are avoided.

### Third Normal Form (3NF)

- The tables satisfy 2NF.
- Transitive dependencies between non-key attributes are avoided.
- Category information is stored separately in the categories table.
- Customer information is stored separately in the users table.
- Foreign keys are used to establish relationships between tables.

### Historical Unit Price

The products.price column represents the current product price,
while order_items.unit_price represents the price at the time
of purchase.

Storing the historical unit price ensures that:

- Previous orders remain accurate when product prices change.
- Historical invoices remain consistent.
- Sales and revenue reports use the actual purchase prices.

This is intentional and does not represent unnecessary redundancy,
because the two columns represent different facts.

### Order Total

The orders.total column stores the calculated order total
as required by the task.

It must remain consistent with the sum of quantity multiplied
by unit_price for all related order items.

### Conclusion

The database follows normalization principles to minimize
unnecessary redundancy, maintain data integrity, and simplify
data management.

---

## Development Notes

- The database was developed using MySQL 8.4.3.
- Laragon was used as the local development environment.
- MySQL Workbench and MySQL CLI were used to execute and test SQL statements.
- All seed records are demonstration data.
- The demo_only password values are placeholders for training
  purposes and are not suitable for production authentication.
