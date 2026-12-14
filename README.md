# Retail-Profitability-Analysis-SQL-Python-PowerBI
End-to-end retail profitability analysis using SQL (MySQL), Python (Pandas/Seaborn), and Power BI on 9,994 Superstore transactions to identify margin leakage and regional trends.

# Retail Business Performance & Profitability Analysis

## 📌 Project Overview
An end-to-end data analytics project evaluating **9,994 retail transactions** from the Superstore dataset to uncover revenue drivers, margin erosion, seasonal demand spikes, and inventory turnaround bottlenecks using **MySQL, Python, and Microsoft Power BI**.

---

## 🛠️ Tools & Technologies Used
* **Database & Data Cleaning:** MySQL (`retail_profitability_analysis.sql`)
* **Exploratory Data Analysis & Correlation:** Python (Pandas, Matplotlib, Seaborn)
* **Data Visualization & BI:** Microsoft Power BI (DAX Measures, Interactive Slicers, KPI Cards)
* **Documentation:** Executive Project Report (PDF)

---

## 📊 Key Performance Highlights
* **Total Sales:** $2.30M
* **Total Profit:** $286.40K
* **Overall Profit Margin:** 12.47%
* **Cumulative Inventory Processing:** 40K Days

---

## 🔍 Key Analytical Insights
1. **Regional Profitability Imbalance:** The **West** ($0.73M sales, $0.11M profit) and **East** ($0.68M sales, $0.09M profit) regions lead bottom-line returns. However, the **Central** region generates $0.50M in sales (higher than South's $0.39M) but yields only **$0.04M in profit**, signaling heavy discounting or higher fulfillment costs.
2. **Autumn Demand Surge:** Sales peak significantly in **Autumn ($0.86M sales, $0.10M profit)**, outperforming Spring ($0.50M), Winter ($0.48M), and Summer ($0.46M) by over 70%.
3. **Sub-Category Profit Leakage:** **Technology** (up to +$42K) and **Office Supplies** (+$30K, +$18K) drive profitability, whereas specific **Furniture** sub-categories record net losses (-$3K).
4. **Inventory Turnaround vs. Profit:** Python correlation analysis confirmed near-zero linear correlation (`-0.0046`) between inventory processing days and profit, proving that margin erosion stems from product discounting rather than shipping delays.

---

## 💡 Strategic Recommendations
* **Restructure Furniture Pricing:** Audit discount thresholds on loss-making Furniture lines (-$3K) to stop margin leakage.
* **Optimize Central Region Margins:** Review regional promotional strategies in the Central market to match West/East profitability benchmarks.
* **Autumn Inventory Readiness:** Pre-stock high-margin Technology and Office Supplies before the Q3/Autumn demand spike ($0.86M).
* **B2B Segment Expansion:** Introduce bulk-order incentives for **Corporate (30.74%)** and **Home Office (18.70%)** segments to balance reliance on the Consumer segment (50.56%).

---

## 📁 Repository Structure
* `Superstore.csv` – Raw transactional dataset (9,994 records).
* `cleaned_superstore.csv` – Processed dataset with calculated profit margins, processing days, and seasonal tags.
* `retail_profitability_analysis.sql` – SQL scripts for data auditing, cleaning, and regional/seasonal aggregations.
* `*.ipynb` – Python notebook for feature engineering and correlation analysis.
* `correlation_heatmap.png` – Correlation matrix visual generated via Seaborn.
* `*.pbix` – Interactive Power BI dashboard file.
* `Retail Business Performance & Profitability Analysis Report.pdf` – Detailed 3-page executive report.
