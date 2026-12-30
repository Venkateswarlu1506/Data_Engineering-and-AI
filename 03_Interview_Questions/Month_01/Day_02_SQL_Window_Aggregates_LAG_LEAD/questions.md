# Day 2 Interview Questions — Window Aggregates, LAG and LEAD

## Conceptual questions

1. What is a running total, and how does SUM() OVER differ from GROUP BY?
2. What does PARTITION BY do in a window function?
3. Explain ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW.
4. What is the difference between UNBOUNDED PRECEDING and 2 PRECEDING?
5. In ROWS BETWEEN 3 PRECEDING AND CURRENT ROW, what is the maximum number of rows in the frame?
6. What is the difference between LAG() and LEAD()?
7. Why is ORDER BY important when using LAG() or LEAD()?
8. What does LAG() return for the first row by default?
9. Why might a CTE be useful when calculating a difference using LAG()?
10. How do you prevent division-by-zero errors in percentage calculations?

## Coding questions

1. Calculate cumulative sales per customer ordered by transaction date.
2. Calculate a rolling three-row sum per customer.
3. Return each order with the previous and next order amount.
4. Calculate the absolute difference between current and previous order amount.
5. Calculate percentage change from the previous order while handling zero and NULL values.
6. Find customers whose order amount increased compared with their previous order.
7. Calculate days between consecutive orders using LAG(order_date), using syntax appropriate to your SQL dialect.

## Senior-level scenario questions

### Scenario 1 — Deterministic ordering
Several orders for one customer have the same order_date. How would you make LAG() deterministic? What if no reliable tie-breaker exists?

### Scenario 2 — Late-arriving data
A historical order arrives after the daily pipeline has completed. How can it affect cumulative spend and previous/next order comparisons? How would you repair downstream results?

### Scenario 3 — Large partition
One customer has millions of order rows. What performance considerations arise when computing ordered window functions in a distributed engine such as Spark?

### Scenario 4 — NULL versus zero
The first order has no previous order. Should its percentage change be zero, NULL, or another value? Explain how the business definition determines the choice.

### Scenario 5 — Databricks versus Snowflake
Where would you calculate customer-level running totals: Databricks or Snowflake? Discuss data volume, transformation complexity, reuse, latency, cost and downstream consumers rather than assuming one platform is always better.

## Interview answer framework

For each answer:
1. Define the concept.
2. Explain the business purpose.
3. Show a concise SQL pattern.
4. Mention NULLs, ordering, data types or performance where relevant.
5. Connect it to the retail platform.

Do not memorize answers word for word. Practice explaining the reasoning.


---

# Answer Key and Worked Solutions

Use these as reference answers after attempting the questions. In interviews, explain the reasoning and trade-offs rather than reciting the wording.

## A. Conceptual answers

### 1. What is a running total, and how does SUM() OVER differ from GROUP BY?

A running total accumulates values in a defined order, such as each customer's cumulative order spend.

- `SUM(amount) OVER (...)` calculates an aggregate across a window but retains each input row.
- `GROUP BY customer_id` collapses rows into one result per customer (unless more grouping columns are selected).

Example:

```sql
SELECT
    order_id,
    customer_id,
    amount,
    SUM(amount) OVER (
        PARTITION BY customer_id
        ORDER BY order_date, order_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM customer_orders;
```

### 2. What does PARTITION BY do?

It divides the result set into independent groups for the window calculation. The running total or row numbering restarts for each customer when partitioned by `customer_id`. It does not collapse the rows.

### 3. Explain ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW.

It defines a frame starting at the first row of the current partition and ending at the row currently being evaluated. With SUM(), this is a cumulative sum when the window has an appropriate ORDER BY.

### 4. Difference between UNBOUNDED PRECEDING and 2 PRECEDING?

- `UNBOUNDED PRECEDING`: starts at the first row of the partition.
- `2 PRECEDING`: starts at up to two physical rows before the current row.

With `2 PRECEDING AND CURRENT ROW`, the frame contains at most three rows. At the beginning of a partition, fewer rows are available.

### 5. Maximum rows in ROWS BETWEEN 3 PRECEDING AND CURRENT ROW?

Four rows: up to three preceding rows plus the current row. At the beginning of a partition, the actual frame can contain fewer than four rows.

