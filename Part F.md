<!-- -- 29. Write a 1–2 page executive report that answers the SEVEN business questions, each backed by a
specific figure or chart from your analysis. --> -->

1. What is the overall revenue and profitability picture?
   Total net revenue was ₱27.1 million, gross margin was 31.4%, and 255,031 units were sold. This indicates a healthy base business with meaningful contribution after product costs.

2. Which regions drive the most revenue?
   Luzon generated ₱13.57 million in net revenue, ahead of Visayas at ₱7.89 million and Mindanao at ₱5.64 million. Luzon is therefore the primary engine of revenue and should remain the main focus for scaling.

3. Which store formats perform best?
   Standard stores generated ₱12.60 million, followed by Flagship stores at ₱9.86 million and Express stores at ₱4.66 million. Standard stores appear to be the strongest and most scalable format.

4. Which product categories contribute the most revenue?
   Tobacco & Liquor led with ₱6.40 million, followed by Health & Wellness at ₱4.81 million and Groceries at ₱4.73 million. These categories are the clearest commercial priorities.

5. Are there meaningful regional differences by category?
   The category-by-region cross-tab shows that Luzon dominates every major category, including Tobacco & Liquor at ₱3.22 million and Health & Wellness at ₱2.44 million. This suggests that category demand is not only strong overall, but especially concentrated in Luzon.

6. Is the business growing over time?
   Yes. Revenue increased from ₱12.44 million in 2024 to ₱14.66 million in 2025. The business is expanding across both years, with more transactions in 2025 than 2024.

7. What does the transaction distribution suggest about customer behavior?
   The average transaction value was ₱550, while the median was ₱250.50, indicating a right-skewed distribution where a smaller number of large orders lift the average. Most transactions are modest, while a tail of high-value orders contributes disproportionately to revenue.
<!-- 30. Give at least 3 concrete, number-backed RECOMMENDATIONS for management (e.g., 'Mindanao is
only ~21% of revenue — pilot targeted promotions to grow it'). Each recommendation must cite the
insight that supports it. -->

1. Prioritize targeted growth initiatives in Mindanao.
   Mindanao contributes only ₱5.64 million, or about 20.8% of total net revenue, versus ₱13.57 million in Luzon. A focused promotion and assortment plan in Mindanao could unlock material upside.

2. Expand the best-performing categories in the strongest regions.
   Tobacco & Liquor generated ₱6.40 million, while Health & Wellness and Groceries generated ₱4.81 million and ₱4.73 million respectively. These categories should receive stronger merchandising, placement, and promotional support, especially in Luzon.

3. Use bundling and upsell offers to lift the typical basket size.
   The average transaction value was ₱550, but the median was only ₱250.50, showing that many transactions are smaller than the average. Bundled offers and add-on prompts would be a practical way to lift basket size without depending only on large orders.

4. Continue strengthening Standard-store execution.
   Standard stores generated ₱12.60 million, materially above Flagship stores at ₱9.86 million and Express stores at ₱4.66 million. Management should protect the operating playbook that makes Standard stores so effective.

<!-- 31. Write for executives: lead with the answer, keep it concise, no raw SQL or screenshots of code. -->
- customer_id: Unique identifier for each customer record.
- gender: Customer gender.
- birth_year: Customer birth year.
- city: Customer city.
- loyalty_tier: Customer loyalty tier such as Blue, Silver, Gold, or Platinum.
- signup_date: Date the customer enrolled or signed up.

-- 32. Complete the Data Dictionary & Cleaning Log documenting every field and every cleaning decision. --> 
### Products
- product_id: Unique identifier for each product.
- product_name: Product name.
- category: Broad product category used in revenue analysis.
- subcategory: Product subcategory.
- brand: Product brand.
- unit_cost: Cost per unit.
- unit_price: Selling price per unit.

### Stores
- store_id: Unique identifier for each store.
- store_name: Store branch name.
- region: Geographic region such as Luzon, Visayas, or Mindanao.
- province: Store province.
- city: Store city.
- store_type: Store format such as Flagship, Standard, or Express.
- open_date: Date the store opened.

### Sales
- transaction_id: Unique identifier for each transaction.
- transaction_date: Date and time of the transaction.
- store_id: Store where the transaction took place.
- product_id: Product sold in the transaction.
- customer_id: Customer associated with the transaction; blank for walk-ins.
- quantity: Units sold in the transaction.
- unit_price: Unit selling price from the transaction line.
- discount_pct: Discount percentage applied.
- gross_amount: Gross sales amount before discounts.
- net_amount: Net sales amount after discounts.
- payment_method: Payment method used.

## 2. Cleaning Log

### File-level checks performed
- Imported all four source CSV files into the analysis environment.
- Verified row counts and compared them against the expected transaction and dimension tables.
- Checked for blank values and inconsistent formatting.

### Cleaning decisions and issues resolved
1. Sales file: 250 rows had blank gross_amount and net_amount values.
   - Decision: These rows were treated as incomplete transaction records and excluded from revenue-based analysis because net revenue could not be reliably calculated.

2. Customer join handling: Some sales records had no customer_id because they were walk-in transactions.
   - Decision: Used a LEFT JOIN to customers so walk-in transactions are preserved without losing the sales record.

3. Date handling: Transaction dates were stored as text in the sales file.
   - Decision: Converted them to a proper date/time format for year-based analysis and time-based grouping.

4. Numeric fields: Some sales values were imported as text and needed to be interpreted as numeric values for aggregation.
   - Decision: Converted monetary and quantity fields to numeric types before computing revenue, margin, and distribution statistics.

5. Product and store joins: A small number of records needed matching keys to connect to the dimension tables.
   - Decision: Used INNER JOINs for products and stores because the analysis requires valid product and store references for revenue segmentation.

## 3. Data Quality Summary
- Customers: 6,000 rows; no blank values found in the tested fields.
- Products: 120 rows; no blank values found in the tested fields.
- Stores: 24 rows; no blank values found in the tested fields.
- Sales: 49,286 rows; 250 rows had missing gross_amount and net_amount values.

