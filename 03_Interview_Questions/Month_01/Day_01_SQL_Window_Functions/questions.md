# Day 1 — SQL Window Functions Interview Questions

Try answering without referring to the learning notes.

## Conceptual

1. What is a SQL window function?
2. How is a window function different from `GROUP BY`?
3. Explain `PARTITION BY` versus `ORDER BY` inside `OVER()`.
4. Compare `ROW_NUMBER()`, `RANK()`, and `DENSE_RANK()`.
5. What is deterministic ordering, and why does it matter?
6. Why use a CTE or subquery to filter a window-function result?
7. Can a window function be used to deduplicate records? Explain the approach and risks.

## Coding

1. Find the highest-paid employee in each department.
2. Find the second-highest distinct salary in each department.
3. Return the latest status record for every order.
4. Identify duplicate customer records and retain one preferred record.
5. Return every order tied for the highest amount per customer.

## Senior-level scenarios

1. A source sends duplicate customer updates with identical timestamps. How would you select a winning record reliably?
2. A query using `ROW_NUMBER` is slow on a very large table. What would you inspect before changing the SQL?
3. The business asks for the “second-highest order.” What clarification do you need before choosing `ROW_NUMBER`, `RANK`, or `DENSE_RANK`?
4. A customer has multiple records with the same latest update timestamp. How would you make deduplication deterministic and auditable?

## Answer review checklist

- [ ] Correct definition
- [ ] Clear explanation of behaviour
- [ ] Correct SQL syntax
- [ ] Handles ties and NULLs where relevant
- [ ] Explains production trade-offs
