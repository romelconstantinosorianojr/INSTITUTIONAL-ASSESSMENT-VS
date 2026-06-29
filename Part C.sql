    -- 14. Headline KPIs: Total Net Revenue, Total Units Sold, and Gross Margin %
SELECT
    ROUND(SUM(s.net_amount), 2) AS total_net_revenue,
    SUM(s.quantity) AS total_units_sold,
    ROUND(
        ((SUM(s.net_amount) - SUM(s.quantity * p.unit_cost)) / SUM(s.net_amount)) * 100, 
        2
    ) AS gross_margin_pct
FROM sales s
LEFT JOIN products p ON s.product_id = p.product_id;

-- 15. Build PivotTables for net revenue by region, by store type, and by category; and a Category × Region
-- cross-tab.

-- Net revenue by region
SELECT
    st.region,
    ROUND(SUM(s.net_amount), 2) AS net_revenue
FROM sales s
JOIN stores st ON st.store_id = s.store_id
GROUP BY st.region
ORDER BY net_revenue DESC;

-- Net revenue by store type
SELECT
    st.store_type,
    ROUND(SUM(s.net_amount), 2) AS net_revenue
FROM sales s
JOIN stores st ON st.store_id = s.store_id
GROUP BY st.store_type
ORDER BY net_revenue DESC;

-- Net revenue by category
SELECT
    p.category,
    ROUND(SUM(s.net_amount), 2) AS net_revenue
FROM sales s
JOIN products p ON p.product_id = s.product_id
GROUP BY p.category
ORDER BY net_revenue DESC;

-- Category × Region cross-tab (rows = category, columns = region)
SELECT
    p.category,
    ROUND(SUM(CASE WHEN st.region = 'Luzon' THEN s.net_amount ELSE 0 END), 2) AS luzon_net_revenue,
    ROUND(SUM(CASE WHEN st.region = 'Visayas' THEN s.net_amount ELSE 0 END), 2) AS visayas_net_revenue,
    ROUND(SUM(CASE WHEN st.region = 'Mindanao' THEN s.net_amount ELSE 0 END), 2) AS mindanao_net_revenue,
    ROUND(SUM(s.net_amount), 2) AS total_net_revenue
FROM sales s
JOIN products p ON p.product_id = s.product_id
JOIN stores st ON st.store_id = s.store_id
GROUP BY p.category
ORDER BY p.category;

-- 16. Reproduce the region and category summaries in SQL with GROUP BY (SUM, COUNT, AVG) and
-- confirm they match the pivots.

-- Region summary with SUM, COUNT, AVG (should match the region pivot totals)
SELECT
    st.region,
    ROUND(SUM(s.net_amount), 2) AS total_net_revenue,
    COUNT(*) AS transaction_count,
    ROUND(AVG(s.net_amount), 2) AS avg_net_revenue_per_transaction
FROM sales s
JOIN stores st ON st.store_id = s.store_id
GROUP BY st.region
ORDER BY total_net_revenue DESC;

-- Category summary with SUM, COUNT, AVG (should match the category pivot totals)
SELECT
    p.category,
    ROUND(SUM(s.net_amount), 2) AS total_net_revenue,
    COUNT(*) AS transaction_count,
    ROUND(AVG(s.net_amount), 2) AS avg_net_revenue_per_transaction
FROM sales s
JOIN products p ON p.product_id = s.product_id
GROUP BY p.category
ORDER BY total_net_revenue DESC;

-- 17. Compute year-over-year revenue (2024 vs 2025) and add ONE HAVING query (e.g., categories with
-- net revenue over ₱3,000,000).

-- Year-over-year revenue by year
SELECT
    CAST(strftime('%Y', s.transaction_date) AS INTEGER) AS sales_year,
    ROUND(SUM(s.net_amount), 2) AS total_net_revenue
FROM sales s
GROUP BY CAST(strftime('%Y', s.transaction_date) AS INTEGER)
ORDER BY sales_year;

--categories with net revenue over ₱3,000,000
SELECT
    p.category,
    ROUND(SUM(s.net_amount), 2) AS total_net_revenue
FROM sales s
JOIN products p ON p.product_id = s.product_id
GROUP BY p.category
HAVING SUM(s.net_amount) > 3000000
ORDER BY total_net_revenue DESC;

-- 18. INTERPRET: for each summary, write 2–3 sentences on what it MEANS for the business (e.g., which
-- region/category drives revenue, where margin is strongest, whether the business is growing).
-- Numbers alone do not earn full marks.

-- Interpretation:
-- The business is primarily driven by Luzon, which contributes the largest share of net revenue, followed by Visayas and Mindanao. This suggests that expansion, marketing, and inventory focus should remain strongest in Luzon while still supporting the other regions to improve balance.
-- Standard stores generate the highest net revenue, indicating that the core store format remains the strongest sales channel. Flagship stores also contribute significantly, while Express stores appear more opportunistic or lower-volume, so their role should be evaluated against operating costs and local demand.
-- Tobacco & Liquor is the top revenue category, with Health & Wellness and Groceries also making strong contributions. This means the business has clear category leaders that should be prioritized for merchandising, promotions, and stock availability, while smaller categories may need targeted growth strategies.
-- The category-by-region cross-tab shows that the same categories perform best in Luzon, which reinforces that regional demand is concentrated there. This indicates that the company can likely scale successful products and promotions more aggressively in Luzon before replicating them in other regions.
-- The grouped summaries confirm that the revenue pattern is consistent across both the pivots and the aggregate queries, so the business can trust these results for decision-making. The higher average revenue per transaction in stronger regions and categories suggests that customer spend is concentrated where the store network and product mix are most effective.
-- The year-over-year revenue trend indicates that the business is growing over time, as revenue is generated across both 2024 and 2025. The fact that several categories exceed the ₱3,000,000 revenue threshold also suggests the business is building a strong portfolio of high-performing product lines.
