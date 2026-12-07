# Data Warehouse and Analytics Project

This project demonstrates a data warehousing and analytics solution using the **Medallion Architecture** — from building a SQL Data Warehouse to generating actionable business insights.

---

## Medallion Architecture

```mermaid
flowchart LR
    subgraph Sources ["Sources (CSV Files)"]
        CRM["CRM<br/>cust_info, prd_info,<br/>sales_details"]
        ERP["ERP<br/>cust_az12, loc_a101,<br/>px_cat_g1v2"]
    end

    subgraph DWH ["Data Warehouse (Medallion Architecture)"]
        Bronze[("Bronze Layer<br/>Raw Data")]
        Silver[("Silver Layer<br/>Cleaned & Standardized")]
        Gold[("Gold Layer<br/>Business-Ready Star Schema")]
    end

    subgraph Consume ["Consume"]
        BI["BI & Reporting"]
        SQL["SQL Queries & Analytics"]
        ML["Machine Learning"]
    end

    CRM --> Bronze
    ERP --> Bronze
    Bronze --> Silver
    Silver --> Gold
    Gold --> BI
    Gold --> SQL
    Gold --> ML
```

- **Bronze Layer**: Stores raw data directly from the source systems, preserving the original table structures as-is along with any ingestion metadata.
- **Silver Layer**: Data is cleansed, deduplicated, standardized, and normalized using T-SQL ETL procedures to prepare it for analytical modeling.
- **Gold Layer**: Business-ready data modeled into a denormalized, read-optimized **Star Schema** (`dim_customers`, `dim_products`, `fact_sales`) for analysis and reporting with fewer joins.

### Bronze Layer Implementation
- **Schema & Tables (`scripts/bronze/ddl_bronze.sql`)**: Creates 6 raw staging tables matching the exact structure of the source CRM (`crm_cust_info`, `crm_prd_info`, `crm_sales_details`) and ERP (`erp_cust_az12`, `erp_loc_a101`, `erp_px_cat_g1v2`) CSV files, dropping and recreating existing tables for clean re-runs.
- **Automated Bulk Loading (`scripts/bronze/proc_load_bronze.sql`)**: Implements the `bronze.load_bronze` stored procedure using a **Truncate & Load (Full Refresh)** strategy with `BULK INSERT` and `TABLOCK` for fast ingestion. *(Update the CSV file paths to match your local dataset directory before running `EXEC bronze.load_bronze;`.)*
- **Observability & Error Handling**: Tracks and prints execution duration per table as well as total batch load time, wrapped in a `TRY...CATCH` block that logs error message, number, and state on failure.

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
