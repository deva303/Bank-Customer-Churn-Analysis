Gender ( Data Distribution Analysis. )

SELECT
    Gender,
    COUNT(*) AS total_customers,
    SUM(Exited = 1) AS churned_customers,
    SUM(Exited = 0) AS retained_customers,
    ROUND(AVG(Exited) * 100, 2) AS churn_rate
FROM churn_modelling
GROUP BY Gender
ORDER BY Gender;23. HasCrCard ( Data Distribution Analysis. )

