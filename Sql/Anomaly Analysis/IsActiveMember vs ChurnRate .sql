IsActiveMember ( Data Distribution Analysis. )

SELECT
    IsActiveMember,
    COUNT(*) AS total_customers,
    SUM(Exited = 1) AS churned_customers,
    SUM(Exited = 0) AS retained_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate
FROM churn_modelling
GROUP BY IsActiveMember
ORDER BY IsActiveMember;