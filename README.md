# Bank Customer Churn Analysis

## 1. Project Overview

This project focuses on analyzing customer churn in the banking industry to identify patterns and factors that influence customers to leave a bank.

The objective is to understand customer behavior, identify high-risk customer segments, and generate actionable business recommendations to improve customer retention.

## 2. Business Problem

Customer churn is a major challenge for banks because losing existing customers can negatively impact revenue, profitability, and long-term business growth.

The bank wants to understand:

- Why are customers leaving the bank?
- Which customer segments have higher churn rates?
- Does customer age, geography, or account balance influence churn?
- What factors are associated with customer churn?
- How can the bank improve customer retention?

## 3. Project Objectives

- Analyze customer churn patterns and trends.
- Identify key factors influencing customer churn.
- Understand customer demographics and banking behavior.
- Compare churn rates across different customer segments.
- Generate actionable business insights.
- Provide recommendations to improve customer retention.

## 4. Dataset Description

- **Dataset Name:** Churn_Modelling.csv
- **Total Records:** 10,000
- **Total Columns:** 14
- **Target Variable:** Exited

The dataset contains customer information such as:

- Customer demographics
- Credit scores
- Account balances
- Banking product usage
- Customer activity
- Estimated salaries
- Customer churn status

**Target Variable:**
- `0` = Customer stayed with the bank.
- `1` = Customer left the bank.

## 5. Tools & Technologies

- **SQL (MySQL):** Data exploration, cleaning, and analysis.
- **Microsoft Excel:** Data inspection and validation.
- **Power BI:** Interactive dashboards and visualization.
- **GitHub:** Project documentation and version control.

## 6. Project Workflow

1. Business Problem Understanding
2. Data Collection
3. Data Understanding
4. Exploratory Data Analysis (EDA)
5. Data Cleaning and Preparation
6. Data Analysis
7. Data Visualization
8. Insight Generation
9. Business Recommendations
10. Final Presentation

## 7. Data Cleaning Desicions

The following activities were performed:

- Created a separate working table for data cleaning.
- Preserved the original dataset without modifying it.
- Checked all 14 columns for NULL values.
- Investigated duplicate CustomerId values.
- Investigated duplicate RowNumber values.
- Checked for exact duplicate records.
- Validated categorical column values.
- Validated numerical column ranges against original EDA results.
- Verified CustomerId uniqueness.
- Compared raw and cleaned table record counts.

## 8. Key Business Findings – Summary

The following findings are particularly important for the bank:

1. Overall customer churn rate is 20.37%.
2. Germany has the highest geographical churn rate at 32.44%.
3. Customers aged 50–59 have the highest age-group churn rate at 56.04%.
4. Female customers have a higher churn rate than male customers.
5. Inactive customers have a churn rate of 26.85%, compared with 14.27% for active customers.
6. Customers with two products have a relatively low churn rate of 7.58%.
7. Customers with three and four products show very high churn rates, but their sample sizes are small.
8. German female customers have a churn rate of 37.55%.
9. German customers aged 50–59 have a churn rate of 70.04%.
10. German high-balance customers have a churn rate of 39.10%.

## 9. Dashboard Visuals
![Dashboard](Reports/DB1.png)

![Dashboard](Reports/DB2.png)

## 10. Overall Business Recommendations

Based on the observed churn patterns, the following actions may help the bank improve customer retention:

### 1. Improve Customer Engagement
Identify inactive customers and introduce suitable re-engagement campaigns.

### 2. Focus on High-Churn Geographies
Investigate customer satisfaction and service experience in Germany.

### 3. Develop Age-Specific Retention Strategies
Understand the banking needs of customers aged 40–59, particularly those aged 50–59.

### 4. Investigate Product Usage
Examine why customers with three or four products show unusually high churn rates.

### 5. Improve Customer Feedback Collection
Collect feedback from existing and churned customers to identify possible reasons for customer exits.

### 6. Use Customer Segmentation
Combine geography, age, gender, balance, product count, and activity status to identify customer segments requiring further attention.

### 7. Monitor Churn Regularly
Track churn rate and customer activity over time to evaluate retention initiatives.
