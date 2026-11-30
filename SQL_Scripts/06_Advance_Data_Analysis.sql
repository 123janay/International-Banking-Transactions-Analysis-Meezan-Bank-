
-- 1. Find the top 10 customers by transaction volume and calculate
--    their percentage contribution to all transactions.
USE Meezan_Intel_Transactions

WITH CustomerTransaction AS
(
SELECT 
	Customer_ID,
	COUNT(*) AS TotalTransaction
FROM Transactions_Clean
GROUP BY Customer_ID
)
SELECT TOP 10
	Customer_ID,
	TotalTransaction, 
	CAST(TotalTransaction * 100.0 / SUM(TotalTransaction) OVER() AS DECIMAL(10,2)) AS PercetageContribution
FROM CustomerTransaction
ORDER BY TotalTransaction DESC







-- 2. Identify customers whose total transaction amount is higher
--    than the average customer transaction amount.

WITH CusomterAmount AS
(
SELECT 
	Customer_ID,
	SUM(Transaction_Amount) AS TotalAmount
FROM Transactions_Clean
GROUP BY Customer_ID
)
SELECT 
	Customer_ID,
	TotalAmount
FROM CusomterAmount
WHERE TotalAmount >
(
	SELECT 
		AVG(TotalAmount) AS AverageAmount
	FROM CusomterAmount
)
ORDER BY TotalAmount DESC







-- 3. Find customers who have used at least three different transaction types.

SELECT 
	Customer_ID,
	COUNT(DISTINCT Transaction_Type) AS DifferentTransactionType,
	COUNT(*) AS TotalTransaction
FROM Transactions_Clean
GROUP BY Customer_ID
HAVING COUNT(DISTINCT Transaction_Type) > = 3
ORDER BY DifferentTransactionType DESC, TotalTransaction DESC





-- 4. Rank customers by their average transaction amount within each source country.

WITH CustomerAverage AS 
(
SELECT 
	Customer_ID,
	Source_Country,
	CAST(AVG(Transaction_Amount) AS DECIMAL(10,2)) AS AverageAmount
FROM Transactions_Clean
GROUP BY Customer_ID, Source_Country
)
SELECT 
	Customer_ID,
	Source_Country,
	AverageAmount,
	RANK() OVER (PARTITION BY Source_Country ORDER BY AverageAmount DESC) AS CustomerRanking
FROM CustomerAverage
ORDER BY Source_Country, CustomerRanking








-- 5. Identify customers whose latest transaction amount is higher than 
--    their previous transaction amount.
WITH CustomerHistory AS
(
SELECT 
	Customer_ID,
	Transaction_ID,
	Source_Country,
	Transaction_Date,
	Transaction_Amount,
	LAG(Transaction_Amount) OVER (PARTITION BY Customer_ID ORDER BY Transaction_Date, Transaction_ID) AS PreviousAmount
FROM Transactions_Clean
)
SELECT
	*
FROM CustomerHistory
WHERE Transaction_Amount > PreviousAmount
ORDER BY Customer_ID, Transaction_Date







-- 6. Calculate the fee percentage for each transaction and identify the 
--    top 20 transactions with the highest fee percentage.

SELECT TOP 20
    Transaction_ID,
    Transaction_Type,
    Transaction_Amount,
    Fee_Charged,
    CAST(
        Fee_Charged * 100.0 /
        NULLIF(Transaction_Amount, 0)
        AS DECIMAL(10,2)
    ) AS Fee_Percentage
FROM dbo.Transactions_Clean
ORDER BY Fee_Percentage DESC





-- 7. Find the currency pairs with the highest average exchange rate.

SELECT 
	Source_Currency,
	Destination_Currency,
	COUNT(*) AS TotalTransaction,
	CAST(AVG(Exchange_Rate) AS DECIMAL(10,2)) AS AverageExchangeRate
FROM Transactions_Clean
GROUP BY Source_Currency, Destination_Currency
ORDER BY AverageExchangeRate DESC







