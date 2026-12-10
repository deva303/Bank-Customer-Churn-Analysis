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