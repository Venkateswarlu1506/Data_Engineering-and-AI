# Day 3 Assignment — Top N Per Group

**Instructions:** Attempt these without copying the lesson query. Do not open the solutions file until you have submitted your attempt for review.

## Exercise A — Exactly two orders per customer

Use this data:

| customer_id | order_id | amount |
|---|---:|---:|
| C101 | 1 | 500 |
| C101 | 2 | 900 |
| C101 | 3 | 900 |
| C101 | 4 | 700 |
| C102 | 5 | 300 |
| C102 | 6 | 800 |
| C102 | 7 | 600 |
| C102 | 8 | 800 |

Write a query using ROW_NUMBER() to return exactly two orders per customer. If amounts tie, use order_id as the tie-breaker.

## Exercise B — Top two distinct amount levels

Write a query using DENSE_RANK() to return every order belonging to each customer's two highest distinct amount levels.

Important: the ranking should preserve ties on amount.

## Exercise C — Business variation

The retail merchandising team wants the top three products by revenue within each product category.

Assume a table named product_sales with:
- category_id
- product_id
- product_name
- revenue

Write the SQL query. Decide which ranking function is appropriate if the business requires exactly three products per category.

## Explain your reasoning

1. Why is PARTITION BY necessary?
2. Why can ROW_NUMBER() produce a different winner when there is no tie-breaker?
3. What changes if the requirement says “include all products tied at third place”?
4. Why do we calculate the window function in a CTE or subquery before filtering?
