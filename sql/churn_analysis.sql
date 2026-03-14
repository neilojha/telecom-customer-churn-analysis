SELECT
CustomerID,
tenure_month,
monthly_charges,
CLTV,
(
    SELECT ROUND(AVG(monthly_charges),2)
    FROM telco_clean
) AS avg_monthly_charges
FROM telco_clean
WHERE
tenure_month < 12
AND monthly_charges > (
    SELECT AVG(monthly_charges)
    FROM telco_clean
)
AND churn_label = 'Yes'
ORDER BY CLTV DESC;