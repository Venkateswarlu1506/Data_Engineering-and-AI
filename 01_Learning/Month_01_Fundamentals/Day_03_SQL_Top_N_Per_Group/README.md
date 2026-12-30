# Day 3 — SQL: Top N Records Per Group

**Date:** 2026-12-30  
**Goal:** Return the top N records independently within each business group.

## 1. Definition

Top N per group means ranking rows inside each group (for example, each customer or department), then retaining the required rank range.

## 2. Business requirement

Retail analysts need to identify each customer's two highest-value orders. This is different from selecting the two highest orders across the entire company.

## 3. Example

| customer_id | order_id | amount |
|---|---:|---:|
| C101 | 1 | 500 |
| C101 | 2 | 900 |
| C101 | 3 | 700 |
| C102 | 4 | 300 |
| C102 | 5 | 800 |
| C102 | 6 | 600 |

## 4. Architecture and flow

```mermaid
flowchart TD
    A[Retail orders source] --> B[Orders table]
    B --> C[Partition by customer]
    C --> D[Rank by amount descending]
    D --> E[Filter rank <= N]
    E --> F[Top orders per customer]
```

1. Read the orders table.
2. Partition rows by customer.
3. Sort each partition by the business ranking rule.
4. Assign a rank using a window function.
5. Filter the rank in an outer query.

## 5. Choosing the ranking function

| Function | Tie behavior | Choose it when |
|---|---|---|
| ROW_NUMBER() | Always unique sequence | Exactly N rows are required |
| RANK() | Ties share rank; gaps follow | Competition-style ranking is required |
| DENSE_RANK() | Ties share rank; no gaps | Top N distinct value levels are required |

For amounts 900, 900, 700, 600:
- ROW_NUMBER: 1, 2, 3, 4
- RANK: 1, 1, 3, 4
- DENSE_RANK: 1, 1, 2, 3

Therefore, ROW_NUMBER() <= 2 returns exactly two rows (assuming at least two rows). DENSE_RANK() <= 2 returns all rows in the top two distinct amount levels.

## 6. Guided SQL pattern

```sql
WITH ranked_orders AS (
    SELECT
        customer_id,
        order_id,
        order_date,
        amount,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY amount DESC, order_date DESC, order_id DESC
        ) AS rn
    FROM customer_orders
)
SELECT
    customer_id,
    order_id,
    order_date,
    amount
FROM ranked_orders
WHERE rn <= 2
ORDER BY customer_id, rn;
```

### Explanation

- The CTE calculates a row number for each order.
- PARTITION BY customer_id restarts the sequence for every customer.
- ORDER BY amount DESC puts the highest amount first.
- order_date and order_id are tie-breakers, making the choice deterministic.
- The outer query filters the calculated rank. Most SQL dialects do not allow a window function directly in the WHERE clause at the same query level.
- Some platforms support QUALIFY as an alternative; syntax and availability are dialect-specific.

## 7. Master project connection

Use the same pattern in the retail platform to:
- identify each customer's highest-value orders;
- identify the top-selling products per category;
- find the top three payment transactions per payment method;
- select the latest event per business key when paired with a suitable timestamp and tie-breaker.

## 8. Production considerations

- Confirm whether the business wants exactly N rows or all ties at the Nth rank.
- Decide how NULL amounts should be handled; NULL ordering differs across SQL engines.
- Use a meaningful tie-breaker with ROW_NUMBER() to make results deterministic.
- Apply safe filters before ranking when they do not change the business meaning.
- Ranking large partitions may require expensive sorting and memory; inspect execution plans and data distribution.

## 9. Common mistakes

1. Omitting PARTITION BY and accidentally ranking the whole table.
2. Using RANK or DENSE_RANK when exactly N rows are required.
3. Adding a unique ID to DENSE_RANK ordering when the requirement is to preserve ties on amount alone.
4. Filtering the window alias in the same query's WHERE clause.
5. Forgetting to define the treatment of NULL values.

## 10. Memory technique

Think:
- PARTITION BY = separate scoreboards.
- ORDER BY = ranking rule.
- Ranking function = tie policy.
- Outer WHERE / QUALIFY = select the winners.

## 11. Completion checklist

- [ ] Explain ROW_NUMBER, RANK and DENSE_RANK tie behavior.
- [ ] Write top N per group using a CTE without copying.
- [ ] Explain why a CTE/subquery or QUALIFY is needed.
- [ ] Complete the assignment and review the solution file only after attempting it.
