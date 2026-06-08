# Retail Orders ETL

## Overview

This project is a simple ETL example.

The goal is to show how raw data can be ingested, cleaned, transformed and shaped into an analytics-ready dataset. The pipeline output is then visualised in a Power BI report covering revenue trends, category performance and order health.

---

## Tools and Technologies

- Python
- pandas
- Jupyter Notebook
- SQL
- Power BI
- CSV files

---

## Project Structure

- `raw_orders.csv`
  Raw input dataset containing retail order data with some intentional data quality issues.

- `retail_orders_etl.ipynb`
  Jupyter notebook that performs ingestion, transformation, modelling and basic data quality checks.

- `fact_orders.csv`
  Final cleaned and transformed output suitable for analysis or reporting.

- `retail_analytics.sql`
  Example SQL queries that would be run after loading the final dataset into a data warehouse.

- `retail_orders_report.pbix`
  Power BI report built on top of the fact table. Includes interactive visuals with slicers for country and product category.

---

## Dataset Description

The raw dataset represents simple retail orders and includes:

- Order ID
- Customer ID
- Order Date
- Product Category
- Quantity
- Unit Price
- Order Status
- Country

---

## ETL Process

### 1. Ingestion

- Load the raw CSV file into a pandas DataFrame
- Inspect schema, row counts and sample records
- Confirm the data was ingested correctly

### 2. Transformation

- Convert date fields to proper datetime types
- Handle missing quantity values
- Standardise and clean fields where needed
- Keep transformations simple and easy to follow

### 3. Modelling

- Shape the data into a fact style table
- Retain only relevant columns for analytics use
- Ensure the output is consistent and readable

### 4. Data Quality Checks

- Validate row counts
- Check for unexpected null values
- Perform basic sanity checks on the final dataset

---

## Analytics Layer (SQL)

After the ETL process, the final dataset can be loaded into a relational database or data warehouse.

The SQL file contains a few analytical queries, including:

- Revenue by product category
- Monthly revenue trends
- Customer spend ranking
- Basic data quality validation queries

---

## Power BI Report

The `fact_orders.csv` output is connected to a Power BI report that visualises key business metrics. The report includes:

- **Completed Revenue** card showing total revenue from completed orders only, using a DAX measure
- **Revenue by Product Category** bar chart filtered to completed orders
- **Completed Revenue by Day** column chart showing daily revenue trends across the order period
- **Customer Spend Ranking** table sorted by completed revenue descending
- **Order Status Distribution** donut chart showing the breakdown of completed, cancelled and refunded orders
- **Slicers** for Country and Product Category to make the report interactive

![Power BI Report](screenshots/powerbi_report.png)

> To open the report, download `retail_orders_report.pbix` and open it in Power BI Desktop.

---

## Design Decisions and Lessons Learned

- The raw data is loaded without changing it so the original version is always preserved.
- The transformations are kept simple so the logic is easy to read and debug.
- The final data is stored as a single fact table to keep analysis and queries straightforward.
- Data quality checks focus on the most important fields to catch issues without adding complexity.
- The Power BI report is built directly on the fact table output to demonstrate an end-to-end pipeline from raw data through to business reporting.

---

## Possible Extensions

- Scaling transformations using Spark
- Adding automated tests or validation rules
- Orchestrating the pipeline with a scheduler
- Connecting Power BI directly to a cloud data warehouse rather than a flat CSV file