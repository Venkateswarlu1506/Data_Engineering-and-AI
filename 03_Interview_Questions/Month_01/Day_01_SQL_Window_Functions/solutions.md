# Day 1 — SQL Window Functions: Interview Solutions

Use this answer key after attempting the questions in `questions.md`. SQL examples use broadly familiar syntax; adjust data types and dialect-specific functions for your database.

## A. Conceptual answers

### 1. What is a SQL window function?

A window function performs a calculation across a related set of rows while retaining each row in the result. Examples include ranking rows, calculating running totals, and accessing previous or next values.

### 2. How is a window function different from GROUP BY?

`GROUP BY` normally collapses input rows into groups and returns one row per group. A window function calculates across a window of related rows but preserves the individual rows.

### 3. PARTITION BY versus ORDER BY inside OVER()

- `PARTITION BY` defines independent groups; calculations restart for each partition.
- `ORDER BY` defines the sequence of rows within each partition. It is important for ranking and sequential calculations.

### 4. ROW_NUMBER(), RANK(), and DENSE_RANK()

For values 100, 90, 90, 80:

| Value | ROW_NUMBER | RANK | DENSE_RANK |
|---:|---:|---:|---:|
| 100 | 1 | 1 | 1 |
| 90 | 2 | 2 | 2 |
| 90 | 3 | 2 | 2 |
| 80 | 4 | 4 | 3 |

- `ROW_NUMBER()` assigns a unique sequential number to every row. If the ORDER BY values tie, add a stable tie-breaker when a repeatable winner is required.
- `RANK()` gives tied rows the same rank and leaves gaps after ties.
- `DENSE_RANK()` gives tied rows the same rank without gaps.

For the second-highest distinct salary, use DENSE_RANK. To return all rows at the second competition rank, use RANK. Clarify the business meaning of “second-highest.”

### 5. What is deterministic ordering?

An ordering is deterministic when the ORDER BY columns uniquely establish the intended sequence. If two rows tie on all ordering columns, their relative order is not guaranteed. Add a meaningful stable tie-breaker, such as a unique event ID, if the business semantics permit it.

### 6. Why use a CTE or subquery to filter a window result?

In many SQL dialects, a window function cannot be referenced in the WHERE clause of the same query block because WHERE is logically evaluated before the window calculation. Calculate the window value in a CTE/subquery, then filter it in the outer query. Some platforms also provide QUALIFY for this purpose.

### 7. Can a window function deduplicate records?

Yes. Use ROW_NUMBER() partitioned by the business key and ordered by a reliable precedence rule. Keep row number 1. The ordering must reflect which record should win (for example, latest source update timestamp, then a stable source sequence). Validate null keys, ties and audit requirements before deleting or excluding records.

## B. Coding solutions

Assume these illustrative tables:

- `employees(employee_id, department_id, salary)`
- `orders(order_id, customer_id, order_date, amount, status)`
- `customer_updates(customer_id, email, updated_at, source_sequence)`

### 1. Highest-paid employee in each department

To return all employees tied for the highest salary:

```sql
WITH ranked_employees AS (
    SELECT
        employee_id,
        department_id,
        salary,
        RANK() OVER (
            PARTITION BY department_id
            ORDER BY salary DESC
        ) AS salary_rank
    FROM employees
)
SELECT
    employee_id,
    department_id,
    salary
FROM ranked_employees
WHERE salary_rank = 1;
```

Use ROW_NUMBER instead if the requirement is exactly one employee per department, and add a business-approved tie-breaker.

### 2. Second-highest distinct salary in each department

```sql
WITH ranked_employees AS (
    SELECT
        employee_id,
        department_id,
        salary,
        DENSE_RANK() OVER (
            PARTITION BY department_id
            ORDER BY salary DESC
        ) AS salary_rank
    FROM employees
)
SELECT
    employee_id,
    department_id,
    salary
FROM ranked_employees
WHERE salary_rank = 2;
```

