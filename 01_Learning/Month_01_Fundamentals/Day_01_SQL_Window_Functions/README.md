# Day 1 — SQL Window Functions

**Track:** Month 1 — SQL, Python, and data engineering fundamentals  
**Topic:** `OVER`, `PARTITION BY`, `ORDER BY`, `ROW_NUMBER`, `RANK`, and `DENSE_RANK`

## 1. Definition

A SQL window function performs a calculation across a related set of rows while keeping the individual rows in the result. Unlike `GROUP BY`, which normally reduces multiple rows into grouped rows, a window function preserves row-level detail.

## 2. Business requirement

For the retail platform, analysts need to rank each customer's orders, identify highest-value orders, find each customer's latest order, and retain order-level detail while calculating customer-level metrics.

## 3. Core syntax

```sql
FUNCTION_NAME(expression) OVER (
    PARTITION BY grouping_column
    ORDER BY sorting_column
)
```

- `PARTITION BY` divides rows into independent groups.
- `ORDER BY` defines the sequence inside each group.
- The function calculates a value for each row in the window.

## 4. Ranking functions

| Function | Behaviour when values tie |
|---|---|
| `ROW_NUMBER()` | Assigns a unique sequential number; ties remain separate rows |
| `RANK()` | Gives tied rows the same rank and leaves gaps |
| `DENSE_RANK()` | Gives tied rows the same rank without gaps |

For values 500, 500, 300:
- `ROW_NUMBER()`: 1, 2, 3 (which tied row gets 1 can be nondeterministic without a tie-breaker).
- `RANK()`: 1, 1, 3.
- `DENSE_RANK()`: 1, 1, 2.

## 5. Example: rank orders by amount for each customer

```sql
SELECT
    order_id,
    customer_id,
    order_date,
    amount,
    ROW_NUMBER() OVER (
        PARTITION BY customer_id
        ORDER BY amount DESC, order_id
    ) AS order_rank
FROM customer_orders;
```

The additional `order_id` sort makes the ordering deterministic when amounts are equal.

## 6. Example: second-highest distinct order amount per customer

```sql
WITH ranked_orders AS (
    SELECT
        order_id,
        customer_id,
        order_date,
        amount,
        DENSE_RANK() OVER (
            PARTITION BY customer_id
            ORDER BY amount DESC
        ) AS amount_rank
    FROM customer_orders
)
SELECT order_id, customer_id, order_date, amount
FROM ranked_orders
WHERE amount_rank = 2;
```

Use `DENSE_RANK` for the second-highest **distinct amount**. If the requirement asks for the second physical row, use `ROW_NUMBER` with a deterministic tie-breaker.

## 7. Execution pattern

1. Read rows from `customer_orders`.
2. `PARTITION BY customer_id` creates a logical window for each customer.
3. Rows in each customer window are ordered by amount descending, then order ID.
4. The ranking function assigns a value to each row.
5. The outer query filters the calculated rank.

A window function generally cannot be referenced in the same query block's `WHERE` clause because `WHERE` is logically evaluated before the window calculation. Use a CTE or subquery to filter its result.

## 8. Project connection

These patterns will be reused to select latest customer/order records, identify top-value orders, deduplicate source records, and build customer purchase analytics for Silver and Gold datasets.

## 9. Production considerations

- Add a deterministic tie-breaker when exactly one row must win.
- Clarify whether the requirement means second row or second distinct value.
- Decide how NULL amounts and dates should be handled.
- Validate duplicate and tie scenarios with test data.
- Inspect query plans and data volume before expensive sorts on large datasets.

## 10. Interview prompt

**Why can't you normally use a window-function alias in the `WHERE` clause of the same SELECT query?**

Expected direction: explain SQL logical query processing and show how a CTE or subquery makes the calculated value available to an outer query.

## 11. Memory technique

**PARTITION = group, ORDER = sequence, WINDOW FUNCTION = calculation without collapsing rows.**

## 12. Revision prompts

1. How is a window function different from `GROUP BY`?
2. What is the difference between `RANK` and `DENSE_RANK`?
3. When should you use `ROW_NUMBER`?
4. Why is a tie-breaker important?
5. Why filter a window-function result in an outer query?

## Completion checklist

- [ ] Concepts understood
- [ ] Examples typed and executed
- [ ] Assignment attempted independently
- [ ] Interview questions answered
- [ ] Day 1 revision completed
