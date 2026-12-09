1 . Table structre

DESCRIBE churn_modelling;
------------------------------------------

2. Total record count 

SELECT COUNT(*) AS total_records
FROM churn_modelling;
------------------------------------------

3. Data preview

SELECT *
FROM churn_modelling
LIMIT 10;
------------------------------------------

4. Geography ( Categorical Value Analysis ) 

SELECT
    Geography,
    COUNT(*) AS customer_count
FROM churn_modelling
GROUP BY Geography
ORDER BY customer_count DESC;
------------------------------------------

5. Gender ( Categorical Value Analysis ) 

SELECT
    Gender,
    COUNT(*) AS customer_count
FROM churn_modelling
GROUP BY Gender
ORDER BY customer_count DESC;
------------------------------------------

6. HasCrCard ( Categorical Value Analysis ) 

SELECT
    HasCrCard,
    COUNT(*) AS customer_count
FROM churn_modelling
GROUP BY HasCrCard
ORDER BY HasCrCard;
------------------------------------------

7. IsActiveMember ( Categorical Value Analysis ) 

SELECT
    IsActiveMember,
    COUNT(*) AS customer_count
FROM churn_modelling
GROUP BY IsActiveMember
ORDER BY IsActiveMember;
------------------------------------------

8. exited ( Categorical Value Analysis )  

SELECT
    Exited,
    COUNT(*) AS customer_count
FROM churn_modelling
GROUP BY Exited
ORDER BY Exited;
------------------------------------------

9. CreditScore ( Numerical Data Profiling )

SELECT
    MIN(CreditScore) AS minimum_score,
    MAX(CreditScore) AS maximum_score,
    AVG(CreditScore) AS average_score,
    COUNT(DISTINCT CreditScore) AS unique_scores,
    COUNT(*) AS total_records
FROM churn_modelling; 

WITH ranked_data AS (
    SELECT
        CreditScore,
        ROW_NUMBER() OVER (ORDER BY CreditScore) AS rn,
        COUNT(*) OVER () AS total_count
    FROM churn_modelling
)

SELECT
    AVG(CreditScore) AS median_credit_score
FROM ranked_data
WHERE rn IN (
    FLOOR((total_count + 1) / 2),
    FLOOR((total_count + 2) / 2)
);
------------------------------------------

10. Age ( Numerical Data Profiling )

SELECT
    COUNT(Age) AS total_records,
    MIN(Age) AS minimum_age,
    MAX(Age) AS maximum_age,
    AVG(Age) AS mean_age,
    COUNT(DISTINCT Age) AS distinct_ages,
    STDDEV(Age) AS standard_deviation
FROM churn_modelling;

WITH ranked_data AS (
    SELECT
        Age,
        ROW_NUMBER() OVER (ORDER BY Age) AS rn,
        COUNT(*) OVER () AS total_count
    FROM churn_modelling
)
SELECT
    AVG(Age) AS median_age
FROM ranked_data
WHERE rn IN (
    FLOOR((total_count + 1) / 2),
    FLOOR((total_count + 2) / 2)
);
------------------------------------------

11. Tenure ( Numerical Data Profiling )

SELECT
    COUNT(Tenure) AS total_records,
    MIN(Tenure) AS minimum_tenure,
    MAX(Tenure) AS maximum_tenure,
    AVG(Tenure) AS mean_tenure,
    COUNT(DISTINCT Tenure) AS distinct_tenure,
    STDDEV(Tenure) AS standard_deviation
FROM churn_modelling;

WITH ranked_data AS (
    SELECT
        Tenure,
        ROW_NUMBER() OVER (ORDER BY Tenure) AS rn,
        COUNT(*) OVER () AS total_count
    FROM churn_modelling
)
SELECT
    AVG(Tenure) AS median_tenure
FROM ranked_data
WHERE rn IN (
    FLOOR((total_count + 1) / 2),
    FLOOR((total_count + 2) / 2)
);
------------------------------------------

12. Balance ( Numerical Data Profiling )

SELECT
    COUNT(Balance) AS total_records,
    MIN(Balance) AS minimum_balance,
    MAX(Balance) AS maximum_balance,
    AVG(Balance) AS mean_balance,
    COUNT(DISTINCT Balance) AS distinct_balances,
    STDDEV(Balance) AS standard_deviation
FROM churn_modelling;

WITH ranked_data AS (
    SELECT
        Balance,
        ROW_NUMBER() OVER (ORDER BY Balance) AS rn,
        COUNT(*) OVER () AS total_count
    FROM churn_modelling
)
SELECT
    AVG(Balance) AS median_balance
FROM ranked_data
WHERE rn IN (
    FLOOR((total_count + 1) / 2),
    FLOOR((total_count + 2) / 2)
);
------------------------------------------

13. NumOfProducts ( Numerical Data Profiling )

SELECT
    COUNT(NumOfProducts) AS total_records,
    MIN(NumOfProducts) AS minimum_products,
    MAX(NumOfProducts) AS maximum_products,
    AVG(NumOfProducts) AS mean_products,
    COUNT(DISTINCT NumOfProducts) AS distinct_products,
    STDDEV(NumOfProducts) AS standard_deviation
