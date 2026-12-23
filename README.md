# Pharmaceutical Sales & Distribution Analytics

A Data Analytics Portfolio Project using **Microsoft Excel, Power Query, and PostgreSQL**.

---

## 1. Project Overview

This project focuses on analyzing pharmaceutical sales and distribution data using Microsoft Excel, Power Query, and PostgreSQL.

The main objective is to clean raw pharmaceutical sales data, improve data quality, and perform SQL-based business analysis to identify insights related to product performance, regional revenue, customer purchasing behavior, payment collection, and sales operations.

The dataset represents a simulated pharmaceutical company operating across different regions of India.

## 2. Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data preparation and formatting |
| Power Query | Data cleaning and transformation |
| PostgreSQL | Database management and SQL analysis |
| pgAdmin 4 | Database administration and query execution |

## 3. Dataset Information

The project uses a synthetic pharmaceutical sales dataset containing:

- **1,200** sales transactions
- **27** columns
- Pharmaceutical product information
- Customer and distributor details
- Sales and revenue information
- Manufacturing and expiry dates
- Payment and order information
- Inventory details

### Key Dataset Columns

| Column | Description |
|---|---|
| `Transaction_ID` | Unique transaction identifier |
| `Order_Date` | Date of pharmaceutical sales |
| `Product_ID` | Unique medicine identifier |
| `Product_Name` | Name of the medicine |
| `Therapeutic_Category` | Medicine category |
| `Dosage_Form` | Tablet, Capsule, Syrup, Injection, etc. |
| `Batch_Number` | Medicine batch identification |
| `Manufacturing_Date` | Manufacturing date |
| `Expiry_Date` | Product expiry date |
| `Customer_Name` | Customer or business name |
| `Customer_Type` | Hospital, Clinic, Distributor, Retail Pharmacy |
| `City` | Customer location |
| `Region` | Sales region |
| `Quantity_Units` | Units sold |
| `Unit_Price_INR` | Price per unit |
| `Discount_Pct` | Discount percentage |
| `Gross_Sales_INR` | Sales before discount |
| `Net_Sales_INR` | Sales after discount |
| `Amount_Paid_INR` | Amount received |
| `Outstanding_Amount_INR` | Outstanding payment balance |
| `Payment_Status` | Payment condition |
| `Order_Status` | Order fulfilment status |
| `Inventory_After_Order` | Recorded inventory after order |

## 4. Excel & Power Query – Data Cleaning

Imported the raw CSV dataset into Power Query and performed the following transformations:

- Removed unnecessary spaces using **Trim**.
- Removed non-printable characters using **Clean**.
- Standardized text capitalization.
- Corrected inconsistent category and order status values.
- Handled missing values in categorical columns.
- Converted date columns into date format using locale settings.
- Cleaned numeric columns and removed unwanted currency symbols and commas.
- Converted quantity columns into whole numbers.
- Converted financial columns into decimal numbers.
- Standardized discount percentage values.
- Replaced invalid conversion errors with null values where appropriate.
- Identified duplicate transactions using `Transaction_ID`.
- Performed data validation to identify negative quantities, prices, payments, and invalid discounts.
- Identified potentially expired medicine transactions.
- Used **Merge Queries** with a product lookup table to recover missing product names using `Product_ID`.
- Created an `Outstanding_Amount_INR` calculated column.

## 5. PostgreSQL – Database Management

Created a PostgreSQL database named:

`pharma_analytics`

Created a staging table:

`pharma_sales_stage`

Imported the cleaned CSV dataset into PostgreSQL using pgAdmin 4.

Verified the imported records and prepared the data for SQL-based business analysis.

## 6. SQL – Business Analysis

Used PostgreSQL queries to answer business-related questions.

### Business Questions

1. Which regions generate the highest pharmaceutical sales revenue?
2. Which five medicines have the highest sales volume?
3. Which customer types have the highest average purchase value?
4. Which customers have outstanding payments above ₹10,000?
5. Which sales representatives generate the highest revenue?
6. Which order statuses have the highest number of transactions and revenue?
7. How can CTEs be used to summarize regional sales revenue?
8. Which are the top ten highest-value sales transactions using ranking?
9. Which medicines have a selling price higher than the average medicine price?

### SQL Concepts Used

- SELECT and WHERE
- ORDER BY and DISTINCT
- Aggregate Functions: COUNT, SUM, AVG
- GROUP BY and HAVING
- CASE WHEN
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- RANK()

## 7. Key Business Analysis Areas

The SQL analysis focuses on:

- **Regional Performance:** Identifying regions contributing the highest sales revenue.
- **Product Performance:** Finding high-volume and high-revenue medicines.
- **Customer Analysis:** Comparing purchasing behavior across customer types.
- **Payment Analysis:** Identifying customers with significant outstanding balances.
- **Sales Team Performance:** Comparing revenue generated by sales representatives.
- **Order Analysis:** Understanding transaction volumes across order statuses.
- **Pricing Analysis:** Comparing medicine prices against average selling prices.

## 8. Project Structure

```text
Pharmaceutical-Sales-Analytics/
│
├── README.md
│
├── Excel/
│   └── Pharma_Sales_Analysis.xlsx
│
├── Data/
│   └── pharma_sales_final.csv
│
├── SQL/
│   └── pharma_sales_analysis.sql
│
└── Screenshots/
```

## 9. Project Outcome

- Developed practical data cleaning and transformation skills using Power Query.
- Prepared a structured pharmaceutical sales dataset for database analysis.
- Practiced PostgreSQL database creation and CSV data import.
- Applied SQL concepts to solve business-related analytical problems.
- Gained experience identifying data quality issues and interpreting sales and payment information.

## 10. Future Improvements

- Build an interactive pharmaceutical sales dashboard using Power BI.
- Perform deeper inventory and batch-level analysis.
- Develop additional customer and product performance metrics.
- Improve data quality monitoring and validation.

## Dataset Disclaimer

This project uses **synthetic data created for educational and portfolio purposes**. It does not represent actual pharmaceutical company transactions or confidential business information.

---

## Skills Demonstrated

- Data Cleaning & Transformation
- Microsoft Excel
- Power Query
- PostgreSQL & SQL
- Data Validation
- Business Data Analysis
- Sales & Revenue Analysis
- Database Management

---

## Author

**Sandip Parmar**  
Aspiring Data Analyst | Excel • Power Query • PostgreSQL
