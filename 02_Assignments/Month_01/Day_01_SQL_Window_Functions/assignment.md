# Day 1 Assignment — SQL Window Functions

**Rule:** Attempt independently before looking up solutions. Submit your SQL for review.

## Table

Assume a table named `customer_orders`.

| Column | Type | Meaning |
|---|---|---|
| order_id | INT | Unique order identifier |
| customer_id | INT | Customer identifier |
| order_date | DATE | Order date |
| amount | DECIMAL(10,2) | Order amount |

## Exercise 1 — Row numbering

For every customer, assign a row number to orders from highest amount to lowest amount.

Return `order_id`, `customer_id`, `amount`, and `order_number`. If two orders have the same amount, make the ordering deterministic.

## Exercise 2 — Highest-value orders

Return all orders that have the highest amount for their customer. If two orders tie for highest amount, return both.

Return `order_id`, `customer_id`, and `amount`.

## Exercise 3 — Latest order

Return exactly one latest order per customer.

Return `order_id`, `customer_id`, `order_date`, and `amount`. If a customer has multiple orders on the same latest date, use a deterministic tie-breaker.

## Validation scenarios

Test your logic against:
- A customer with one order.
- A customer with several orders.
- Two orders with the same highest amount.
- Two orders with the same order date.
- A customer with no matching rows (should not appear).

## Submission

Paste your three SQL queries in the learning conversation for review. Do not add solutions here until the queries have been reviewed.
