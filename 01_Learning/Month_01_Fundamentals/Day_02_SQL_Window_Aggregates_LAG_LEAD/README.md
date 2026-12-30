# Day 2 — SQL Window Aggregates, Frames, LAG and LEAD

## Learning objectives

By the end of this lesson, you should be able to:
- Calculate a cumulative total per customer.
- Explain and use a window frame.
- Retrieve previous and next row values with LAG() and LEAD().
- Calculate amount differences and percentage changes safely.
- Choose a deterministic business ordering for sequential calculations.

## 1. Running totals

A running total accumulates values in a defined order. In the retail platform, it can show each customer's cumulative spend over time.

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
    ) AS running_total
FROM customer_orders;
```

### How to read it
- `SUM(amount)`: aggregate the amount values.
- `OVER (...)`: calculate the aggregate as a window function while retaining individual rows.
- `PARTITION BY customer_id`: restart the calculation for each customer.
- `ORDER BY order_date, order_id`: define chronological order and a deterministic tie-breaker.
- `ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW`: include rows from the first row in the current partition through the current row.

## 2. Window frames

A window frame defines which rows around the current row participate in the window calculation.

- `ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW`: cumulative calculation from the partition's first row.
- `ROWS BETWEEN 2 PRECEDING AND CURRENT ROW`: up to two preceding physical rows plus the current row (maximum three rows).
- `ROWS BETWEEN 3 PRECEDING AND CURRENT ROW`: up to three preceding physical rows plus the current row (maximum four rows).

At the beginning of a partition, fewer rows may be available. `CURRENT ROW` means the row currently being evaluated, not the final row in the partition.

## 3. LAG() and LEAD()

`LAG(expression)` retrieves a value from a preceding row in the ordered window. `LEAD(expression)` retrieves a value from a following row.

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

The first row has no previous row, so LAG() returns NULL by default. The last row has no following row, so LEAD() returns NULL by default.

**Important:** LAG and LEAD need an ORDER BY clause to define what previous and next mean. Use the business sequence (for example, order_date) and a stable tie-breaker (for example, order_id).

## 4. Difference and percentage change

A CTE lets us calculate the window value first, then use its alias in the outer query.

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
    current_amount - previous_amount AS amount_difference,
    (
        (current_amount - previous_amount)
        / NULLIF(previous_amount, 0)
    ) * 100 AS percentage_change
FROM order_comparison;
```

- Positive difference/percentage: increase.
- Negative difference/percentage: decrease.
- First row: previous amount is NULL, so the difference and percentage are NULL.
- Previous amount equals zero: `NULLIF(previous_amount, 0)` prevents division by zero by returning NULL.

**Data type note:** In databases where integer division truncates decimals, cast one operand to an appropriate decimal type. Cast syntax varies by database (for example, SQL Server, PostgreSQL, Oracle and Snowflake have dialect differences).

## 5. Retail platform use cases

- Customer cumulative spend for customer lifetime value.
- Rolling order totals for customer behaviour analysis.
- Compare each order with the previous order to detect spend changes.
- Compare inventory snapshots with previous/next snapshots.
- Build analytical features for customer segmentation and downstream reporting.

These calculations can be performed in the warehouse or Spark SQL depending on data volume, platform architecture, latency, cost and where the curated data is consumed.

## 6. Production considerations

1. **Ordering matters:** Do not assume an order ID represents chronology. Use the business timestamp and a stable tie-breaker.
2. **Tied timestamps:** Add a deterministic secondary sort column when one exact sequence is required.
3. **NULL handling:** Decide whether missing prior values should remain NULL or be replaced with a default. Do not silently convert missing history to zero unless the business definition says so.
4. **Division by zero:** Protect percentage calculations with NULLIF or a dialect-appropriate safe-divide pattern.
5. **Data types:** Avoid unintended integer division and rounding.
6. **Late-arriving data:** A newly ingested historical order can change downstream running totals and LAG/LEAD results. Define how affected records are recomputed.

## Memory pattern

- Running total: `SUM → OVER → PARTITION → ORDER → FRAME`
- Previous value: `LAG`
- Next value: `LEAD`
- Safe percentage: `(current - previous) / NULLIF(previous, 0) * 100`

## Day 2 self-assessment

Concepts covered in guided practice:
- Running totals and partition resets.
- Cumulative vs rolling window frames.
- LAG and LEAD.
- CTE-based comparison of current and previous values.
- Percentage change and division-by-zero protection.

Next practice target: independently rebuild the complete queries without copying and execute them against a SQL database.