### 6. Difference between LAG() and LEAD()?

`LAG(expression)` reads a value from a preceding row in the ordered window. `LEAD(expression)` reads a value from a following row. Both retain the current row in the output.

### 7. Why is ORDER BY important with LAG() and LEAD()?

It defines the sequence that makes a row previous or next. Use the business timestamp (such as `order_date`) and a stable tie-breaker (such as `order_id`). If tied rows have no meaningful tie-breaker, the business must define the intended sequence; otherwise the previous/next relationship is ambiguous.

### 8. What does LAG() return for the first row by default?

NULL, because there is no preceding row. You can provide an offset and a default value, for example `LAG(amount, 1, 0)`, but use zero only if it is semantically correct. A missing prior order is not automatically the same as a prior order with amount zero.

### 9. Why use a CTE when calculating a difference with LAG()?

A CTE creates a query layer where the window result is named, then the outer query can reference it. In many SQL dialects, a SELECT-list alias cannot be reused by another expression in the same SELECT list.

### 10. How do you prevent division-by-zero errors?

Use `NULLIF(denominator, 0)`, which returns NULL when the denominator is zero:

```sql
numerator / NULLIF(denominator, 0)
```

Also consider NULL inputs, decimal precision and the business meaning of an undefined percentage.

## B. Coding solutions

Assume `customer_orders(order_id, customer_id, order_date, amount)`.

### 1. Cumulative sales per customer

```sql
SELECT
    order_id,
    customer_id,
    order_date,
    amount,
    SUM(amount) OVER (
        PARTITION BY customer_id
        ORDER BY order_date, order_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_sales
FROM customer_orders;
```

### 2. Rolling three-row sum per customer

```sql
SELECT
    order_id,
    customer_id,
    order_date,
    amount,
    SUM(amount) OVER (
        PARTITION BY customer_id
        ORDER BY order_date, order_id
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS rolling_3_order_sum
FROM customer_orders;
```

This is a three-row frame, not necessarily a three-calendar-day window. A time-based rolling window requires a different approach and is dialect-specific.

### 3. Previous and next order amount

```sql
SELECT
    order_id,
    customer_id,
    order_date,
    amount,
    LAG(amount) OVER (
        PARTITION BY customer_id
        ORDER BY order_date, order_id
    ) AS previous_amount,
    LEAD(amount) OVER (
        PARTITION BY customer_id
        ORDER BY order_date, order_id
    ) AS next_amount
FROM customer_orders;
```

### 4. Absolute difference between current and previous amount

```sql
WITH order_comparison AS (
    SELECT
        order_id,
        customer_id,
        order_date,
        amount,
        LAG(amount) OVER (
            PARTITION BY customer_id
            ORDER BY order_date, order_id
        ) AS previous_amount
    FROM customer_orders
)
SELECT
    order_id,
    customer_id,
    order_date,
    amount,
    previous_amount,
    ABS(amount - previous_amount) AS absolute_amount_difference
FROM order_comparison;
```

The first order's difference is NULL because its previous amount is NULL.

### 5. Percentage change with zero and NULL handling

```sql
WITH order_comparison AS (
    SELECT
        order_id,
        customer_id,
        order_date,
        amount AS current_amount,
        LAG(amount) OVER (
            PARTITION BY customer_id
            ORDER BY order_date, order_id
        ) AS previous_amount
    FROM customer_orders
)
SELECT
    order_id,
    customer_id,
    order_date,
    current_amount,
    previous_amount,
    (
        (CAST(current_amount AS DECIMAL(18, 4)) - previous_amount)
        / NULLIF(previous_amount, 0)
    ) * 100 AS percentage_change
FROM order_comparison;
```

The decimal cast helps avoid integer division in dialects where integer operands produce integer division. Confirm exact cast and precision rules for the target database. The result is NULL when the previous amount is NULL or zero.

### 6. Find orders whose amount increased compared with the previous order

```sql
WITH order_comparison AS (
    SELECT
        order_id,
        customer_id,
        order_date,
        amount,
        LAG(amount) OVER (
            PARTITION BY customer_id
            ORDER BY order_date, order_id
        ) AS previous_amount
    FROM customer_orders
)
SELECT
    order_id,
    customer_id,
    order_date,
    amount,
    previous_amount
FROM order_comparison
WHERE amount > previous_amount;
```

