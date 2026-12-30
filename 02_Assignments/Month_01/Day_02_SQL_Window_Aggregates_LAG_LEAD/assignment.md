# Day 2 Assignments — Window Aggregates, Frames, LAG and LEAD

**Instructions:** Attempt each question without looking at lesson examples. Do not add solutions to this file until your attempt has been reviewed.

Assume this table:

```sql
customer_orders(
    order_id,
    customer_id,
    order_date,
    amount
)
```

Sample rows:

| order_id | customer_id | order_date | amount |
|---:|---|---|---:|
| 101 | C101 | 2026-01-01 | 500 |
| 102 | C101 | 2026-01-02 | 300 |
| 103 | C101 | 2026-01-03 | 700 |
| 104 | C102 | 2026-01-01 | 200 |
| 105 | C102 | 2026-01-02 | 400 |
| 106 | C102 | 2026-01-03 | 600 |

## Exercise 1 — Running total

Write a query returning order_id, customer_id, order_date, amount and running_total.

Requirements:
- Use SUM() as a window function.
- Restart the total for each customer.
- Order by order_date ascending, then order_id ascending.
- Use an explicit ROWS frame from UNBOUNDED PRECEDING to CURRENT ROW.

## Exercise 2 — Rolling total

Write a query that calculates a rolling sum of the current order and up to the two preceding orders for each customer.

Explain why the maximum frame size is three rows and why fewer rows are included at the beginning of a customer's partition.

## Exercise 3 — Previous and next order

Write a query that returns each order's amount, previous order amount and next order amount for the same customer.

Requirements:
- Use LAG() and LEAD().
- Partition by customer_id.
- Use order_date and order_id to establish sequence.

## Exercise 4 — Amount difference

Write a query that returns current_amount, previous_amount and amount_difference (current minus previous). Use a CTE or another clear SQL pattern to make the result of LAG() available to the outer calculation.

## Exercise 5 — Percentage change

Extend Exercise 4 to calculate percentage_change:

`(current_amount - previous_amount) / previous_amount * 100`

Protect against a previous amount of zero. Consider NULL values and decimal division.

## Exercise 6 — Explain the output

For one customer with amounts 500, 300, 700, 200 and 400 in chronological order:
1. Write the cumulative total after each order.
2. Write the result of ROWS BETWEEN 2 PRECEDING AND CURRENT ROW for each order.
3. Write the LAG(amount) and LEAD(amount) outputs.
4. Explain the first and last row's NULL values.

## Exercise 7 — Production scenario

A late-arriving order is inserted with an order_date earlier than the customer's latest order. Explain which running totals and LAG/LEAD values may change, and how you would ensure downstream reporting is corrected.

## Completion checklist

- [ ] I wrote Exercises 1–5 without copying lesson SQL.
- [ ] I checked my results against sample data.
- [ ] I explained window frames in my own words.
- [ ] I handled NULL and division-by-zero cases.
- [ ] I can explain the late-arriving-data scenario.
