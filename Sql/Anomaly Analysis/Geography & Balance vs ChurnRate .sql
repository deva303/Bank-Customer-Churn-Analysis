Geography & Balance ( Data Distribution Analysis. )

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