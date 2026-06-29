-- 11. Star schema: sales (fact) -> products, stores, customers (dimensions)

SELECT
    st.store_name,
    st.region,
    st.store_type,
    p.category,
    COALESCE(c.loyalty_tier, 'walk-in') AS loyalty_tier,
    s.quantity,
    s.net_amount
FROM sales AS s
INNER JOIN products AS p
    ON p.product_id = s.product_id
INNER JOIN stores AS st
    ON st.store_id = s.store_id
LEFT JOIN customers AS c
    ON c.customer_id = s.customer_id;



-- 12. Write ONE query that joins sales to products and stores (INNER) and to customers (LEFT JOIN,
-- because walk-ins have no customer_id), returning an analysis-ready table with store_name, region,
-- store_type, category, loyalty_tier, quantity and net_amount.

SELECT
    st.store_name,
    st.region,
    st.store_type,
    p.category,
    COALESCE(c.loyalty_tier, 'walk-in') AS loyalty_tier,
    s.quantity,
    s.net_amount
FROM sales s
INNER JOIN products p ON p.product_id = s.product_id
INNER JOIN stores st ON st.store_id = s.store_id
LEFT JOIN customers c ON c.customer_id = s.customer_id;

-- 13. Reconcile the row count after the join against your cleaned sales count and explain any difference
-- -- (e.g., excluded blanks).

SELECT COUNT(*) AS joined_row_count
FROM (
    SELECT s.transaction_id
    FROM sales s
    INNER JOIN products p ON p.product_id = s.product_id
    INNER JOIN stores st ON st.store_id = s.store_id
    LEFT JOIN customers c ON c.customer_id = s.customer_id
) AS joined_sales;

WITH cleaned_sales AS (
    SELECT *
    FROM sales
),
joined_result AS (
    SELECT s.transaction_id
    FROM sales AS s
    INNER JOIN products AS p
        ON p.product_id = s.product_id
    INNER JOIN stores AS st
        ON st.store_id = s.store_id
    LEFT JOIN customers AS c
        ON c.customer_id = s.customer_id
)
SELECT
    (SELECT COUNT(*) FROM cleaned_sales) AS cleaned_sales_count,
    (SELECT COUNT(*) FROM joined_result) AS joined_result_count,
    (SELECT COUNT(*) FROM cleaned_sales) - (SELECT COUNT(*) FROM joined_result) AS difference;