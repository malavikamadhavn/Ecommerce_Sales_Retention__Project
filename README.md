# E-commerce Sales, Profitability & Customer Retention Analysis

An end-to-end data analytics portfolio project examining **sales performance, profitability, discount impact, and customer retention** across three years of simulated e-commerce transaction data (`2023-01-01` to `2025-12-31`) using **Excel, SQL (MySQL & SQLite), Python, and Power BI**.

> **Dataset Disclosure:** This dataset is **simulated for portfolio practice** and does not represent a real company. Customer names and IDs are fictional, monetary values are shown in INR (`₹`) units as used in the project summary, discount patterns are descriptive (not causal), and customer engagement labels are rule-based indicators rather than machine-learning churn predictions.

---

## Key Metrics Snapshot (Cleaned Dataset)

After removing 8 incomplete records missing `Quantity`, `Sales`, or `Profit` (from 7,370 raw rows to **7,362** usable order lines) and filling 4 missing `State` values with `Unknown`:

| Metric | Value |
| --- | ---: |
| **Analysis Period** | `2023-01-01` – `2025-12-31` |
| **Total Sales** | `₹28,866,181.89` |
| **Total Profit** | `₹404,386.94` |
| **Profit Margin** | `1.40%` |
| **Total Orders** | `5,198` |
| **Unique Customers** | `875` |
| **Units Sold** | `11,605` |
| **Average Order Value (AOV)** | `₹5,553.32` |
| **Products / Categories / Regions / States** | `18` / `3` / `4` / `17` |
| **At-Risk Customers (>180 days inactive)** | `382` (`43.7%`) |
| **Estimated Revenue at Risk** | `₹2,180,833.96` |

*(Raw, uncleaned totals in `01_DATA/original_sales_data.csv` are `7,370` rows, `5,200` orders, `₹28,894,189.82` sales, and `₹399,816.08` profit.)*

---

## Project Objectives

- Evaluate overall revenue, profitability, and yearly/monthly trends.
- Compare sales and profit margin across product categories, regions, customer segments, and individual products.
- Examine how discount bands relate to profit margin.
- Measure customer recency, order frequency, and RFM patterns to flag customers needing re-engagement.
- Translate analytical findings into an interactive Power BI dashboard and actionable business recommendations.

---

## Tools & Technologies

| Tool | Purpose |
| --- | --- |
| **Microsoft Excel** | Initial data exploration, pivot-style summaries, recency checks, and overview sheets |
| **SQL (MySQL & SQLite)** | Data quality checks, KPI aggregations, discount band analysis, recency & repeat-order queries |
| **Python** | Data cleaning, EDA, RFM scoring, summary table generation, and visualizations (`pandas`, `numpy`, `matplotlib`, `seaborn`) |
| **Power BI & DAX** | Interactive dashboard development with custom KPI measures and retention visuals |

---

## Repository Structure

```text
ecommerce_sales_retention_project/
│
├── 01_DATA/
│   ├── original_sales_data.csv          # Raw simulated dataset (7,370 rows, DD-MM-YYYY dates)
│   ├── cleaned_sales_data.csv           # Cleaned order-line table (7,362 rows + Order_Month, Profit_Margin)
│   ├── customer_retention_summary.csv   # Customer-level RFM, engagement status & revenue at risk (875 rows)
│   ├── monthly_sales_summary.csv        # Monthly sales, profit, orders & margin (2023-01 to 2025-12)
│   ├── category_performance.csv         # Category-level sales, profit, quantity, orders & margin
│   ├── region_performance.csv           # Regional sales, profit, orders & margin
│   └── product_performance.csv          # Product-level performance sorted by profit (18 products)
│
├── 02_EXCEL/
│   ├── original_sales_data.csv          # Copy of raw source data
│   └── original_sales_data for excel.xlsx # Workbook with analysis sheets, recency check & Excel summary
│
├── 03_SQL/
│   ├── ecommerce_sales.csv.csv          # Raw data formatted with ISO dates (YYYY-MM-DD) for SQL import
│   ├── analysis.sql                     # SQLite analysis queries (KPIs, trends, discounts, recency, repeat rate)
│   └── ecommerce sales analysis sql.sql # MySQL schema, data quality checks & business queries
│
├── 04_PYTHON/
│   ├── analyze_ecommerce.py             # End-to-end cleaning, summary CSV export & chart generation script
│   ├── ecommerce_analysis.ipynb         # Clean, structured analysis notebook (KPIs, discounts, recency)
│   └── Ecommerce sales EDA.ipynb        # Detailed exploratory notebook with visuals & RFM quartile scoring
│
├── 05_POWER BI/
│   ├── E-commerce sales analysis dashboard.pbix.pbix  # Interactive Power BI dashboard file
│   ├── measures.dax                     # Reusable DAX measures for sales, profit & customer health
│   └── DASHBOARD_GUIDE.md               # Build guide, data model tips & dashboard QA checklist
│
├── 06_REPORTS/
│   ├── data_dictionary.md               # Column definitions for transaction & retention tables
│   ├── project_insights.md              # Written business insights & recommendations
│   └── project_summary.pdf              # One-page portfolio executive summary
│
└── README.md
```

