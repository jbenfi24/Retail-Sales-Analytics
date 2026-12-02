# Retail Sales Analytics

## Project Overview
This project analyzes retail sales data using Microsoft SQL Server to identify sales trends, profitability, customer behavior, and opportunities for business improvement.

The dataset contains 9,994 retail transaction records from 2018 to 2021.

## Tools & Technologies
- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- Microsoft Excel
- GitHub
- Power BI (In Progress)

## Business Performance

| Metric | Result |
|---|---:|
| Total Revenue | $2,297,200.86 |
| Total Profit | $286,397.02 |
| Profit Margin | 12.47% |
| Total Orders | 5,009 |
| Unique Customers | 793 |
| Units Sold | 37,873 |
| Average Order Value | $458.61 |

## SQL Skills Demonstrated
- Aggregate Functions
- GROUP BY and HAVING
- Data Filtering and Sorting
- Common Table Expressions (CTEs)
- Window Functions (LAG, ROW_NUMBER)
- Customer Segmentation
- Year-over-Year Growth Analysis
- Data Quality Validation
- Business KPI Calculations

## Key Business Insights
- Revenue increased by approximately 51.4% between 2018 and 2021.
- Identified 299 distinct product names generating negative total profit.
- Every observed discount level of 30% or higher had a negative profit margin.
- Home Office customers had the highest profit margin at 14.03%.
- The Canon imageCLASS 2200 Advanced Copier generated approximately $61,600 in sales and $25,200 in profit.
- Annual revenue grew by 29.47% in 2020 and 20.36% in 2021.

## Business Recommendations
- Review high-discount pricing strategies to improve profitability.
- Investigate products consistently generating losses.
- Explore opportunities to grow the Home Office customer segment.
- Monitor seasonal sales trends to support inventory planning.

## Data Quality
- No duplicate Row IDs were identified.
- No missing values were found in the checked order IDs, customer IDs, product names, sales, or profit fields.
- 11 missing postal codes were identified and retained to preserve transaction information.

## Repository Files
- Analysis.sql: 17 SQL queries covering business performance and data validation.
- Superstore.xls: Retail sales dataset.
- README.md: Project documentation.

## How to Run
1. Create a database named RetailSalesAnalytics in Microsoft SQL Server.
2. Export the Orders worksheet from Superstore.xls as a CSV file.
3. Import it as dbo.Orders, using the underscore-separated column names referenced in Analysis.sql and appropriate numeric and date types.
4. Open and execute Analysis.sql in SSMS.

## Next Steps
Develop an interactive Power BI dashboard to visualize sales trends, regional performance, customer segments, and profitability.

## Author
Julian Benfi
Business Computer Information Systems
University of North Texas
