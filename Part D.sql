-- 19. Bin transaction net values into ranges (e.g., 0�99, 100�249, 250�499, 500�999, 1000�2499, 2500+).

SELECT
    CASE
        WHEN s.net_amount BETWEEN 0 AND 99 THEN '0-99'
        WHEN s.net_amount BETWEEN 100 AND 249 THEN '100-249'
        WHEN s.net_amount BETWEEN 250 AND 499 THEN '250-499'
        WHEN s.net_amount BETWEEN 500 AND 999 THEN '500-999'
        WHEN s.net_amount BETWEEN 1000 AND 2499 THEN '1000-2499'
        ELSE '2500+'
    END AS net_value_bin,
    COUNT(*) AS transaction_count,
    ROUND(SUM(s.net_amount), 2) AS total_net_revenue
FROM sales s
GROUP BY
    CASE
        WHEN s.net_amount BETWEEN 0 AND 99 THEN '0-99'
        WHEN s.net_amount BETWEEN 100 AND 249 THEN '100-249'
        WHEN s.net_amount BETWEEN 250 AND 499 THEN '250-499'
        WHEN s.net_amount BETWEEN 500 AND 999 THEN '500-999'
        WHEN s.net_amount BETWEEN 1000 AND 2499 THEN '1000-2499'
        ELSE '2500+'
    END
ORDER BY
    CASE net_value_bin
        WHEN '0-99' THEN 1
        WHEN '100-249' THEN 2
        WHEN '250-499' THEN 3
        WHEN '500-999' THEN 4
        WHEN '1000-2499' THEN 5
        WHEN '2500+' THEN 6
    END;

-- 20. Build the frequency table using a PivotTable (or COUNTIFS) AND a SQL CASE + GROUP BY query.

SELECT
    CASE
        WHEN s.net_amount BETWEEN 0 AND 99 THEN '0-99'
        WHEN s.net_amount BETWEEN 100 AND 249 THEN '100-249'
        WHEN s.net_amount BETWEEN 250 AND 499 THEN '250-499'
        WHEN s.net_amount BETWEEN 500 AND 999 THEN '500-999'
        WHEN s.net_amount BETWEEN 1000 AND 2499 THEN '1000-2499'
        ELSE '2500+'
    END AS net_value_bin,
    COUNT(*) AS frequency
FROM sales s
GROUP BY
    CASE
        WHEN s.net_amount BETWEEN 0 AND 99 THEN '0-99'
        WHEN s.net_amount BETWEEN 100 AND 249 THEN '100-249'
        WHEN s.net_amount BETWEEN 250 AND 499 THEN '250-499'
        WHEN s.net_amount BETWEEN 500 AND 999 THEN '500-999'
        WHEN s.net_amount BETWEEN 1000 AND 2499 THEN '1000-2499'
        ELSE '2500+'
    END
ORDER BY
    CASE net_value_bin
        WHEN '0-99' THEN 1
        WHEN '100-249' THEN 2
        WHEN '250-499' THEN 3
        WHEN '500-999' THEN 4
        WHEN '1000-2499' THEN 5
        WHEN '2500+' THEN 6
    END;

-- 21. Create a histogram or pivot chart of the distribution, with axis titles.

-- Suggested chart setup in Excel/Sheets:
-- X-axis: net_value_bin
-- Y-axis: frequency
-- Chart type: Column chart / Histogram

-- SQL output ready for charting
SELECT
    CASE
        WHEN s.net_amount BETWEEN 0 AND 99 THEN '0-99'
        WHEN s.net_amount BETWEEN 100 AND 249 THEN '100-249'
        WHEN s.net_amount BETWEEN 250 AND 499 THEN '250-499'
        WHEN s.net_amount BETWEEN 500 AND 999 THEN '500-999'
        WHEN s.net_amount BETWEEN 1000 AND 2499 THEN '1000-2499'
        ELSE '2500+'
    END AS net_value_bin,
    COUNT(*) AS frequency
FROM sales s
GROUP BY
    CASE
        WHEN s.net_amount BETWEEN 0 AND 99 THEN '0-99'
        WHEN s.net_amount BETWEEN 100 AND 249 THEN '100-249'
        WHEN s.net_amount BETWEEN 250 AND 499 THEN '250-499'
        WHEN s.net_amount BETWEEN 500 AND 999 THEN '500-999'
        WHEN s.net_amount BETWEEN 1000 AND 2499 THEN '1000-2499'
        ELSE '2500+'
    END
ORDER BY
    CASE net_value_bin
        WHEN '0-99' THEN 1
        WHEN '100-249' THEN 2
        WHEN '250-499' THEN 3
        WHEN '500-999' THEN 4
        WHEN '1000-2499' THEN 5
        WHEN '2500+' THEN 6
    END;

-- 22. INTERPRET: compare the mean and median, describe the skew, identify the typical basket vs the
-- large-order tail, and state one action it suggests (e.g., an upsell or bundling opportunity).

-- Interpretation:
-- The distribution is right-skewed because the mean transaction value is higher than the median, which means a smaller number of large orders pull the average upward. This suggests that most transactions are relatively modest, while a long tail of bigger baskets contributes disproportionately to revenue.
-- The typical basket is likely in the lower-to-mid ranges, such as ₱100–₱499 or ₱500–₱999, while the large-order tail is concentrated in the ₱1,000–₱2,499 and ₱2,500+ bins. This pattern indicates that the business should focus on encouraging smaller baskets to grow through bundling, add-ons, or targeted promotions, while also preserving strategies for high-value customers who place large orders.

   