---

## Dataset Schema

Full column definitions are documented in [`06_REPORTS/data_dictionary.md`](06_REPORTS/data_dictionary.md).

- **Order-line tables** (`original_sales_data.csv`, `cleaned_sales_data.csv`): `Order_ID`, `Order_Date`, `Customer_ID`, `Customer_Name`, `Segment`, `Region`, `State`, `Category`, `Product`, `Quantity`, `Sales`, `Discount`, `Profit` — plus derived `Order_Month` and `Profit_Margin` in the cleaned table.
- **Customer-level table** (`customer_retention_summary.csv`): `Customer_ID`, `Customer_Name`, `Sales`, `Profit`, `Orders`, `Last_Order_Date`, `First_Order_Date`, `Recency_Days`, `Customer_Tenure_Days`, `Average_Order_Value`, `Engagement_Status`, `Revenue_At_Risk_Estimate`.

---

## Key Insights (from Cleaned Data)

### 1. Yearly Trend: Rising Revenue, Compressing Margin
| Year | Sales | Profit | Profit Margin | Orders |
| --- | ---: | ---: | ---: | ---: |
| 2023 | `₹9,706,448.08` | `₹165,424.52` | `1.70%` | `1,751` |
| 2024 | `₹8,995,122.18` | `₹121,179.98` | `1.35%` | `1,722` |
| 2025 | `₹10,164,611.63` | `₹117,782.44` | `1.16%` | `1,725` |

2025 achieved the highest annual sales, but profit margin declined every year from `1.70%` (2023) to `1.16%` (2025).

### 2. Category Performance: Furniture Drives Volume but Loses Money
| Category | Sales | Profit | Quantity | Orders | Profit Margin |
| --- | ---: | ---: | ---: | ---: | ---: |
| **Technology** | `₹12,521,664.27` | `₹671,858.21` | `3,947` | `2,221` | `5.37%` |
| **Office Supplies** | `₹2,529,971.91` | `₹338,754.21` | `5,003` | `2,734` | `13.39%` |
| **Furniture** | `₹13,814,545.71` | `-₹606,225.48` | `2,655` | `1,572` | `-4.39%` |

- **Furniture** leads in sales (`47.9%` of total) yet generates a net loss of **`-₹606,225.48`**, pulled down by 4 loss-making products: **Storage Cabinet** (`-₹330,360.25`, `-8.38%`), **Study Table** (`-₹176,945.29`, `-4.71%`), **Bookshelf** (`-₹65,221.43`, `-2.99%`), and **Office Chair** (`-₹47,122.56`, `-1.68%`).
- **Technology** generates the highest total profit (`₹671,858.21`), led by **Headphones** (`₹199,658.78`, `11.92%`), **Monitor** (`₹150,885.94`, `2.05%`), and **USB-C Hub** (`₹128,679.79`, `10.24%`).
- **Office Supplies** earns the highest margin (`13.39%`), led by **Ballpoint Pens** (`24.68%`) and **Notebook Pack** (`22.88%`).

