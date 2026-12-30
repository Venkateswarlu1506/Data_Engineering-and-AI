# Day 3 — Interview Solutions: Top N Per Group

## 1. Explain top N per group

It means selecting the highest or lowest N records separately inside each group. Example: the two highest-value orders for every customer, rather than the two highest orders across the entire company.

## 2. ROW_NUMBER vs RANK vs DENSE_RANK

- ROW_NUMBER assigns a unique sequential number to every row.
- RANK gives tied rows the same rank and leaves gaps after ties.
- DENSE_RANK gives tied rows the same rank but does not leave gaps.

For values 900, 900, 700, 600:
- ROW_NUMBER: 1, 2, 3, 4
- RANK: 1, 1, 3, 4
- DENSE_RANK: 1, 1, 2, 3

## 3. Exactly three records per department

Use ROW_NUMBER() OVER (PARTITION BY department_id ORDER BY metric DESC, stable_key) and filter row_number <= 3 in an outer query. The stable key makes tie resolution deterministic.

## 4. Include all records tied at third place

Use RANK() or DENSE_RANK() according to the intended definition of rank, ordering only by the metric whose ties must be preserved. Filter rank <= 3. Do not add a unique key to that ranking ORDER BY if doing so would break metric ties.

## 5. Why PARTITION BY?

It creates an independent ranking sequence for each group. Without it, the entire input is ranked as one set.

## 6. Why a deterministic tie-breaker?

If multiple rows have the same primary sort value, the database may choose their row-number order differently between executions or plans. Add a stable business key or timestamp/key combination when the requirement is to choose a single row.

## 7. Why use a CTE or subquery?

Window functions are evaluated after the WHERE filtering stage in the logical query processing order. Therefore, a window result generally cannot be filtered in the same query's WHERE clause. Calculate it in a CTE/subquery, then filter outside.

## 8. What is QUALIFY?

QUALIFY filters rows after window functions are evaluated in SQL dialects that support it. It can avoid a CTE for this pattern. It is not universally supported, so verify the target database's syntax.

## 9. Two equal top orders, but exactly one must win

Use ROW_NUMBER() and add an agreed tie-breaker, such as latest order_date and then highest order_id. Confirm the tie-break rule with the business owner; it should not be arbitrary.

## 10. Include all products tied for third place

Use RANK() ordered by revenue descending and filter rank <= 3. This returns all rows whose competition rank is 1, 2, or 3. DENSE_RANK() is also appropriate if “top three distinct revenue levels” is the intended business definition. Clarify the requirement.

## 11. Slow top N query

Investigate input volume, partition cardinality and skew, sort cost, filter selectivity, available indexes or clustering where relevant, execution plan, memory/spill behavior, and whether unnecessary columns are being read. Push down safe filters and select only needed columns before ranking. Validate that optimization does not change the business result.

## 12. NULL amounts

Ask whether NULL means unknown, invalid, or zero. Decide whether to exclude NULLs or rank them explicitly. Specify NULLS FIRST/LAST if supported, or use a CASE expression for portable explicit ordering. Do not silently treat unknown as zero.

## 13. Coding — top two orders per customer

```sql
WITH ranked_orders AS (
    SELECT
        customer_id,
        order_id,
        amount,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY amount DESC, order_id ASC
        ) AS rn
    FROM customer_orders
)
SELECT customer_id, order_id, amount
FROM ranked_orders
WHERE rn <= 2;
```

## 14. Coding — top three products per category, including ties

```sql
WITH ranked_products AS (
    SELECT
        category_id,
        product_id,
        product_name,
        revenue,
        RANK() OVER (
            PARTITION BY category_id
            ORDER BY revenue DESC
        ) AS product_rank
    FROM product_sales
)
SELECT category_id, product_id, product_name, revenue
FROM ranked_products
WHERE product_rank <= 3;
```

Use DENSE_RANK() instead if the business means the top three distinct revenue levels rather than competition ranking.

## 15. Coding — latest order per customer

```sql
WITH latest_orders AS (
    SELECT
        customer_id,
        order_id,
        order_date,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY order_date DESC, order_id DESC
        ) AS rn
    FROM customer_orders
)
SELECT customer_id, order_id, order_date
FROM latest_orders
WHERE rn = 1;
```

If the business wants every order tied on the latest timestamp, use RANK() ordered only by order_date DESC and filter rank = 1.

## Senior-level reminder

Always translate the wording into a tie policy before choosing a function:
- “Exactly N rows” → ROW_NUMBER.
- “Competition rank through N, include ties” → RANK.
- “Top N distinct metric values” → DENSE_RANK.

Then define NULL behavior, deterministic ordering, and performance expectations.