FROM churn_modelling;

WITH ranked_data AS (
    SELECT
        NumOfProducts,
        ROW_NUMBER() OVER (ORDER BY NumOfProducts) AS rn,
        COUNT(*) OVER () AS total_count
    FROM churn_modelling
)
SELECT AVG(NumOfProducts) AS median_products
FROM ranked_data
WHERE rn IN (
    FLOOR((total_count + 1) / 2),
    FLOOR((total_count + 2) / 2)
); 
------------------------------------------

14. EstimatedSalary ( Numerical Data Profiling )

SELECT
    COUNT(EstimatedSalary) AS total_records,
    MIN(EstimatedSalary) AS minimum_salary,
    MAX(EstimatedSalary) AS maximum_salary,
    AVG(EstimatedSalary) AS mean_salary,
    COUNT(DISTINCT EstimatedSalary) AS distinct_salaries,
    STDDEV(EstimatedSalary) AS standard_deviation
FROM churn_modelling;

WITH ranked_data AS (
    SELECT
        EstimatedSalary,
        ROW_NUMBER() OVER (ORDER BY EstimatedSalary) AS rn,
        COUNT(*) OVER () AS total_count
    FROM churn_modelling
)
SELECT
    AVG(EstimatedSalary) AS median_salary
FROM ranked_data
WHERE rn IN (
    FLOOR((total_count + 1) / 2),
    FLOOR((total_count + 2) / 2)
);
------------------------------------------

15.  Age Distribution ( Data Distribution Analysis. )

SELECT
    CASE
        WHEN Age BETWEEN 18 AND 29 THEN '18-29'
        WHEN Age BETWEEN 30 AND 39 THEN '30-39'
        WHEN Age BETWEEN 40 AND 49 THEN '40-49'
        WHEN Age BETWEEN 50 AND 59 THEN '50-59'
        WHEN Age BETWEEN 60 AND 69 THEN '60-69'
        ELSE '70+'
    END AS age_group,

    COUNT(*) AS total_customers,

    SUM(Exited = 1) AS churned_customers,

    SUM(Exited = 0) AS retained_customers,

    ROUND(AVG(Exited) * 100, 2) AS churn_rate

FROM churn_modelling
GROUP BY age_group
ORDER BY MIN(Age); 
------------------------------------------

16. CreditScore ( Data Distribution Analysis. )

SELECT
    CASE
        WHEN CreditScore < 500 THEN 'Poor'
        WHEN CreditScore BETWEEN 500 AND 599 THEN 'Fair'
        WHEN CreditScore BETWEEN 600 AND 699 THEN 'Good'
        WHEN CreditScore BETWEEN 700 AND 799 THEN 'Very Good'
        ELSE 'Excellent'
    END AS credit_score_group,

    COUNT(*) AS total_customers,

    SUM(Exited = 1) AS churned_customers,

    SUM(Exited = 0) AS retained_customers,

    ROUND(AVG(Exited) * 100, 2) AS churn_rate

FROM churn_modelling
GROUP BY credit_score_group
ORDER BY MIN(CreditScore);
------------------------------------------

17. Tenure ( Data Distribution Analysis. )

SELECT
    CASE
        WHEN Tenure BETWEEN 0 AND 2 THEN '0-2 Years'
        WHEN Tenure BETWEEN 3 AND 5 THEN '3-5 Years'
        WHEN Tenure BETWEEN 6 AND 8 THEN '6-8 Years'
        ELSE '9-10 Years'
    END AS tenure_group,

    COUNT(*) AS total_customers,

    SUM(Exited = 1) AS churned_customers,

    SUM(Exited = 0) AS retained_customers,

    ROUND(AVG(Exited) * 100, 2) AS churn_rate

FROM churn_modelling
GROUP BY tenure_group
ORDER BY MIN(Tenure);
------------------------------------------

18. Balance ( Data Distribution Analysis. )

SELECT
    CASE
        WHEN Balance = 0 THEN 'Zero Balance'
        WHEN Balance BETWEEN 0.01 AND 50000 THEN 'Low Balance'
        WHEN Balance BETWEEN 50000.01 AND 100000 THEN 'Medium Balance'
        WHEN Balance BETWEEN 100000.01 AND 150000 THEN 'High Balance'
        ELSE 'Very High Balance'
    END AS balance_group,

    COUNT(*) AS total_customers,

    SUM(Exited = 1) AS churned_customers,

    SUM(Exited = 0) AS retained_customers,

    ROUND(AVG(Exited) * 100, 2) AS churn_rate

FROM churn_modelling
GROUP BY balance_group
ORDER BY MIN(Balance);
------------------------------------------

19 . NumOfProducts ( Data Distribution Analysis. )

SELECT
    NumOfProducts,

    COUNT(*) AS total_customers,

    SUM(Exited = 1) AS churned_customers,

    SUM(Exited = 0) AS retained_customers,

    ROUND(AVG(Exited) * 100, 2) AS churn_rate

