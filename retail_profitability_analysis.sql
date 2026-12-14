USE retail_project;

-- 1. Check total rows and sample records
SELECT COUNT(*) AS total_rows FROM superstore;
SELECT * FROM superstore LIMIT 10;

-- 2. Check missing / null or blank records in key columns
SELECT 
    SUM(CASE WHEN Sales IS NULL OR Sales = '' THEN 1 ELSE 0 END) AS missing_sales,
    SUM(CASE WHEN Profit IS NULL OR Profit = '' THEN 1 ELSE 0 END) AS missing_profit,
    SUM(CASE WHEN Category IS NULL OR Category = '' THEN 1 ELSE 0 END) AS missing_category
FROM superstore;

-- 3. Clean missing/null records
SET SQL_SAFE_UPDATES = 0;
DELETE FROM superstore
WHERE Sales IS NULL OR Profit IS NULL OR Category IS NULL OR `Sub-Category` IS NULL;

-- 4. Profit & Profit Margin % by Category and Sub-Category
SELECT 
    Category,
    `Sub-Category` AS sub_category,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND((SUM(Profit) / NULLIF(SUM(Sales), 0)) * 100, 2) AS profit_margin_pct
FROM superstore
GROUP BY Category, `Sub-Category`
ORDER BY profit_margin_pct ASC;

-- 5. Regional & Seasonal performance
SELECT 
    Region,
    CASE 
        WHEN MONTH(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) IN (12, 1, 2) THEN 'Winter'
        WHEN MONTH(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) IN (3, 4, 5) THEN 'Spring'
        WHEN MONTH(STR_TO_DATE(`Order Date`, '%m/%d/%Y')) IN (6, 7, 8) THEN 'Summer'
        ELSE 'Autumn'
    END AS Season,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY Region, Season
ORDER BY total_profit ASC;