# Celebal Technologies – Cycle 1: Retail Sales Data & BI Foundations

## Project Overview

This project is part of Cycle 1 of the Celebal Technologies Data & BI Foundations learning roadmap.

The project focuses on analyzing retail sales data using SQL Server and Power BI. It involves data exploration, SQL business analysis, data warehouse design using a Star Schema, and the creation of an interactive Power BI dashboard.

The main objective is to understand retail sales, revenue, profit, product performance, regional performance, and monthly sales trends through data analysis and visualization.

## Technology Stack

- **SQL Server:** Database management and data analysis
- **SQL Server Management Studio (SSMS):** Writing and executing SQL queries
- **Power BI Desktop:** Interactive dashboard creation and data visualization
- **Git:** Version control
- **GitHub:** Project repository and documentation

## Dataset Information

The project uses a Retail Sales dataset stored in CSV format.

- **Dataset File:** `cycle1.csv`
- **Database Name:** `RetailSalesDB`
- **Table Name:** `Sales`
- **Total Records:** 100 rows
- **File Format:** CSV

The dataset contains retail sales information related to products, customers, regions, dates, revenue, and profit.

The dataset was imported into SQL Server for analysis and used to build the data warehouse and Power BI dashboard.

## Data Warehouse Design – Star Schema

<img width="1251" height="645" alt="Schema" src="https://github.com/user-attachments/assets/4b89c3f5-312c-4895-9690-b357303eb6ec" />

A Star Schema was designed to organize the retail sales data into fact and dimension tables.

### Fact Table

**FACT_SALES**

Stores the sales transaction information and connects to the dimension tables through foreign keys.

### Dimension Tables

- **DIM_DATE:** Stores date-related information.
- **DIM_PRODUCT:** Stores product details.
- **DIM_CUSTOMER:** Stores customer information.
- **DIM_REGION:** Stores regional information.

### Schema Structure

The data warehouse contains:

- 1 Fact Table
- 4 Dimension Tables
- 100 Fact Records

The Star Schema helps simplify analytical queries and supports efficient reporting and visualization.

## SQL Analysis

A total of 15 SQL business queries were created and executed to analyze the retail sales dataset.

The analysis includes:

- Total Revenue and Total Profit
- Sales Performance Analysis
- Product-wise Revenue Analysis
- Top Performing Products
- Region-wise Sales and Profit
- Monthly Sales Trends
- Customer Analysis
- Aggregations using `SUM()`, `COUNT()`, and `AVG()`
- Filtering and sorting using `WHERE` and `ORDER BY`
- Grouping data using `GROUP BY`
- Joining tables for analytical insights

These queries helped extract meaningful business insights from the retail sales data.

## Power BI Dashboard

<img width="469" height="311" alt="dashboard" src="https://github.com/user-attachments/assets/74274d8c-71e1-4081-91e2-1cd9350d9d88" />

An interactive Retail Sales Dashboard was created using Power BI Desktop.

### Dashboard Features

- Monthly Revenue Analysis
- Top Products by Revenue
- Profit Analysis by Region
- Interactive Slicer for filtering data
- Visual representation of sales performance

The dashboard provides a clear overview of retail business performance and helps identify trends, profitable regions, and high-performing products.

## Project Structure

```text
Celebal-Cycle1-Retail-Sales/
│
├── Dataset/
│   └── cycle1.csv
│
├── Images/
│   ├── Schema.jpeg
│   └── dashboard.png
│
├── PowerBI/
│   └── Cycle1_Sales_Dashboard.pbix
│
├── SQL/
│   ├── BussinessQueriesCycle1.sql
│   └── BussinessQueriesCycle1file.sql
│
└── README.md
```

## Learning Outcomes

Through this project, I gained practical experience in:

- Importing CSV datasets into SQL Server
- Writing SQL queries for business analysis
- Understanding data warehouse concepts
- Designing a Star Schema
- Creating Fact and Dimension tables
- Establishing Primary Key and Foreign Key relationships
- Performing data analysis using SQL
- Creating interactive dashboards using Power BI
- Visualizing business insights
- Using Git and GitHub for version control and project management

## Project Status

**Status: Completed**

Cycle 1 – Retail Sales Data & BI Foundations has been successfully completed.

The project includes dataset preparation, SQL business analysis, Star Schema design, Power BI dashboard development, and GitHub repository publication.

---

**Developed as part of the Celebal Technologies Data & BI Foundations Roadmap.**
