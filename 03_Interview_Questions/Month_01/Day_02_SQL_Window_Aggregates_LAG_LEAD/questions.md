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
