# Sales Performance Analysis | SQL & Snowflake

## Project Overview

This project focuses on analyzing sales performance and business profitability using SQL in Snowflake.

The objective is to transform transactional data into meaningful business insights by evaluating product performance, customer profitability, geographical distribution, revenue trends, and sales representative performance.

The project simulates a business environment and demonstrates how SQL can support data-driven commercial decision-making.

## Business Objectives

- Evaluate overall sales performance and profitability.
- Identify the best-performing products based on revenue and profit margin.
- Compare sales performance across regions, countries, and industries.
- Analyze monthly revenue trends and growth rates.
- Identify high-value customers and revenue concentration.
- Classify customers using the ABC analysis methodology.
- Evaluate sales representative performance and average transaction value.

## Dataset

The project uses a synthetic dataset generated directly in Snowflake.

| Dataset | Records | Description |
|---|---:|---|
| ACCOUNTS | 20 | Customer information, industry, country, region and account size |
| SALES | 200 | Sales transactions, products, quantities, prices, costs and sales representatives |

The dataset includes five products and four sales representatives.

**Note:** All records are fictional and generated for educational and portfolio purposes. Results should not be interpreted as actual business performance.

## Tools & Technologies

- **SQL:** Data querying, aggregation, business analysis and window functions.
- **Snowflake:** Cloud data warehouse, database creation and SQL execution.

## SQL Analysis

The project is organized into ten analytical sections:

| Section | Analysis |
|---|---|
| 01 | Database and schema creation |
| 02 | Table creation |
| 03 | Account data insertion |
| 04 | Synthetic sales data generation |
| 05 | Data validation |
| 06 | Overall sales performance and product profitability |
| 07 | Geographical and industry analysis |
| 08 | Monthly sales trends and Month-over-Month growth |
| 09 | Customer ranking, revenue concentration and ABC classification |
| 10 | Sales representative performance and average ticket |

### SQL Techniques Applied

The project demonstrates the use of:

- `SELECT`, `WHERE`, `GROUP BY` and `ORDER BY`
- Aggregate functions: `SUM()`, `COUNT()` and `ROUND()`
- `INNER JOIN` to combine sales and customer information
- Common Table Expressions (CTEs) using `WITH`
- Window functions: `LAG()`, `RANK()` and `SUM() OVER()`
- Conditional logic using `CASE WHEN`
- Date functions such as `DATE_TRUNC()` and `DATEADD()`
- Financial calculations, revenue variation and profit margins

## Key Business Findings

The analysis generated the following results from the synthetic dataset.

### Overall Performance

| KPI | Result |
|---|---:|
| Total Transactions | 200 |
| Total Units Sold | 2,100 |
| Total Revenue | €1,063,200 |
| Total Direct Costs | €495,800 |
| Total Profit | €567,400 |
| Overall Profit Margin | 53.37% |

### Product Performance

- **Consulting** generated the highest revenue (€322,320) and total profit (€170,320).
- **Cloud Services** achieved the highest profit margin (59.35%).
- **Hardware** recorded the lowest profit margin (48.09%).

### Geographical Performance

- **France** generated the highest country-level revenue (€284,320).
- **Europe** accounted for approximately 85.54% of total revenue.
- **The Netherlands** achieved the highest country-level profit margin (58.51%), although this result is based on one customer.

### Customer Analysis

- **AgriWorld** was the highest-revenue customer (€143,480).
- The five largest customers represented approximately 50.09% of total revenue.
- The ABC classification grouped customers according to their cumulative revenue contribution.

### Sales Representative Performance

- **Carlos** achieved the highest revenue (€303,800).
- Carlos also recorded the highest profit (€164,600) and profit margin (54.18%).
- Carlos had the highest average transaction value (€6,076).

### Monthly Sales Trends

- March 2026 recorded the highest monthly revenue (€102,568).
- March also achieved the highest Month-over-Month revenue growth (+35.29%).
- December 2026 contains partial-month data and should not be compared directly with complete months.

## Business Interpretation

The analysis illustrates several important commercial principles:

1. Revenue and profitability should be evaluated together.
2. Products with the highest revenue are not necessarily those with the highest profit margins.
3. Customer concentration analysis helps identify the importance of high-value accounts.
4. Geographical and industry analysis provides additional context for commercial performance.
5. Sales representative performance should consider revenue, profit, margin and average transaction value.

## Limitations

- The dataset is synthetic and does not represent actual customer or company activity.
- Sales dates are dynamically generated relative to the execution date.
- Profit represents revenue minus direct product costs; operating expenses and taxes are excluded.
- The analysis is descriptive and does not establish causal relationships.
- The ABC classification uses cumulative revenue thresholds of 80% and 95%.

## Repository Structure

```text
sales-performance-analysis/
│
├── README.md
│
└── Sales_Performance_Analysis.sql
```

## How to Run the Project

1. Access a Snowflake environment.
2. Open a SQL Worksheet.
3. Download or open `Sales_Performance_Analysis.sql`.
4. Execute the script sequentially, starting from the database and schema creation section.
5. Review the query results for each analytical section.

The script creates the database and tables, generates the synthetic data, validates the records and executes the business analysis queries.

**Important:** Running the full script again recreates the tables and regenerates the data.

## Author

**Laura Fanjul**

Economics Graduate | Big Data & Business Analytics

Interested in Data Analytics, Business Intelligence and data-driven business decision-making.

[GitHub Profile](https://github.com/laurafanjul)
