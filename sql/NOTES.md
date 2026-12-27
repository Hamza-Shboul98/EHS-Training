# SQL & MySQL - Indexing Notes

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

## 4. Conclusion

Indexes can improve query efficiency by reducing
the number of rows that MySQL needs to examine.

However, indexes require additional storage and
may increase the cost of INSERT, UPDATE, and
DELETE operations.

The results above are optimizer estimates from
EXPLAIN, not measured execution-time improvements.