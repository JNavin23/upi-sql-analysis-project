📊 UPI Transactions Data Cleaning & Analysis Using MySQL

This project demonstrates real-world SQL data cleaning and business analysis using a messy dataset of Indian UPI transactions.

The dataset contains more than 4,000+ records with inconsistencies such as missing values, mixed text formats, and unstructured transaction data. The goal of this project is to clean the data and extract meaningful insights using MySQL.

🎯 Project Objectives

Clean messy real-world data using SQL

Standardize inconsistent categorical values

Handle missing and null data

Perform business analysis using aggregation

Analyze transaction trends over time

Apply advanced SQL concepts including subqueries and window functions

🧹 Data Cleaning Performed

The following cleaning steps were applied:

Standardized status values (SUCCESS, FAILED, PENDING)

Normalized UPI app names

Removed extra spaces using TRIM()

Converted text to uppercase using UPPER()

Replaced missing cities with "UNKNOWN"

Converted transaction date from TEXT to DATETIME

Handled missing and inconsistent transaction values

📈 Analysis Performed

Key insights extracted using SQL:

Total transaction volume and success rate

Most used UPI apps

Bank-wise transaction analysis

Monthly and yearly transaction trends

Peak transaction days

Average transaction amount by status

Top transactions using window functions

🛠️ SQL Concepts Used

This project covers important SQL topics used in real analyst roles:

SELECT, WHERE, ORDER BY

GROUP BY and HAVING

CASE WHEN statements

Data cleaning functions (TRIM, UPPER)

Date functions (YEAR, MONTH, DATE)

Subqueries

Window functions (RANK, DENSE_RANK, SUM OVER)

📂 Files Included

Raw dataset of UPI transactions

SQL scripts for database setup

SQL queries for data cleaning and analysis

🚀 Learning Outcome

This project helped build practical skills in:

Real-world data cleaning using SQL

Business-oriented data analysis

Writing efficient SQL queries

Understanding analyst workflows

👨‍💻 Author

Navin J
Aspiring Data Analyst