### 3. Regional Performance: Sales ≠ Profitability
| Region | Sales | Profit | Orders | Profit Margin |
| --- | ---: | ---: | ---: | ---: |
| **West** | `₹7,934,536.61` | `₹179,551.78` | `1,423` | `2.26%` |
| **East** | `₹5,699,045.86` | `₹160,670.73` | `1,062` | `2.82%` |
| **South** | `₹7,958,415.22` | `₹33,886.61` | `1,445` | `0.43%` |
| **North** | `₹7,274,184.20` | `₹30,277.82` | `1,268` | `0.42%` |

**West** generates the highest profit (`₹179,551.78`) and **East** achieves the highest profit margin (`2.82%`). **South** edges out West in cleaned sales (`₹7,958,415.22` vs. `₹7,934,536.61`, though West led marginally in the raw file before 8 incomplete rows were removed), yet South and North both earn under `0.5%` margin.

### 4. Segment Performance
| Segment | Sales | Profit | Profit Margin | Orders | Customers* |
| --- | ---: | ---: | ---: | ---: | ---: |
| **Consumer** | `₹18,737,192.31` | `₹369,152.04` | `1.97%` | `3,412` | `829` |
| **Corporate** | `₹6,432,471.46` | `₹86,109.16` | `1.34%` | `1,163` | `548` |
| **Small Business** | `₹3,696,518.12` | `-₹50,874.26` | `-1.38%` | `623` | `401` |

*\*Some customers placed orders across multiple segments, so segment customer counts sum to more than 875 unique customers.*

### 5. Discount Band vs. Profitability
| Discount Band | Order Lines | Sales | Profit | Profit Margin |
| --- | ---: | ---: | ---: | ---: |
| `0%` | `2,023` | `₹7,312,717.28` | `₹1,700,098.35` | `23.25%` |
| `1–10%` | `2,267` | `₹8,740,486.61` | `₹785,885.38` | `8.99%` |
| `11–20%` | `1,874` | `₹7,691,299.28` | `-₹621,216.24` | `-8.08%` |
| `>20%` | `1,198` | `₹5,121,678.72` | `-₹1,460,380.55` | `-28.51%` |

Every discount band **above `10%`** is net loss-making in this dataset, showing a strong descriptive association between heavier discounting and negative margins.

### 6. Customer Retention & Engagement
Measured against a snapshot date one day after the latest order (`2025-12-31`):

| Engagement Status | Rule (Recency Days) | Customers | Share |
| --- | --- | ---: | ---: |
| **Recently Active** | `≤ 90` days | `333` | `38.1%` |
| **Needs Attention** | `91–180` days | `160` | `18.3%` |
| **At Risk** | `> 180` days | `382` | `43.7%` |

- **Order Frequency:** `104` one-time buyers (`1 order`), `123` with `2 orders`, and `648` with `3+ orders` (including `413` with `5+ orders`).
- **Estimated Revenue at Risk:** `₹2,180,833.96` (calculated as one average order value per `At Risk` customer — a simple prioritization estimate, not a forecast of actual lost sales).

---

## Analysis Performed by Tool

- **Excel (`02_EXCEL/`):** Data exploration workbook containing raw data, summary pivots, `Recency check`, and an `Excel summary` sheet.
- **SQL (`03_SQL/`):**
  - `analysis.sql` (SQLite): KPIs, monthly trend, category/region performance, 10 lowest-profit products, discount bands, 90/180-day customer engagement status, and repeat-order distribution.
  - `ecommerce sales analysis sql.sql` (MySQL): Table creation (`ecommerce_analysis6.sales`), duplicate/null checks, yearly/monthly summaries, state/segment/category margins, top & loss-making products, customer frequency tiers, and 30/90-day recency classification.
- **Python (`04_PYTHON/`):**
  - `analyze_ecommerce.py`: Cleans raw CSV data, exports all summary CSVs, and saves 4 Matplotlib charts (`monthly_sales_profit.png`, `profit_by_category.png`, `profit_by_region.png`, `discount_vs_margin.png`).
  - `ecommerce_analysis.ipynb`: Structured walkthrough covering data cleaning, KPIs, monthly trends, category/region comparisons, discount-margin analysis, and rule-based retention.
  - `Ecommerce sales EDA.ipynb`: Exploratory notebook including Seaborn/Matplotlib charts, customer/state/product rankings, correlation check, and RFM quartile scoring (`R_Score`, `F_Score`, `M_Score`).
