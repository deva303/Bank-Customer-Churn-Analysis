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