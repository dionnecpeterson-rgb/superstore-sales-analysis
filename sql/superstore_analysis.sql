
-- Superstore Sales Performance Analysis
-- Tool: Google BigQuery

-- 1. Overall Business Metrics
SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT `Order ID`) AS unique_orders,
  ROUND(SUM(Sales), 2) AS total_sales,
  ROUND(SUM(Profit), 2) AS total_profit
FROM `carbon-scene-514701-t9.superstore_analysis.superstore`;


-- 2. Sales and Profit by Category
SELECT
  Category,
  ROUND(SUM(Sales), 2) AS total_sales,
  ROUND(SUM(Profit), 2) AS total_profit
FROM `carbon-scene-514701-t9.superstore_analysis.superstore`
GROUP BY Category
ORDER BY total_sales DESC;


-- 3. Profit Margin by Category
SELECT
  Category,
  ROUND(SUM(Sales), 2) AS total_sales,
  ROUND(SUM(Profit), 2) AS total_profit,
  ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS profit_margin
FROM `carbon-scene-514701-t9.superstore_analysis.superstore`
GROUP BY Category
ORDER BY profit_margin DESC;


-- 4. Profitability by Sub-Category
SELECT
  `Sub-Category`,
  ROUND(SUM(Sales), 2) AS total_sales,
  ROUND(SUM(Profit), 2) AS total_profit
FROM `carbon-scene-514701-t9.superstore_analysis.superstore`
GROUP BY `Sub-Category`
ORDER BY total_profit ASC;


-- 5. Discount Analysis
SELECT
  Discount,
  COUNT(*) AS number_of_records,
  ROUND(AVG(Profit), 2) AS average_profit,
  ROUND(SUM(Profit), 2) AS total_profit
FROM `carbon-scene-514701-t9.superstore_analysis.superstore`
GROUP BY Discount
ORDER BY Discount;


-- 6. Regional Performance
SELECT
  Region,
  ROUND(SUM(Sales), 2) AS total_sales,
  ROUND(SUM(Profit), 2) AS total_profit,
  ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS profit_margin
FROM `carbon-scene-514701-t9.superstore_analysis.superstore`
GROUP BY Region
ORDER BY total_sales DESC;