-- 8. Calculate the percentage contribution of each transaction type to total transaction volume.

WITH TransTypeCount AS
(
SELECT 
	Transaction_Type,
	COUNT(*) AS TotalTransaction
FROM Transactions_Clean	
GROUP BY Transaction_Type
)
SELECT 
	Transaction_Type,
	TotalTransaction,
	CAST(TotalTransaction * 100.0 / SUM(TotalTransaction) OVER () AS DECIMAL(10,2)) AS PercentageTrans
FROM TransTypeCount
ORDER BY TotalTransaction DESC





-- 9. Identify the top three destination countries by transaction amount for each source country.

WITH CountryAmount AS
(
SELECT 
	Source_Country,
	Destination_Country,
	SUM(Transaction_Amount) AS TotalAmount
FROM Transactions_Clean
GROUP BY Source_Country, Destination_Country
),
CountryRanking AS
(
	SELECT *,
		RANK() OVER(PARTITION BY Source_Country ORDER BY TotalAmount DESC) AS CountryRanks
	FROM CountryAmount
)
SELECT *
FROM CountryRanking
WHERE CountryRanks <= 3
ORDER BY Source_Country, CountryRanks






-- 10. Calculate monthly transaction amounts and compare each month with the previous month.

WITH Monthly_Amounts AS
(
    SELECT
        DATEFROMPARTS(
            YEAR(Transaction_Date),
            MONTH(Transaction_Date),
            1
        ) AS Transaction_Month,
        SUM(Transaction_Amount) AS Total_Amount
    FROM dbo.Transactions_Clean
    GROUP BY
        YEAR(Transaction_Date),
        MONTH(Transaction_Date)
),
Monthly_Comparison AS
(
    SELECT
        Transaction_Month,
        Total_Amount,
        LAG(Total_Amount) OVER
        (
            ORDER BY Transaction_Month
        ) AS Previous_Month_Amount
    FROM Monthly_Amounts
)
SELECT
    Transaction_Month,
    Total_Amount,
    Previous_Month_Amount,
    Total_Amount - Previous_Month_Amount AS Amount_Difference,
    CAST(
        (Total_Amount - Previous_Month_Amount) * 100.0 /
        NULLIF(Previous_Month_Amount, 0)
        AS DECIMAL(10,2)
    ) AS Growth_Percentage
FROM Monthly_Comparison
ORDER BY Transaction_Month





-- 11. Find customers who have both fraud-flagged and AML-flagged transactions.

SELECT 
	Customer_ID,
	SUM(CASE WHEN Fraud_Flag = 1 THEN 1 ELSE 0 END) AS FraudTransaction,
	SUM(CASE WHEN AML_Flag = 1 THEN 1 ELSE 0 END) AS AMLTransaction
FROM Transactions_Clean
GROUP BY Customer_ID
HAVING 
	SUM(CASE WHEN Fraud_Flag = 1 THEN 1 ELSE 0 END) > 0
	AND 
	SUM(CASE WHEN AML_Flag = 1 THEN 1 ELSE 0 END) > 0 
ORDER BY FraudTransaction DESC, AMLTransaction DESC

-- Checking to verify it
SELECT *
FROM Transactions_Clean
WHERE Customer_ID = 'CUST6340'







-- 12. Calculate the fraud rate for each transaction type.

