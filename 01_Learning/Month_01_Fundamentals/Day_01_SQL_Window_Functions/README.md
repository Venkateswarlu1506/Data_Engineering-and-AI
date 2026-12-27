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

## 13. Day 1 learning wrap-up (2026-12-27)

### What was practised

- Difference between aggregation with GROUP BY and row-preserving window calculations.
- OVER(), PARTITION BY, and ORDER BY.
- Behaviour of ROW_NUMBER(), RANK(), and DENSE_RANK().
- Filtering window results using a CTE because a window result is not available to the same query block's WHERE clause.
- Latest-record selection and deterministic tie-breaking.
- Deduplication: use ROW_NUMBER() with the business key in PARTITION BY and a meaningful deterministic sort order when exactly one row must be retained.

### Important patterns

Keep exactly one latest record per customer:

    WITH ranked_records AS (
        SELECT *,
            ROW_NUMBER() OVER (
                PARTITION BY customer_id
                ORDER BY updated_at DESC, record_id DESC
            ) AS rn
        FROM customers
    )
    SELECT * FROM ranked_records WHERE rn = 1;

Keep every record tied for the latest timestamp:

    WITH ranked_records AS (
        SELECT *,
            DENSE_RANK() OVER (
                PARTITION BY customer_id
                ORDER BY updated_at DESC
            ) AS date_rank
        FROM customers
    )
    SELECT * FROM ranked_records WHERE date_rank = 1;

Do not add a unique tie-breaker to the second pattern if the requirement is to preserve all rows tied on timestamp: doing so changes the ranking comparison and breaks the tie.

### Learner observations and next focus

- Strength: understands the purpose of partitioning and descending sort order after guided practice.
- Strength: correctly distinguished ROW_NUMBER, RANK, and DENSE_RANK for tied values.
- Needs reinforcement: reconstructing the complete syntax independently; one attempt omitted ROW_NUMBER() before OVER().
- Needs reinforcement: selecting the correct business ordering column; an order ID is not automatically a timestamp.
- Next practice: write the full latest-record CTE from a blank page, then practise deduplication using an order business key.

### Interview quick recall

1. Exactly one winner per business key: ROW_NUMBER() plus deterministic tie-breakers.
2. Preserve all rows tied for first place: RANK() or DENSE_RANK(); for filtering rank 1, both retain the same tied rows.
3. No gaps after ties: DENSE_RANK().
4. Gaps after ties: RANK().
5. Window functions preserve row-level detail; GROUP BY aggregates rows into groups.

### Completion checklist

- [x] Core concepts explained and discussed
- [x] Guided examples and ranking exercises attempted
- [x] CTE-based latest-record pattern practised
- [x] Interview comparison of ranking functions completed
- [ ] Rebuild the complete latest-record query independently without hints
- [ ] Execute examples against a SQL database and validate results