

SELECT
    COUNT(*) AS total_records,

    SUM(RowNumber IS NULL) AS null_RowNumber,
    SUM(CustomerId IS NULL) AS null_CustomerId,
    SUM(Surname IS NULL) AS null_Surname,
    SUM(CreditScore IS NULL) AS null_CreditScore,
    SUM(Geography IS NULL) AS null_Geography,
    SUM(Gender IS NULL) AS null_Gender,
    SUM(Age IS NULL) AS null_Age,
    SUM(Tenure IS NULL) AS null_Tenure,
    SUM(Balance IS NULL) AS null_Balance,
    SUM(NumOfProducts IS NULL) AS null_NumOfProducts,
    SUM(HasCrCard IS NULL) AS null_HasCrCard,
    SUM(IsActiveMember IS NULL) AS null_IsActiveMember,
    SUM(EstimatedSalary IS NULL) AS null_EstimatedSalary,
    SUM(Exited IS NULL) AS null_Exited

FROM churn_modelling;