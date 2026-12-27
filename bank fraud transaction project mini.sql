CREATE DATABASE banking_fraud_database;
use  banking_fraud_database;
describe transactions1;
SELECT * 
FROM transactions1
LIMIT 10;

DESCRIBE transactions1 ;

#1.Total Transactions
SELECT COUNT(*) AS Total_Transactions
FROM transactions1 ;

#2.Total Transaction Amount
SELECT SUM(`Amount (USD)`) AS Total_Transaction_Amount
FROM transactions1;

#3.Fraud Transactions
SELECT COUNT(*) AS Fraud_Transactions
FROM transactions1
WHERE Fraud = 'Yes';

#4.Fraud Amount
SELECT SUM(`Amount (USD)`) AS Fraud_Amount
FROM transactions1
WHERE Fraud = 'Yes';

#5.Fraud Rate %
SELECT 
    ROUND(
        100.0 * SUM(CASE WHEN Fraud = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS Fraud_Rate_Percentage
FROM transactions1;

#6.Average Risk Score
SELECT 
    ROUND(AVG(`Money Laundering Risk Score`), 2) AS Average_Risk_Score
FROM transactions1;

#7.Dashboard 1 Charts(Fraud vs Non-Fraud)
SELECT 
    Fraud,
    COUNT(*) AS Transaction_Count
FROM transactions1
GROUP BY Fraud;

#8.Chart 2 — Transactions by Country
SELECT 
    Country,
    COUNT(*) AS Transaction_Count
FROM transactions1
GROUP BY Country
ORDER BY Transaction_Count DESC;

#9.Chart 3 — Fraud by Country
SELECT 
    Country,
    COUNT(*) AS Fraud_Transactions
FROM transactions1
WHERE Fraud = 'Yes'
GROUP BY Country
ORDER BY Fraud_Transactions DESC;

#10.Chart 4 — Transactions Over Time
SELECT 
    `Date of Transaction`,
    COUNT(*) AS Transaction_Count
FROM transactions1
GROUP BY `Date of Transaction`
ORDER BY `Date of Transaction`;

#11.Dashboard 2 — Fraud Analysis(Total Fraud Transactions)
SELECT COUNT(*) AS Total_Fraud_Transactions
FROM  transactions1
WHERE Fraud = 'Yes';

#12.Fraud Rate %
SELECT 
    ROUND(
        100.0 * SUM(CASE WHEN Fraud = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS Fraud_Rate
FROM transactions1;

#13.Total Fraud Amount
SELECT 
    SUM(`Amount (USD)`) AS Total_Fraud_Amount
FROM transactions1
WHERE Fraud = 'Yes';

#14.Average Fraud Amount
SELECT 
    ROUND(AVG(`Amount (USD)`), 2) AS Average_Fraud_Amount
FROM transactions1
WHERE Fraud = 'Yes';

#15.Chart 1 — Fraud by Transaction Type
SELECT 
    `Transaction Type`,
    COUNT(*) AS Fraud_Transactions
FROM transactions1
WHERE Fraud = 'Yes'
GROUP BY `Transaction Type`
ORDER BY Fraud_Transactions DESC;

#16.Chart 2 — Fraud by Industry
SELECT 
    Industry,
    COUNT(*) AS Fraud_Transactions
FROM transactions1
WHERE Fraud = 'Yes'
GROUP BY Industry
ORDER BY Fraud_Transactions DESC;

#17.Chart 3 — Fraud by Country
SELECT 
    Country,
    COUNT(*) AS Fraud_Transactions
FROM transactions1
WHERE Fraud = 'Yes'
GROUP BY Country
ORDER BY Fraud_Transactions DESC
LIMIT 10;

#18.Chart 4 — Fraud by Risk Score
SELECT 
    `Money Laundering Risk Score`,
    COUNT(*) AS Fraud_Transactions
FROM transactions1
WHERE Fraud = 'Yes'
GROUP BY `Money Laundering Risk Score`
ORDER BY `Money Laundering Risk Score`;

#19.Chart 5 — Fraud by Financial Institution
SELECT 
    `Financial Institution`,
    COUNT(*) AS Fraud_Transactions
FROM transactions1
WHERE Fraud = 'Yes'
GROUP BY `Financial Institution`
ORDER BY Fraud_Transactions DESC
LIMIT 10;

#20.Dashboard 3 — Risk Analysis(Average Risk Score)
SELECT 
    ROUND(AVG(`Money Laundering Risk Score`), 2) AS Average_Risk_Score
FROM transactions1;

#21.High-Risk Transactions
SELECT COUNT(*) AS High_Risk_Transactions
FROM transactions1
WHERE `Money Laundering Risk Score` >= 75;

#22.Shell Companies Involved
SELECT 
    SUM(`Shell Companies Involved`) AS Total_Shell_Companies
FROM transactions1;

#23.Tax Haven Transactions
SELECT COUNT(*) AS Tax_Haven_Transactions
FROM transactions1
WHERE `Tax Haven Country` IS NOT NULL
  AND `Tax Haven Country` <> '';
  
  #24.Chart 1 — Risk Score Distribution
  SELECT 
    `Money Laundering Risk Score`,
    COUNT(*) AS Transaction_Count
FROM transactions1
GROUP BY `Money Laundering Risk Score`
ORDER BY `Money Laundering Risk Score`;

#25.Chart 2 — Shell Companies by Risk
SELECT 
    `Shell Companies Involved`,
    COUNT(*) AS Transaction_Count
FROM transactions1
GROUP BY `Shell Companies Involved`
ORDER BY `Shell Companies Involved`;

#26.Chart 3 — Transactions by Source of Money
SELECT 
    `Source of Money`,
    COUNT(*) AS Transaction_Count
FROM transactions1
GROUP BY `Source of Money`
ORDER BY Transaction_Count DESC;

#27.Chart 4 — Tax Haven Country Analysis
SELECT 
    `Tax Haven Country`,
    COUNT(*) AS Transaction_Count
FROM transactions1
WHERE `Tax Haven Country` IS NOT NULL
  AND `Tax Haven Country` <> ''
GROUP BY `Tax Haven Country`
ORDER BY Transaction_Count DESC
LIMIT 10;

#28.Dashboard 4 — Geo Analysis(Total Countries)
SELECT COUNT(DISTINCT Country) AS Total_Countries
FROM transactions1;

#29.Total Destination Countries
SELECT COUNT(DISTINCT `Destination Country`) AS Destination_Countries
FROM transactions1;

#30.International Transactions
SELECT COUNT(*) AS International_Transactions
FROM transactions1
WHERE Country <> `Destination Country`;

#30.Highest Fraud Country
SELECT 
    Country,
    COUNT(*) AS Fraud_Transactions
FROM transactions1
WHERE Fraud = 'Yes'
GROUP BY Country
ORDER BY Fraud_Transactions DESC
LIMIT 1;


#31.Chart 1 — Transactions by Financial Institution
SELECT 
    `Financial Institution`,
    COUNT(*) AS Transaction_Count
FROM transactions1
GROUP BY `Financial Institution`
ORDER BY Transaction_Count DESC
LIMIT 10;

#32.🍩 Chart 2 — Transaction Type Distribution
SELECT 
    `Transaction Type`,
    COUNT(*) AS Transaction_Count
FROM transactions1
GROUP BY `Transaction Type`
ORDER BY Transaction_Count DESC;

#33.Chart 3 — Transactions Reported by Authority
SELECT 
    `Reported by Authority`,
    COUNT(*) AS Transaction_Count
FROM transactions1
GROUP BY `Reported by Authority`
ORDER BY Transaction_Count DESC;

#34.Chart 4 — Top Destination Countries
SELECT 
    `Destination Country`,
    COUNT(*) AS Transaction_Count
FROM transactions1
GROUP BY `Destination Country`
ORDER BY Transaction_Count DESC
LIMIT 10;

#35.Optional — Origin Country → Destination Country
SELECT 
    Country,
    `Destination Country`,
    COUNT(*) AS Transaction_Count
FROM transactions1
GROUP BY Country, `Destination Country`
ORDER BY Country, Transaction_Count DESC;