- **Power BI (`05_POWER BI/`):**
  - One-page **E-commerce Sales & Customer Health** dashboard with KPI cards, monthly trends, profit by category/region, discount vs. profit margin scatter plot, lowest-profit products table, customer engagement breakdown, and slicers.
  - DAX measures in [`05_POWER BI/measures.dax`](05_POWER%20BI/measures.dax) including `Total Sales`, `Total Profit`, `Profit Margin`, `Total Orders` (`DISTINCTCOUNT`), `Unique Customers`, `Units Sold`, `Average Order Value`, `At Risk Customers`, `Customers Needing Attention`, and `Estimated Revenue at Risk`.

---

## Business Recommendations

1. **Audit pricing and discounting on Furniture:** Review the 4 loss-making products (`Storage Cabinet`, `Study Table`, `Bookshelf`, `Office Chair`) alongside discount levels and cost context before changing assortment or pricing.
2. **Enforce discount guardrails:** Because order lines discounted above `10%` show negative aggregate margins in this dataset, test lower caps or approval thresholds—especially in the `Small Business` segment (`-1.38%` margin) and `North`/`South` regions.
3. **Evaluate sales and profit together:** Don't rely on revenue alone to judge regions or categories; monitor margin alongside revenue in Power BI.
4. **Run a targeted re-engagement test:** Pilot a win-back campaign with the `382` `At Risk` customers (and preventive outreach for the `160` `Needs Attention` customers) and measure actual response rate before projecting recovered revenue.

---

## How to Run / Explore Locally

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd ecommerce_sales_retention_project
   ```
2. **Python**
   - Install dependencies: `pip install pandas numpy matplotlib seaborn jupyter`
   - Open `04_PYTHON/Ecommerce sales EDA.ipynb` (reads `../01_DATA/original_sales_data.csv`).
   - *Note:* `04_PYTHON/analyze_ecommerce.py` and `04_PYTHON/ecommerce_analysis.ipynb` currently look for a `data/` subfolder (and `visuals/` for chart output). Point `DATA` to `ROOT / "01_DATA"` (or create a `data/` copy) before running them.
3. **SQL**
   - **SQLite:** Import `01_DATA/cleaned_sales_data.csv` into a table named `cleaned_sales_data` and execute `03_SQL/analysis.sql`.
   - **MySQL:** Run the schema in `03_SQL/ecommerce sales analysis sql.sql`, load `03_SQL/ecommerce_sales.csv.csv` (already ISO-dated `YYYY-MM-DD`) into `ecommerce_analysis6.sales`, and execute the analysis queries.
4. **Power BI**
   - Open `05_POWER BI/E-commerce sales analysis dashboard.pbix.pbix` in Power BI Desktop, or rebuild following [`05_POWER BI/DASHBOARD_GUIDE.md`](05_POWER%20BI/DASHBOARD_GUIDE.md) and [`05_POWER BI/measures.dax`](05_POWER%20BI/measures.dax) using `01_DATA/cleaned_sales_data.csv` and `01_DATA/customer_retention_summary.csv`.
   - Avoid directly summing sales across a join between `cleaned_sales_data` and `customer_retention_summary` (different table grains) to prevent double-counting.
5. **Reports**
   - Review [`06_REPORTS/project_summary.pdf`](06_REPORTS/project_summary.pdf) for a one-page overview and [`06_REPORTS/project_insights.md`](06_REPORTS/project_insights.md) for narrative insights.

---

## Limitations

- Data is simulated for portfolio demonstration and does not describe a real retailer.
- Discount–margin patterns are descriptive associations and do not prove causation.
- Recency thresholds (`90` / `180` days in SQLite/Python/Power BI; `30` / `90` days in the MySQL script) are illustrative and should be calibrated to a real business's repurchase cycle.
- `Revenue_At_Risk_Estimate` is a heuristic (`1 × AOV` per `At Risk` customer), not a churn prediction model.

---

## Author

**Malavika M S**  
B.Tech – Artificial Intelligence and Data Science  
`Data Analytics` | `Python` | `SQL` | `Excel` | `Power BI`
