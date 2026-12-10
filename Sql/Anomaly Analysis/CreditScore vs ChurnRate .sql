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