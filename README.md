# 🏦 Loan Default Risk Analysis | SQL & Power BI

## 📌 Project Overview

This project focuses on analyzing loan default risk using **MySQL and Microsoft Power BI**.

The objective is to identify the factors that influence loan defaults by analyzing borrower profiles, credit scores, debt-to-income (DTI) ratios, employment status, loan purposes, and loan amounts.

SQL is used to perform data analysis and answer important business questions, while Power BI is used to visualize the results through an interactive dashboard.

## 🎯 Project Objectives

- Analyze the overall loan default rate.
- Identify credit score ranges associated with higher default rates.
- Understand the relationship between DTI ratio and loan defaults.
- Identify loan purposes with higher default rates.
- Compare loan amounts between defaulted and non-defaulted loans.
- Analyze how employment status affects loan default risk.
- Understand the impact of employment experience on loan defaults.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Data analysis and SQL queries |
| Microsoft Power BI | Dashboard development and visualization |
| CSV | Dataset storage and data input |

## 📂 Project Files

| File | Description |
|---|---|
| `borrower_profiles.csv` | Borrower demographic and employment information |
| `loan_applications.csv` | Loan application and default information |
| `loan_default_risk_analysis.sql` | SQL queries used for analysis |
| `LOAN DEFAULT RSIK ANALYSIS.pbix` | Power BI dashboard |
| `Screenshots/` | Dashboard screenshot |

## 📊 Dataset Description

The project uses two datasets:

### 1. Borrower Profiles
Contains borrower-related information:
- Borrower ID
- Credit Score
- Employment Status
- Years Employed

### 2. Loan Applications
Contains loan-related information:
- Borrower ID
- Loan Amount
- Loan Purpose
- DTI Ratio
- Default Status

Both datasets are connected using the `borrower_id` field.

## 🔍 SQL Business Analysis

Using MySQL, I explored the following 8 business questions:

1. What is the overall loan default rate?
2. How does the default rate vary across credit score ranges?
3. Is there a relationship between a borrower's DTI ratio and the likelihood of defaulting?
4. Which loan purposes have the highest default rates?
5. Does the average loan amount differ between defaulted and non-defaulted loans?
6. How does employment status affect default risk?
7. How do years of employment affect default risk?
8. Are borrowers with less than 2 years of employment more likely to default?

### SQL Concepts Used

- SELECT statements
- INNER JOIN
- CASE statements
- GROUP BY
- ORDER BY
- Aggregate Functions (COUNT, SUM, AVG, MIN, MAX)
- ROUND function
- Conditional grouping
- Default rate calculations

## 📈 Power BI Dashboard

The Power BI dashboard provides a visual overview of loan default patterns and borrower risk factors.

### Dashboard Preview

![Loan Default Risk Analysis Dashboard](Screenshots/dashboard.webp)

### Key Dashboard Metrics

| KPI | Value |
|---|---:|
| Total Loans | 601 |
| Total Defaults | 146 |
| Default Rate | 24% |
| Average Credit Score | 704.95 |
| Average Loan Amount | 22.15K |
| Average Annual Income | 64.47K |

### Dashboard Visualizations

- Default Rate by Loan Purpose
- Default Rate by DTI Ratio
- Default Rate by Employment Status
- Default Rate by Credit Score
- Default Rate by Employment Tenure
- Defaulted vs Non-Defaulted Loan Distribution

## 💡 Business Insights

The dashboard helps explore:

- How credit scores relate to loan default patterns.
- Whether higher DTI ratios are associated with higher default rates.
- Which loan purposes show comparatively higher default percentages.
- How employment status and employment tenure relate to default risk.
- How defaulted and non-defaulted loans are distributed.

## 🚀 How to Run This Project

1. Download or clone this repository.
2. Open MySQL Workbench.
3. Create a database named `loan`.
4. Import `borrower_profiles.csv` and `loan_applications.csv` into MySQL.
5. Execute the SQL queries from `loan_default_risk_analysis.sql`.
6. Open the Power BI file using Microsoft Power BI Desktop.
7. Explore the dashboard and its visualizations.

## 📚 Skills Demonstrated

- SQL Data Analysis
- Data Exploration
- Data Aggregation
- Data Joins
- Business Intelligence
- Microsoft Power BI
- Dashboard Development
- Data Visualization
- Business Analysis
- Analytical Thinking

## 🏁 Conclusion

This project demonstrates how SQL and Power BI can be used together to analyze loan default risk and understand borrower behavior.

By exploring different borrower and loan characteristics, the analysis provides useful insights into loan default patterns and supports data-driven decision-making.

---

 Author
RAGUL S
Aspiring Data Analyst
Tools: MySQL | Microsoft Power BI

