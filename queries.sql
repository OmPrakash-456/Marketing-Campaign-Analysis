SELECT 1 AS campaign, COUNT(*) AS n, SUM(AcceptedCmp1) AS conversions, AVG(1.0*AcceptedCmp1) AS rate FROM customers UNION ALL
SELECT 2 AS campaign, COUNT(*) AS n, SUM(AcceptedCmp2) AS conversions, AVG(1.0*AcceptedCmp2) AS rate FROM customers UNION ALL
SELECT 3 AS campaign, COUNT(*) AS n, SUM(AcceptedCmp3) AS conversions, AVG(1.0*AcceptedCmp3) AS rate FROM customers UNION ALL
SELECT 4 AS campaign, COUNT(*) AS n, SUM(AcceptedCmp4) AS conversions, AVG(1.0*AcceptedCmp4) AS rate FROM customers UNION ALL
SELECT 5 AS campaign, COUNT(*) AS n, SUM(AcceptedCmp5) AS conversions, AVG(1.0*AcceptedCmp5) AS rate FROM customers UNION ALL
SELECT 6 AS campaign, COUNT(*) AS n, SUM(Response) AS conversions, AVG(1.0*Response) AS rate FROM customers;

SELECT 'AgeBand' AS dimension, AgeBand AS segment, COUNT(*) AS n, SUM(Response) AS conversions, AVG(1.0*Response) AS rate, AVG(TotalSpend) AS avg_spend FROM customers GROUP BY AgeBand UNION ALL
SELECT 'IncomeQuartile' AS dimension, IncomeQuartile AS segment, COUNT(*) AS n, SUM(Response) AS conversions, AVG(1.0*Response) AS rate, AVG(TotalSpend) AS avg_spend FROM customers GROUP BY IncomeQuartile UNION ALL
SELECT 'Education' AS dimension, Education AS segment, COUNT(*) AS n, SUM(Response) AS conversions, AVG(1.0*Response) AS rate, AVG(TotalSpend) AS avg_spend FROM customers GROUP BY Education UNION ALL
SELECT 'Marital_Status' AS dimension, Marital_Status AS segment, COUNT(*) AS n, SUM(Response) AS conversions, AVG(1.0*Response) AS rate, AVG(TotalSpend) AS avg_spend FROM customers GROUP BY Marital_Status UNION ALL
SELECT 'Children' AS dimension, Children AS segment, COUNT(*) AS n, SUM(Response) AS conversions, AVG(1.0*Response) AS rate, AVG(TotalSpend) AS avg_spend FROM customers GROUP BY Children UNION ALL
SELECT 'Tenure' AS dimension, Tenure AS segment, COUNT(*) AS n, SUM(Response) AS conversions, AVG(1.0*Response) AS rate, AVG(TotalSpend) AS avg_spend FROM customers GROUP BY Tenure UNION ALL
SELECT 'IncomeChildren' AS dimension, IncomeChildren AS segment, COUNT(*) AS n, SUM(Response) AS conversions, AVG(1.0*Response) AS rate, AVG(TotalSpend) AS avg_spend FROM customers GROUP BY IncomeChildren;

SELECT COUNT(*) AS n, SUM(Response) AS conversions, SUM(Response*Z_Revenue-Z_CostContact) AS profit FROM customers;
