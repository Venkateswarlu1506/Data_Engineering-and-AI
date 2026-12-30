-- Day 3: Top N per group
-- Example 1: Exactly two orders per customer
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
SELECT customer_id, order_id, order_date, amount
FROM ranked_orders
WHERE rn <= 2
ORDER BY customer_id, rn;


-- Example 2: Top two distinct amount levels per customer, preserving ties
WITH ranked_orders AS (
    SELECT
        customer_id,
        order_id,
        amount,
        DENSE_RANK() OVER (
            PARTITION BY customer_id
            ORDER BY amount DESC
        ) AS amount_rank
    FROM customer_orders
)
SELECT customer_id, order_id, amount
FROM ranked_orders
WHERE amount_rank <= 2
ORDER BY customer_id, amount_rank;


-- Example 3: Top three products per category, including competition-rank ties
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
WHERE product_rank <= 3
ORDER BY category_id, product_rank;
