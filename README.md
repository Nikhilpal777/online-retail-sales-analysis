# Online Retail Sales Analysis

## Project Overview

This project performs an **end-to-end analysis of an online retail dataset** containing over **500,000 transactions**.

The goal is to analyze:

* Sales performance
* Customer behavior
* Product demand
* Revenue trends

using multiple data analysis tools.

---

## Tools Used

* **Excel** – Data cleaning and preprocessing
* **SQL** – Business query analysis
* **Python** – Exploratory Data Analysis (EDA)
* **Power BI** – Interactive dashboard

---

## Dataset Description

The dataset contains the following columns:

* InvoiceNo – Transaction ID
* StockCode – Product ID
* Description – Product name
* Quantity – Number of items sold
* InvoiceDate – Date and time of transaction
* UnitPrice – Price per unit
* CustomerID – Unique customer identifier
* Country – Customer location

Additional features created:

* Revenue = Quantity × UnitPrice
* Month
* Day
* Hour

---

## Project Workflow

### Excel

* Data cleaning
* Removing invalid transactions
* Feature engineering

### SQL

Business queries including:

* Total revenue
* Total orders
* Top products
* Revenue by country
* Monthly sales trend
* Customer spending analysis

### Python

Exploratory Data Analysis:

* Revenue distribution
* Monthly sales trend
* Top products visualization
* Sales by hour
* Customer spending analysis
* Outlier detection
* Correlation analysis

### Power BI

Interactive dashboard including:

* Total Revenue KPI
* Total Customers
* Total Orders
* Average Order Value
* Monthly revenue trend
* Top products
* Revenue by country
* Sales by hour
* Top customers

---

## Dashboard Preview

![Dashboard](dashboard.png)

---

## Key Insights

* The **United Kingdom contributes the majority of revenue**.
* Sales peak between **9 AM and 2 PM**.
* A small group of **high-value customers generates a large portion of revenue**.
* Certain products contribute significantly to overall sales.

---

## Repository Structure

```
data/
sql/
python/
powerbi/
docs/
dashboard.png
README.md
```

---

## Author

Nikhil Pal
