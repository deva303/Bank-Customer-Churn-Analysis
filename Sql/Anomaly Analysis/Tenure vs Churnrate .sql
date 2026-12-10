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