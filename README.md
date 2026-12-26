# Superstore Sales & Profitability Analysis

An end-to-end analysis of the Sample Superstore dataset: data cleaning and exploration in Excel, queries in SQL, an interactive Tableau dashboard, and a written insights report with recommendations.

Completed as Task 1 of the Data Analytics & Business Intelligence internship at Maincrafts Technology.

> **Note on the data:** Sample Superstore is a public US retail dataset, so all figures are in **USD**.

## Business questions

1. Which region generates the highest sales?
2. Which category is the most profitable?
3. Are discounts affecting profit?
4. Which month performs best?
5. What should management do about it?

## Tools

Excel (cleaning, pivot tables) | SQL (data extraction and aggregation) | Tableau Public (dashboard)

## Process

1. **Data audit and cleaning (Excel).** Imported 9,994 rows. Removed 1 duplicate (9,993 remain). Checked for blanks in the key numeric columns, inconsistent spellings in Region, Category, Segment and Ship Mode, stray spaces, and date and number formats. Dates were read as month/day/year.
2. **Exploratory analysis (Excel pivot tables).** Sales and profit by region, category and sub-category, discount level and month, plus top customers and products.
3. **SQL.** Aggregation queries are in `superstore_analysis.sql`.
4. **Dashboard (Tableau).** KPI cards, sales by region, monthly trend, category share, top customers, and filters for region, category and month.
5. **Report.** Findings and recommendations are in the PDF in this repo.

## Key results

| Metric | Value |
|---|---|
| Total sales | $2,296,919 |
| Total profit | $286,409 (12.5% margin) |
| Total orders | 5,009 |

**Region.** The West leads in both sales ($725.5K) and profit ($108.4K). Central has the weakest margin at 7.9%, against 12.5% overall.

**Category.** Technology is the most profitable category ($145.5K profit, 17.4% margin). Furniture sells $741.7K but earns only $18.5K profit (2.5% margin).

**Where money is lost.** Tables lose $17.7K (-8.6% margin) and Bookcases lose $3.5K. Supplies is also slightly negative.

**Discounts.** Average profit per row is positive up to a 20% discount and negative at every level above it. Rows with discounts over 20% add up to about **-$135K** profit. This is an association: some products may have been discounted heavily because they were already low-margin.

**Seasonality.** November is the best month ($352.5K), followed by December ($325.3K) and September ($307.6K). February is the weakest ($59.8K). Sales also grow from 2014 to 2017.

**Customers and products.** The top 10 customers account for under 7% of sales, so revenue is not concentrated. The top customer is Sean Miller ($25.0K), and the top product is the Canon imageCLASS 2200 copier ($61.6K).

## Recommendations

- Review or cap discounts above 20%, and check who approves deeper discounts.
- Investigate pricing and costs for Tables and Bookcases.
- Investigate why Central's margin is far below the other regions.
- Plan inventory and promotions ahead of the September to December peak.

## Repository contents

| File | Description |
|---|---|
| `Sample - Superstore.csv` | Original dataset |
| `cleaned_sale_data.xlsx` / `.csv` | Cleaned dataset |
| `superstore_analysis.sql` | SQL queries |
| `Maincraft Execution file.pdf` | Insights report |
| Dashboard screenshot | Tableau dashboard preview |

## Dashboard

[View the live dashboard on Tableau Public](https://public.tableau.com/app/profile/kajal.singh1227/viz/MainCraftstask1Dashboard/Dashboard1)

![Dashboard](dashboard.png)

## Limitations

- This is a guided practice task on a public dataset, not company data.
- The dataset has no cost field beyond profit, so the causes of losses are not proven.


## Part 2: Multi-table SQL analysis and KPI dashboard

Extends the analysis with two related tables (orders and customers) joined in MySQL, calculated KPIs, a customer segment comparison, and an interactive Tableau dashboard. All files are in the `Task2/` folder.

- Headline KPIs: $2.30M sales, $286K profit (12.47% margin), 793 customers, 5,009 orders, $458.56 average order value.
- Consumer is the largest segment (50.6% of sales, 46.8% of profit); Corporate customers spend the most each ($2,992); Home Office has the highest margin (14.05%).
- Discounts above 20% average a loss (-$97.24 per order line, -$135K in total).

[View the interactive Tableau dashboard](https://public.tableau.com/views/KPI_Dashboard_17982898115340/Dashboard1?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)
[Read the full report (PDF)](Task2/Report/Superstore_Business_Performance_Report-Task%202.pdf)


## Author

Kajal Singh | [LinkedIn](https://www.linkedin.com/in/kajal-singh-111a06220/)
