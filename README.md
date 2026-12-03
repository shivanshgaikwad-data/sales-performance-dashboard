# Sales Performance Dashboard

An end-to-end sales analysis built with MySQL, Excel and Power BI on a public retail sales dataset (Superstore Sales, from Kaggle). The project covers data cleaning, SQL analysis, validation in Excel, and an interactive two-page dashboard.

The dataset has no profit column, so all analysis is based on **sales**.

## Dashboard

![Dashboard page 1](dashboard_page1.png)
![Dashboard page 2](dashboard_page2.png)

## Dataset

- 9,800 order lines, 18 columns, order dates from January 2015 to December 2018
- Columns include order and ship dates, ship mode, customer, segment, region, state, city, category, sub-category, product and sales

## Tools

- **MySQL** for loading, cleaning and analysing the data
- **Excel** (pivot tables) for validating the SQL results
- **Power BI** for the interactive dashboard

## Data cleaning

- **Import:** the MySQL import wizard loaded only 145 of 9,800 rows, so the data was reloaded with `LOAD DATA INFILE` and the row count was checked at 9,800.
- **Dates:** order and ship dates were stored as day/month/year text. They were converted to real dates, and every row was checked to parse correctly, with shipping times of 0 to 7 days.
- **Missing postal codes:** 11 rows had no postal code, all in Burlington, Vermont. They were filled with the correct ZIP, 05401, and postal codes were kept as text so leading zeros are not lost.
- **Precision:** the sales column was widened so MySQL totals match the Power BI totals.
- **Validation:** regional totals from SQL were checked against an Excel pivot table and matched.

## Key findings

- **Total sales:** 2,261,536.78 across 4,922 orders and 793 customers, with an average order value of about 459.
- **Growth:** sales dipped about 4% in 2016 (479,856 to 459,436), then rose about 31% in 2017 and 20% in 2018. 2018 sales (722,052) were about 50% higher than 2015.
- **Regions:** West (31%) and East (30%) bring in about 61% of sales. South is the lowest at about 17%.
- **Categories:** Technology leads at about 827,000 (37%), followed by Furniture (32%) and Office Supplies (31%).
- **Products:** Phones (327,782) and Chairs (322,823) are the top sub-categories. The Canon imageCLASS 2200 Advanced Copier is the top product at 61,600, more than double the runner-up.
- **Seasonality:** the strongest months are November 2018, December 2017 and September 2018, and the weakest are February 2015, February 2016 and January 2015. Sales tend to peak in September to December and dip in January and February.
- **Shipping:** average days to ship are 0.0 for Same Day, 2.2 for First Class, 3.2 for Second Class and 5.0 for Standard Class.

## Files

| File | Description |
|---|---|
| `setup.sql` | Creates the table, loads the data and applies the cleaning steps |
| `analysis_queries.sql` | SQL queries behind the findings |
| `sales_pivot.xlsx` | Excel pivot used to validate the SQL results |
| `sales_dashboard.pbix` | Power BI dashboard file |
| `train.csv` | Source dataset |
| `dashboard_page1.png`, `dashboard_page2.png` | Dashboard screenshots |

## How to reproduce

1. Run `setup.sql` in MySQL, after changing the file path in the `LOAD DATA INFILE` line to your MySQL Uploads folder.
2. Run `analysis_queries.sql` to get the results.
3. Open `sales_dashboard.pbix` in Power BI Desktop. If it asks for the data source, point it to `train.csv`.
