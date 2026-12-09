# Data Cleaning Log – Bank Customer Churn Analysis

## 1. Project Information

| Item | Details |
|---|---|
| Project Name | Bank Customer Churn Analysis |
| Database | `bank_customer_churn_analysis` |
| Original Table | `churn_modelling` |
| Cleaned Table | `churn_modelling_cleaned` |
| Total Records | 10,000 |
| Total Columns | 14 |
| Tool Used | MySQL Workbench |
| Cleaning Language | SQL |

## 2. Objective

The objective of this data cleaning process was to inspect the dataset for data quality issues, validate data consistency, identify missing values and duplicates, and ensure that the cleaned dataset maintains its integrity.

The original table was preserved, and a separate working table named `churn_modelling_cleaned` was used for validation.

## 3. Data Quality Checks and Results

| No. | Data Quality Check | Investigation Result | Action Taken | Status |
|---|---|---|---|---|
| 1 | Initial Record Count | 10,000 records | Created a separate working table | Passed |
| 2 | NULL Value Analysis | No NULL values found across 14 columns | No replacement required | Passed |
| 3 | Duplicate CustomerId Check | No duplicate CustomerId found | No deletion required | Passed |
| 4 | Duplicate RowNumber Check | No duplicate RowNumber found | No deletion required | Passed |
| 5 | Exact Duplicate Rows Check | No exact duplicate rows found | No deletion required | Passed |
| 6 | Geography Validation | France, Germany, Spain | No correction required | Passed |
| 7 | Gender Validation | Female, Male | No correction required | Passed |
| 8 | HasCrCard Validation | Values 0 and 1 | No correction required | Passed |
| 9 | IsActiveMember Validation | Values 0 and 1 | No correction required | Passed |
| 10 | Exited Validation | Values 0 and 1 | No correction required | Passed |
| 11 | NumOfProducts Validation | Values 1, 2, 3, 4 | No correction required | Passed |
| 12 | CreditScore Validation | Minimum: 350, Maximum: 850 | Matches original EDA | Passed |
| 13 | Age Validation | Minimum: 18, Maximum: 92 | Matches original EDA | Passed |
| 14 | Tenure Validation | Minimum: 0, Maximum: 10 | Matches original EDA | Passed |
| 15 | Balance Validation | Minimum: 0, Maximum: 250898.09 | Matches original EDA | Passed |
| 16 | EstimatedSalary Validation | Minimum: 11.58, Maximum: 199992.48 | Matches original EDA | Passed |
| 17 | RowNumber Validation | Minimum: 1, Maximum: 10000 | Matches original EDA | Passed |
| 18 | CustomerId Uniqueness | 10,000 unique IDs out of 10,000 records | No correction required | Passed |
| 19 | Final Record Count Comparison | Raw: 10,000, Cleaned: 10,000 | No records added or removed | Passed |

## 4. Cleaning Actions Performed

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

## 5. Issues Identified

No confirmed data quality issues requiring correction or deletion were identified during the performed checks.

| Issue | Result |
|---|---|
| Missing Values | None found |
| Duplicate Customer IDs | None found |
| Duplicate Row Numbers | None found |
| Exact Duplicate Records | None found |
| Unexpected Categorical Values | None found in validated columns |
| Record Count Difference | 0 |

## 6. Final Validation Summary

| Validation Metric | Final Result |
|---|---:|
| Original Records | 10,000 |
| Cleaned Records | 10,000 |
| Unique Customer IDs | 10,000 |
| NULL Values | 0 |
| Duplicate Customer IDs | 0 |
| Duplicate Row Numbers | 0 |
| Exact Duplicate Rows | 0 |
| Record Count Difference | 0 |

## 7. Conclusion

The dataset was successfully inspected and validated using SQL in MySQL Workbench.

No confirmed data quality issues requiring data modification were identified. Therefore, no records were deleted and no values were replaced.

The cleaned working table contains all 10,000 original records, and the original dataset remains unchanged.

The dataset passed the data quality checks performed during this cleaning phase and is ready for the next stage of the project, subject to any additional validation requirements.