-- Build filters: (a) all Luzon sales sorted by net_amount descending; (b) net_amount BETWEEN 100
-- AND 500; (c) IN (...) for three named stores; (d) LIKE for a product name. Reproduce ONE filter with
-- Excel AutoFilter and screenshot it.

-- (a) All Luzon sales sorted by net_amount descending
SELECT
    s.transaction_id,
    s.store_id,
    s.product_id,
    st.region,
    s.net_amount
FROM sales AS s
INNER JOIN stores AS st
    ON s.store_id = st.store_id
WHERE st.region = 'Luzon'
ORDER BY s.net_amount DESC;

-- (b) filter sales where net_amount is BETWEEN 100 AND 500
SELECT *
FROM sales
WHERE net_amount BETWEEN 100 AND 500;

-- (c) filter IN for three specific store branches
SELECT *
FROM stores
WHERE store_name IN ('Bahaghari Quezon City', 'Bahaghari Makati', 'Bahaghari Manila');

-- (d) filter products with a name using LIKE
SELECT *
FROM products
WHERE product_name LIKE '%goods%';