The first order for each customer is excluded because its previous amount is NULL and the comparison evaluates to unknown.

### 7. Calculate days between consecutive orders

First calculate the previous order date:

```sql
WITH order_dates AS (
    SELECT
        order_id,
        customer_id,
        order_date,
        LAG(order_date) OVER (
            PARTITION BY customer_id
            ORDER BY order_date, order_id
        ) AS previous_order_date
    FROM customer_orders
)
SELECT
    order_id,
    customer_id,
    order_date,
    previous_order_date,
    DATEDIFF(day, previous_order_date, order_date) AS days_since_previous_order
FROM order_dates;
```

The `DATEDIFF` argument order and signature vary by database. The example uses the common Snowflake/SQL Server-style form; check the target engine's syntax. PostgreSQL, for example, can subtract DATE values directly to get a day count.

## C. Senior-level scenario answers

### Scenario 1 — Several orders share the same order_date

Add a stable, meaningful tie-breaker to the window ordering, for example:

```sql
ORDER BY order_date, order_id
```

This makes the ordering deterministic if `order_id` is unique and its ordering is an acceptable tie-breaker. Do not assume an arbitrary ID represents true business chronology. If no reliable sequence exists, clarify the business rule or treat same-timestamp events as tied; do not claim a deterministic previous/next relationship that the data cannot support.

### Scenario 2 — A historical order arrives late

The late order can change cumulative totals for that customer from its chronological position onward. It can also change the LAG/LEAD relationship for the inserted order and its neighbours.

A robust response:
1. Persist the source event/order and its business timestamp.
2. Detect the affected customer and earliest affected order date.
3. Recompute the affected customer's ordered calculations (or the affected date range with sufficient lookback).
4. Make the correction idempotent so retries do not duplicate orders.
5. Validate row counts, uniqueness and reconciled totals.
6. Publish the corrected downstream data and monitor the repair.

The precise recomputation boundary depends on whether downstream outputs are full snapshots, incremental aggregates or materialized tables.

### Scenario 3 — One customer has millions of rows in Spark

An ordered window requires rows for each partition key to be colocated and sorted. A single extremely large customer partition can become a hot key, causing a long-running task, memory pressure, spill to disk and poor parallelism.

Possible mitigations:
- Inspect the physical plan, task skew and shuffle metrics first.
- Project and filter unnecessary columns/rows before the window.
- Pre-aggregate at a coarser grain if that preserves the required business semantics.
- Process unusually large keys separately when justified.
- Consider whether the calculation can be expressed as incremental state or a different data model.

Simply repartitioning by customer does not split one customer's ordered sequence across independent tasks without additional logic. Salting can break ordering semantics and must not be applied blindly.

### Scenario 4 — Should the first order's percentage change be zero or NULL?

Usually NULL is the honest result because there is no previous order to compare with. Zero means a valid comparison produced no change, which is different from no comparison being possible. Use zero or another default only when the business definition explicitly requires it, and document that choice.

### Scenario 5 — Databricks or Snowflake for customer running totals?

There is no universal winner.

- Choose Databricks when the calculation is part of a broader Spark transformation, needs complex processing of large files/events, or sits naturally in a Delta Lake pipeline.
- Choose Snowflake when the data is already curated in Snowflake, the calculation is SQL-centric, and warehouse consumers need the result there.
- Consider data movement, duplicated logic, operational ownership, latency, warehouse/cluster cost, concurrency and downstream reuse.
- Avoid moving large datasets between platforms just to execute a simple window function unless the wider architecture justifies it.

For this retail platform, calculate it in the platform that owns the relevant curated layer and publish a governed, tested result for dbt/BI consumers. Keep one authoritative definition to avoid inconsistent metrics.

## D. Interview practice rubric

For each question, aim to:
- Explain the concept accurately in plain English.
- Write valid SQL with correct partitioning and deterministic ordering.
- Handle NULLs, zero denominators and data types.
- Explain at least one production risk and mitigation.
- Justify the platform choice based on requirements and trade-offs.

**Practice rule:** Attempt the question first, then compare with this answer key. Re-type the SQL from memory rather than copying it.