DENSE_RANK treats duplicate salary values as one distinct salary level. Departments with fewer than two distinct non-NULL salaries return no row.

### 3. Latest status record for every order

```sql
WITH ranked_status AS (
    SELECT
        order_id,
        status,
        updated_at,
        ROW_NUMBER() OVER (
            PARTITION BY order_id
            ORDER BY updated_at DESC, status_event_id DESC
        ) AS rn
    FROM order_status_history
)
SELECT
    order_id,
    status,
    updated_at
FROM ranked_status
WHERE rn = 1;
```

Here `status_event_id` is an illustrative unique tie-breaker; use the actual reliable event key in the source. If the requirement is to retain every row tied at the latest timestamp, use RANK() ordered only by updated_at DESC.

### 4. Identify duplicate customer records and retain one preferred record

```sql
WITH ranked_customers AS (
    SELECT
        customer_id,
        email,
        updated_at,
        source_sequence,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY updated_at DESC, source_sequence DESC
        ) AS rn
    FROM customer_updates
)
SELECT
    customer_id,
    email,
    updated_at,
    source_sequence
FROM ranked_customers
WHERE rn = 1;
```

This assumes the latest update wins and source_sequence resolves timestamp ties. Confirm that rule with the data owner. For auditability, retain rejected records or write them to a duplicate/quarantine table rather than silently deleting them.

### 5. Return every order tied for the highest amount per customer

```sql
WITH ranked_orders AS (
    SELECT
        order_id,
        customer_id,
        order_date,
        amount,
        RANK() OVER (
            PARTITION BY customer_id
            ORDER BY amount DESC
        ) AS amount_rank
    FROM orders
)
SELECT
    order_id,
    customer_id,
    order_date,
    amount
FROM ranked_orders
WHERE amount_rank = 1;
```

RANK returns all rows tied at the highest amount. DENSE_RANK would also return all top ties; the difference appears in later ranks.

## C. Senior-level scenario answers

### 1. Duplicate updates have identical timestamps

First define the business precedence rule with the source owner. If available, order by update timestamp and a reliable source sequence/event ID. If there is no reliable tie-breaker, do not invent one: quarantine ambiguous records, preserve all candidates, or apply an explicitly approved deterministic rule while recording that it is a technical tie-breaker rather than true chronology.

### 2. ROW_NUMBER query is slow on a large table

Inspect:
- Query plan and actual execution metrics.
- Rows scanned and filters applied.
- Partition cardinality and skew (one very large key can dominate).
- Sort/shuffle spill, memory and I/O.
- Whether the source is partitioned or clustered in a useful way.
- Whether unnecessary columns/rows are being processed before ranking.

Then filter/project early where semantically safe, improve data layout, address skew, or reduce the required dataset. Do not assume adding an index or repartitioning is always the answer; it depends on the database/engine and execution plan.

### 3. Business asks for the “second-highest order”

Clarify whether they mean:
- The second row after sorting, even if amounts tie (ROW_NUMBER with a tie-breaker).
- The second competition rank (RANK).
- The second distinct amount level (DENSE_RANK).

Also clarify whether they want one order or all orders tied at that level, and whether the comparison is per customer or across the entire dataset.

### 4. Multiple records share the latest update timestamp

If exactly one winner is required, use ROW_NUMBER with a documented, stable secondary precedence column. If every record at the latest timestamp is valid and must be retained, use RANK ordered by timestamp only. Preserve lineage/audit fields so the selection can be explained later.

## D. Interview practice rubric

A strong answer should:
1. Explain the business meaning before choosing the function.
2. Distinguish row number, competition rank and distinct rank.
3. Use the right partition key and business ordering.
4. Handle ties, NULLs and duplicate keys deliberately.
5. Explain how the query behaves at scale and how you would validate it.

**Practice rule:** Attempt each question first, then compare with this key. Re-type each query from memory rather than copying it.
