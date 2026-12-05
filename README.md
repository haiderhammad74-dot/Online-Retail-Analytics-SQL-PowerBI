# Online Retail Analytics | SQL & Power BI

## Project Overview

This is an end-to-end data analytics project focused on analyzing online retail transactions using MySQL and Power BI. The project covers data exploration, data cleaning, business analysis, customer segmentation, and interactive dashboard development.

The objective is to understand sales performance, customer purchasing behavior, product performance, and revenue trends.

## Dashboard Preview

![Online Retail Analytics Dashboard](Online_Retail_Dashboard.png)

## Tools & Technologies

- MySQL
- Power BI
- DAX
- Microsoft Excel

## Dataset Overview

- Industry: E-Commerce / Online Retail
- Data Period: December 2010 – December 2011
- Records After Duplicate Removal: 536,641
- Valid Sales Records: 524,878
- Currency: GBP (£)

**Dataset Source:** [UCI Machine Learning Repository – Online Retail Dataset](https://archive.ics.uci.edu/dataset/352/online+retail)

## Project Workflow

### 1. Database Setup
- Created a MySQL database and imported the retail dataset.
- Defined appropriate column data types.

### 2. Data Exploration
- Examined the dataset structure.
- Identified missing values, duplicate records, invalid prices, negative quantities, and cancelled transactions.

### 3. Data Cleaning
- Removed duplicate records using ROW_NUMBER().
- Converted invoice dates into a standard datetime format.
- Handled missing and blank values.
- Created a valid sales view for accurate revenue analysis.

### 4. Business Analysis
- Calculated key sales and customer metrics.
- Analyzed monthly revenue trends.
- Identified top-performing products, countries, and customers.
- Analyzed repeat customers and order cancellations.
- Segmented customers based on total spending.

### 5. Power BI Dashboard
- Created a calendar table for time-based analysis.
- Developed calculated columns and DAX measures.
- Designed 10 dynamic KPI cards and 5 analytical charts.
- Added interactive Year, Month, and Country slicers.
- Implemented dynamic customer segmentation and business insights.
- Validated key dashboard metrics against SQL results.

## Key Performance Indicators

| KPI | Value |
|---|---:|
| Gross Revenue | £10.64M |
| Total Orders | 19,960 |
| Total Customers | 4,338 |
| Total Units Sold | 5,572,420 |
| Average Order Value | £533.17 |
| Repeat Customers | 2,845 |
| Repeat Customer Rate | 65.58% |
| Cancelled Orders | 3,836 |
| Cancellation Value | £893.98K |
| Cancellation Rate | 16.12% |

## Customer Segmentation

Customers are classified based on their total valid purchase value.

| Segment | Spending Criteria | Customers | Percentage |
|---|---|---:|---:|
| High Value | £5,000 and above | 274 | 6.32% |
| Medium Value | £1,000 to below £5,000 | 1,390 | 32.04% |
| Low Value | Below £1,000 | 2,674 | 61.64% |

Customer segments dynamically update based on the selected dashboard filters.

## Key Business Insights

- November 2011 recorded the highest monthly revenue of approximately £1.50M.
- The United Kingdom contributed approximately 84.6% of total revenue.
- 65.58% of identified customers placed more than one valid order.
- High-value customers represented only 6.32% of the identified customer base.
- The cancellation rate was 16.12%, highlighting an opportunity to investigate cancellation patterns.

## Business Recommendations

- Focus on customer retention and repeat purchase strategies.
- Develop targeted offers for high-value customers.
- Investigate the causes of order cancellations.
- Explore opportunities to increase sales in international markets.
- Use monthly revenue trends to support inventory and sales planning.

## SQL & Power BI Skills Demonstrated

- Data Cleaning and Transformation
- Aggregate Functions
- GROUP BY and HAVING
- CASE WHEN
- Common Table Expressions (CTEs)
- Window Functions
- SQL Views
- DAX Measures
- Filter Context
- Data Modeling
- Customer Segmentation
- Interactive Dashboard Design
- Business Insights and Data Visualization

## Repository Files

| File | Description |
|---|---|
| 01_database_setup.sql | Database creation and data import |
| 02_data_exploration.sql | Exploratory analysis and data quality checks |
| 03_data_cleaning.sql | Data cleaning and transformation |
| 04_business_analysis.sql | Business analysis and KPI calculations |
| Online_Retail_Dashboard.pbix | Interactive Power BI dashboard |
| Online_Retail_Dashboard.png | Dashboard screenshot |
| README.md | Project documentation |

## How to Run This Project

1. Download the Online Retail dataset.
2. Open MySQL Workbench.
3. Execute the SQL scripts in the following order:
   - 01_database_setup.sql
   - 02_data_exploration.sql
   - 03_data_cleaning.sql
   - 04_business_analysis.sql
4. Import the dataset during database setup and adjust file paths if required.
5. Open Online_Retail_Dashboard.pbix in Power BI Desktop.
6. Update the data source connection if required.
7. Explore the dashboard using interactive slicers.

## Analysis Notes

- Revenue calculations include valid sales only.
- Customer-level analysis excludes missing customer IDs.
- Cancelled orders are analyzed separately.
- December 2011 contains partial-month data.
- Customer segmentation is based on spending within the selected filter context.

## Conclusion

This project demonstrates the complete data analytics workflow, from raw data preparation in SQL to interactive business reporting in Power BI. It helped me develop practical skills in data cleaning, SQL analysis, DAX, dashboard development, and business problem-solving.

## Author

Md Hammad Khalique Haider

B.Tech in Computer Science and Engineering (Data Science)

