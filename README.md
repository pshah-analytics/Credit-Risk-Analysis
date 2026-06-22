# Credit Risk Analysis Dashboard

## Project Overview
Analyzed a $32.6B loan portfolio of 255,000+ records to identify credit risk patterns and default drivers using SQL, Power BI, and Excel.

## Tools Used
- **MySQL** — database creation, data import, risk analysis queries
- **Power BI** — interactive dashboard connected live to MySQL
- **Excel** — data exploration

## Dataset
- Source: Kaggle — Loan Default Prediction Dataset
- Link: https://www.kaggle.com/datasets/nikhil1e9/loan-default
- Records: 255,347 rows | 18 columns

## Key Findings
- Overall portfolio default rate: **11.61%**
- Unemployed borrowers default at **13.55%** vs **9.46%** for full-time employees
- Poor credit score borrowers (<580) default at **12.47%** vs **9.81%** for excellent scores (800+)
- Total portfolio value: **$32.6 billion**

## Dashboard Preview
![Dashboard](Dashboard_Screenshot.png)

## SQL Queries
See `Credit_Risk_Queries.sql` for all analysis queries including:
- Default rate by credit score band
- Default rate by employment type
- Overall portfolio summary
