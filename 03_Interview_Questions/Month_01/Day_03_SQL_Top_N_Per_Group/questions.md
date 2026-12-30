# Day 3 — Interview Questions: Top N Per Group

## Conceptual

1. Explain the top N per group problem with a business example.
2. What is the difference between ROW_NUMBER(), RANK() and DENSE_RANK()?
3. How would you return exactly three records per department?
4. How would you include all records tied at third place?
5. Why is PARTITION BY important in top N queries?
6. Why should ROW_NUMBER() often include a deterministic tie-breaker?
7. Why can a window-function alias not normally be filtered in the same query's WHERE clause?
8. What is QUALIFY, and how does its availability differ across SQL dialects?

## Scenario-based

9. A customer has two orders with the same amount. The business wants exactly one of them in the top-one result. How do you decide which one wins?
10. A product category has four products tied for third place. The business says all ties must be included. Which ranking approach would you use?
11. Your top N query is slow on a very large orders table. What would you investigate?
12. Some records have NULL amounts. What business and SQL decisions should be made before ranking?

## Coding

13. Write a query for the top two orders by amount per customer.
14. Write a query for the top three products by revenue per category, including ties at the third rank.
15. Write a query for the latest order per customer using a timestamp and deterministic tie-breaker.
