# SQL Data Warehouse using Medallion Architecture (Bronze, Silver & Gold)

## Overview

This project implements a **SQL Data Warehouse** following the **Medallion Architecture**, which organizes data into **Bronze**, **Silver**, and **Gold** layers.

The project demonstrates an end-to-end ETL pipeline that ingests raw data, cleans and transforms it, and prepares analytical datasets suitable for reporting and business intelligence.

---

## Objectives

- Build a scalable SQL Data Warehouse.
- Implement ETL pipelines.
- Apply data cleaning and validation.
- Create analytical tables for reporting.
- Demonstrate industry-standard data engineering practices.

---

## Technologies Used

- SQL Server
- T-SQL
- Stored Procedures
- Views
- ETL Pipeline
- SQL Server Management Studio (SSMS)

---

## Architecture

```
Source Data
     │
     ▼
Bronze Layer
(Raw Data)
     │
     ▼
Silver Layer
(Cleaned & Standardized Data)
     │
     ▼
Gold Layer
(Business Ready Data)
```

---

## Project Structure

```
SQL_Data_Warehouse/
│
├── Bronze/
│   ├── bronze_tables.sql
│   ├── bronze_load.sql
│
├── Silver/
│   ├── silver_tables.sql
│   ├── silver_transform.sql
│
├── Gold/
│   ├── gold_tables.sql
│   ├── analytical_views.sql
│
├── Stored_Procedures/
│   ├── load_bronze.sql
│   ├── load_silver.sql
│   ├── load_gold.sql
│
├── Images/
│   ├── architecture.png
│   ├── bronze_tables.png
│   ├── silver_tables.png
│   ├── gold_tables.png
│   └── workflow.png
│
├── Report/
│   └── SQL_Data_Warehouse_Report.pdf
│
└── README.md
```

---

## ETL Workflow

### Bronze Layer

- Import raw CSV files
- Preserve original data
- Minimal transformations

### Silver Layer

- Remove duplicates
- Handle NULL values
- Standardize formats
- Convert data types
- Improve data quality

### Gold Layer

- Create fact tables
- Create dimension tables
- Generate analytical views
- Prepare reporting datasets

---

## Data Cleaning

The project performs:

- Duplicate removal
- NULL handling
- Date conversion
- Standardization
- Data validation

---

## SQL Concepts Demonstrated

- DDL
- DML
- Views
- Stored Procedures
- Joins
- CTEs
- Window Functions
- Aggregate Functions
- Constraints
- Indexes

---

## Project Workflow

1. Import raw datasets.
2. Load into Bronze tables.
3. Clean and validate data.
4. Load transformed data into Silver.
5. Build business-ready Gold tables.
6. Generate analytical reports.

---

## Sample Queries

### Top Customers

```sql
SELECT CustomerName,
SUM(SalesAmount) AS TotalSales
FROM GoldSales
GROUP BY CustomerName
ORDER BY TotalSales DESC;
```

### Monthly Sales

```sql
SELECT
YEAR(OrderDate),
MONTH(OrderDate),
SUM(SalesAmount)
FROM GoldSales
GROUP BY
YEAR(OrderDate),
MONTH(OrderDate);
```

---

## Applications

- Business Intelligence
- Data Analytics
- Dashboard Development
- Reporting
- Decision Support

---

## Future Improvements

- Power BI Dashboard
- Azure Data Factory Integration
- Incremental Loading
- Scheduling ETL Jobs
- Data Quality Monitoring

---

## Learning Outcomes

- SQL Development
- ETL Design
- Data Warehousing
- Medallion Architecture
- Database Design
- Analytical Query Writing

---

## Author

**Shivam Jaiswal**

B.Tech Mechanical Engineering

National Institute of Technology Warangal

---

## License

This project is shared for educational purposes.
