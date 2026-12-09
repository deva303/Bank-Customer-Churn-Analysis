SELECT
    CustomerId,
    COUNT(*) AS duplicate_count
FROM churn_modelling
GROUP BY CustomerId
HAVING COUNT(*) > 1;

-----------------------

SELECT
    RowNumber,
    COUNT(*) AS duplicate_count
FROM churn_modelling
GROUP BY RowNumber
HAVING COUNT(*) > 1;