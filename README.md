# Data Warehouse and Analytics Project

This project demonstrates a data warehousing and analytics solution using the **Medallion Architecture** — from building a SQL Data Warehouse to generating actionable business insights.

---

## Medallion Architecture

- **Bronze Layer**: Stores raw data directly from the source systems, preserving the original table structures as-is along with any ingestion metadata.
- **Silver Layer**: Data is cleansed, deduplicated, standardized, and normalized using T-SQL ETL procedures to prepare it for analytical modeling.
- **Gold Layer**: Business-ready data modeled into a denormalized, read-optimized **Star Schema** (`dim_customers`, `dim_products`, `fact_sales`) for analysis and reporting with fewer joins.

---

## Project Requirements

### Data Warehouse Specifications
- **Data Sources**: Import data from two source systems (ERP and CRM) provided as CSV files.
- **Data Quality**: Cleanse and resolve data quality issues prior to analysis.
- **Integration**: Combine both sources into a single analytical data model.
- **Scope**: Focus on the latest dataset only; historization of data is not required.

### BI: Analysis & Reporting

#### Objective
Develop SQL-based analytics to deliver insights into:
- **Customer Behavior**
- **Product Performance**
- **Sales Trends**

---

## Tech Stack
- **Database**: Microsoft SQL Server (T-SQL)
- **Tools**: SQL Server Management Studio (SSMS)

---

## Acknowledgments
This project is based on the SQL Data Warehouse tutorial by **Data With Baraa**.

---

## License
This project is licensed under the MIT License. You are free to use, modify, and share this project.