SELECT
	Transaction_Type,
	COUNT(*) AS TotalTransaction,
	SUM(CASE WHEN Fraud_Flag = 1 THEN 1 ELSE 0 END) AS FraudTransaction,
	CONCAT(CAST(SUM(CASE WHEN Fraud_Flag = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS DECIMAL(10,2)) , '%') AS FraudRate
FROM Transactions_Clean
GROUP BY Transaction_Type
ORDER BY FraudRate DESC







-- 13. Identify countries with the highest AML-flagged transaction percentage.

SELECT
	Source_Country,
	COUNT(*) AS TotalTransaction,
	SUM(CASE WHEN AML_Flag = 1 THEN 1 ELSE 0 END) AS AMLflagged,
	CAST(SUM(CASE WHEN AML_Flag = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS DECIMAL(10,2)) AS TransactionPercentage
FROM Transactions_Clean
GROUP BY Source_Country
ORDER BY TransactionPercentage DESC






-- 14. Identify transactions with high risk scores but no fraud or AML flags.

SELECT 
	Transaction_ID,
	Customer_ID,
	Transaction_Type,
	Transaction_Amount,
	Risk_Score,
	AML_Flag
FROM Transactions_Clean
WHERE Risk_Score > 70
	  AND Fraud_Flag = 0
	  AND AML_Flag = 0
ORDER BY Risk_Score DESC, Transaction_Amount DESC







-- 15. Find the top 10% of customers based on total transaction amount.

WITH CustomerTotal AS
(
SELECT 
	Customer_ID,
	SUM(Transaction_Amount) AS TotalAmount
FROM Transactions_Clean
GROUP BY Customer_ID
),

CustomerRanking AS
(
SELECT 
	Customer_ID,
	TotalAmount,
	NTILE(10) OVER (ORDER BY TotalAmount DESC) AS Top10Customers
FROM CustomerTotal
)
SELECT 
	Customer_ID,
	TotalAmount
FROM CustomerRanking
WHERE Top10Customers = 1
ORDER BY TotalAmount DESC









-- 16. Calculate the cumulative transaction amount for each customer over time.

SELECT 
	Customer_ID,
	Transaction_ID,
	Transaction_Date,
	Transaction_Amount,
	SUM(Transaction_Amount) OVER (PARTITION BY Customer_ID 
							ORDER BY Transaction_Date,  Transaction_ID
							ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS ComulativeSum
FROM Transactions_Clean
ORDER BY Customer_ID, Transaction_Date







-- 17. Identify the first and latest transaction date for every customer 
--	   and calculate their activity period.

SELECT 
	Customer_ID,
	MIN(Transaction_Date) AS FirstTransaction,
	MAX(Transaction_Date) AS LastTransaction,
	DATEDIFF(DAY, MIN(Transaction_Date), MAX(Transaction_Date)) AS ActiveDays
FROM Transactions_Clean
GROUP BY Customer_ID
ORDER BY ActiveDays DESC





-- 18. Find transaction types where average processing time is above the overall average processing time.

WITH TransactionTime AS
(
SELECT 
	Transaction_Type,
	CAST(AVG(Processing_Time_Seconds) AS DECIMAL(19,2)) AS ProcessTime
FROM Transactions_Clean
GROUP BY Transaction_Type
)
SELECT 
	Transaction_Type,
	ProcessTime
FROM TransactionTime
WHERE ProcessTime > 
(
	SELECT 
		AVG(Processing_Time_Seconds) 
	FROM Transactions_Clean 
)
ORDER BY ProcessTime DESC








-- 20. Create a comprehensive transaction performance summary by transaction type.

SELECT
    Transaction_Type,
    COUNT(*) AS Total_Transactions,
    COUNT(DISTINCT Customer_ID) AS Unique_Customers,
    SUM(Transaction_Amount) AS Total_Transaction_Amount,
    AVG(Transaction_Amount) AS Average_Transaction_Amount,
    SUM(Fee_Charged) AS Total_Fees,
    AVG(Processing_Time_Seconds) AS Average_Processing_Time,
    SUM(CASE WHEN Fraud_Flag = 1 THEN 1 ELSE 0 END) AS Fraud_Transactions,
    SUM(CASE WHEN AML_Flag = 1 THEN 1 ELSE 0 END) AS AML_Transactions,
    AVG(CAST(Risk_Score AS DECIMAL(10,2))) AS Average_Risk_Score
FROM dbo.Transactions_Clean
GROUP BY Transaction_Type
ORDER BY Total_Transaction_Amount DESC