FROM churn_modelling
GROUP BY NumOfProducts
ORDER BY NumOfProducts;
------------------------------------------

20 . EstimatedSalary ( Data Distribution Analysis. )

SELECT
    CASE
        WHEN EstimatedSalary < 50000 THEN 'Low Salary'
        WHEN EstimatedSalary BETWEEN 50000 AND 99999.99 THEN 'Medium Salary'
        WHEN EstimatedSalary BETWEEN 100000 AND 149999.99 THEN 'High Salary'
        ELSE 'Very High Salary'
    END AS salary_group,

    COUNT(*) AS total_customers,

    SUM(Exited = 1) AS churned_customers,

    SUM(Exited = 0) AS retained_customers,

    ROUND(AVG(Exited) * 100, 2) AS churn_rate

FROM churn_modelling
GROUP BY salary_group
ORDER BY MIN(EstimatedSalary);
------------------------------------------

21 . Geography ( Data Distribution Analysis. )

SELECT
    Geography,
    COUNT(*) AS total_customers,
    SUM(Exited = 1) AS churned_customers,
    SUM(Exited = 0) AS retained_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate
FROM churn_modelling
GROUP BY Geography
ORDER BY Geography;
------------------------------------------

22. Gender ( Data Distribution Analysis. )

SELECT
    Gender,
    COUNT(*) AS total_customers,
    SUM(Exited = 1) AS churned_customers,
    SUM(Exited = 0) AS retained_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate
FROM churn_modelling
GROUP BY Gender
ORDER BY Gender;
------------------------------------------

23. HasCrCard ( Data Distribution Analysis. )

SELECT
    HasCrCard,
    COUNT(*) AS total_customers,
    SUM(Exited = 1) AS churned_customers,
    SUM(Exited = 0) AS retained_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate
FROM churn_modelling
GROUP BY HasCrCard
ORDER BY HasCrCard;
------------------------------------------

24. IsActiveMember ( Data Distribution Analysis. )

SELECT
    IsActiveMember,
    COUNT(*) AS total_customers,
    SUM(Exited = 1) AS churned_customers,
    SUM(Exited = 0) AS retained_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate
FROM churn_modelling
GROUP BY IsActiveMember
ORDER BY IsActiveMember;
------------------------------------------

25. IsActiveMember & NumOfProducts ( Data Distribution Analysis. )

SELECT
    NumOfProducts,
    IsActiveMember,
    COUNT(*) AS total_customers,
    SUM(Exited = 1) AS churned_customers,
    SUM(Exited = 0) AS retained_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate
FROM churn_modelling
GROUP BY NumOfProducts, IsActiveMember
ORDER BY NumOfProducts, IsActiveMember;
------------------------------------------

26. Geography & Gender ( Data Distribution Analysis. )

SELECT
    Geography,
    Gender,
    COUNT(*) AS total_customers,
    SUM(Exited = 1) AS churned_customers,
    SUM(Exited = 0) AS retained_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate
FROM churn_modelling
GROUP BY Geography, Gender
ORDER BY Geography, Gender;
------------------------------------------

26. Geography & Age ( Data Distribution Analysis. )

SELECT
    Geography,
    CASE
        WHEN Age BETWEEN 18 AND 29 THEN '18-29'
        WHEN Age BETWEEN 30 AND 39 THEN '30-39'
        WHEN Age BETWEEN 40 AND 49 THEN '40-49'
        WHEN Age BETWEEN 50 AND 59 THEN '50-59'
        WHEN Age BETWEEN 60 AND 69 THEN '60-69'
        ELSE '70+'
    END AS age_group,
    COUNT(*) AS total_customers,
    SUM(Exited = 1) AS churned_customers,
    SUM(Exited = 0) AS retained_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate
FROM churn_modelling
GROUP BY Geography, age_group
ORDER BY Geography, age_group;
------------------------------------------

26. Geography & Balance ( Data Distribution Analysis. )

SELECT
    Geography,
    CASE
        WHEN Balance = 0 THEN 'Zero Balance'
        WHEN Balance <= 50000 THEN 'Low Balance'
        WHEN Balance <= 100000 THEN 'Medium Balance'
        WHEN Balance <= 150000 THEN 'High Balance'
        ELSE 'Very High Balance'
    END AS balance_group,
    COUNT(*) AS total_customers,
    SUM(Exited = 1) AS churned_customers,
    SUM(Exited = 0) AS retained_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate
FROM churn_modelling
GROUP BY Geography, balance_group
ORDER BY Geography, balance_group;
------------------------------------------

27. Geography ( Data Distribution Analysis. )

SELECT
    Geography,
    COUNT(*) AS zero_balance_customers,
    SUM(Exited = 1) AS churned_customers,
    SUM(Exited = 0) AS retained_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate
FROM churn_modelling
WHERE Balance = 0
GROUP BY Geography
ORDER BY Geography;
