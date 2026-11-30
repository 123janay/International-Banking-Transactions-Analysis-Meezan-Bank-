
-- ==============================================================
-- Exploratory data analysis of all the data

-- 1. What is the total number of transactions?

SELECT 
	COUNT(*) AS TotalTransactions
FROM Transactions_Clean



-- 2. How many unique customers have made transactions?

SELECT 
	COUNT(DISTINCT Customer_ID) AS TotalUniqueCustomers
FROM Transactions_Clean




-- 3. How many different transaction types are available?

SELECT 
	Transaction_Type,
	COUNT(*) AS TotalTransactionType
FROM Transactions_Clean
GROUP BY Transaction_Type
ORDER BY TotalTransactionType




-- 4. What is the total transaction amount by source currency?

SELECT 
	Source_Currency,
	SUM(Transaction_Amount) AS TotalAmount
FROM Transactions_Clean
GROUP BY Source_Currency
ORDER BY TotalAmount




-- 5. What is the total converted amount by destination currency?

SELECT 
	Destination_Currency,
	SUM(Converted_Amount) AS TotalConvertedAmount
FROM Transactions_Clean
GROUP BY Destination_Currency
ORDER BY TotalConvertedAmount






-- 6. Which countries generate the highest number of transactions?

SELECT 
	Source_Country,
	COUNT(*) AS TotalTransaction
FROM Transactions_Clean
GROUP BY Source_Country
ORDER BY TotalTransaction DESC





-- 7. Which countries receive the highest number of transactions?

SELECT 
	Destination_Country,
	COUNT(*) AS TotalTrsanction
FROM Transactions_Clean
GROUP BY Destination_Country
ORDER BY TotalTrsanction DESC








-- 8. What is the total fee collected by the bank?

SELECT 
	SUM(Fee_Charged) AS TotalFee
FROM Transactions_Clean





-- 9. What is the total tax collected?

SELECT 
	SUM(Tax_Applied) AS TotalTax
FROM Transactions_Clean







-- 10. What is the total deduction across all transactions?

SELECT 
	SUM(Total_Deduction) AS TotalDeducation
FROM Transactions_Clean





-- 11. Which transaction type has the highest transaction amount?

SELECT TOP 1
	Transaction_Type,
	SUM(Transaction_Amount) AS TotalAmount
FROM Transactions_Clean
GROUP BY Transaction_Type
ORDER BY TotalAmount DESC





-- 12. What is the average transaction amount for each transaction type?

SELECT 
	Transaction_Type,
	SUM(Transaction_Amount) AS TotalAmount,
	COUNT(*) AS TotalTransaction
FROM Transactions_Clean
GROUP BY Transaction_Type
ORDER BY TotalAmount DESC





-- 13. Which customers have the highest total transaction amounts?

SELECT TOP 10
	Customer_ID,
	SUM(Transaction_Amount) AS TotalAmount
FROM Transactions_Clean
GROUP BY Customer_ID
ORDER BY TotalAmount DESC





-- 14. Which customers have made the most transactions?

SELECT TOP 5
	Customer_ID,
	COUNT(*) AS TotalTransaction
FROM Transactions_Clean
GROUP BY Customer_ID
ORDER BY TotalTransaction DESC





-- 15. What is the average processing time for each transaction type?

SELECT 
	Transaction_Type,
	AVG(Transaction_Time) AS AverageProcessingTime
FROM Transactions_Clean
GROUP BY Transaction_Type
ORDER BY AverageProcessingTime




-- 16. Which transaction types have the highest average fees?

SELECT 
	Transaction_Type,
	CAST(AVG(Fee_Charged) AS DECIMAL(10,2)) AS AverageFee
FROM Transactions_Clean
GROUP BY Transaction_Type
ORDER BY AverageFee





-- 17. Which source and destination currency pairs are most frequently used?

SELECT 
	Source_Currency,
	Destination_Currency,
	COUNT(*) AS TotalCount
FROM Transactions_Clean
GROUP BY Source_Currency, Destination_Currency
ORDER BY TotalCount DESC





-- 18. Which transaction channels are most commonly used?

SELECT
	Channel,
	COUNT(*) AS TotalCount
FROM Transactions_Clean
GROUP BY Channel
ORDER BY TotalCount DESC






-- 19. Which device types are used most frequently?

SELECT 
	Device_Type,
	COUNT(*) AS TotalCount
FROM Transactions_Clean
GROUP BY Device_Type
ORDER BY TotalCount DESC




-- 20. What is the average transaction amount by source country?

SELECT 
	Source_Country,
	CAST(AVG(Transaction_Amount) AS DECIMAL(10,2)) AS AverageAmount
FROM Transactions_Clean
GROUP BY Source_Country
ORDER BY AverageAmount DESC






-- 21. How many transactions have been flagged as fraudulent?

SELECT 
	COUNT(*) AS TotalTransaction
FROM Transactions_Clean
WHERE Fraud_Flag = 1





-- 22. What is the total transaction amount associated with fraudulent transactions?

SELECT 
	SUM(Transaction_Amount) AS TotalFraudlentTransaction
FROM Transactions_Clean
WHERE Fraud_Flag = 1




-- 23. Which transaction types have the highest number of fraudulent transactions?

SELECT 
	Transaction_Type,
	COUNT(*) AS TotalTransaction
FROM Transactions_Clean
WHERE Fraud_Flag = 1
GROUP BY Transaction_Type
ORDER BY TotalTransaction DESC






-- 24. How many transactions have been flagged for AML?

SELECT 
	COUNT(*) AS TotalCount
FROM Transactions_Clean
WHERE AML_Flag = 1

SELECT 
	AML_Flag,
	COUNT(*) AS TotalCount
FROM Transactions_Clean
GROUP BY AML_Flag





-- 25. Which countries have the highest number of AML-flagged transactions?

SELECT 
	Source_Country,
	COUNT(*) AS TotalTransaction
FROM Transactions_Clean
WHERE AML_Flag = 1
GROUP BY Source_Country
ORDER BY TotalTransaction DESC





-- 26. What is the average risk score for each transaction type?

SELECT 
	Transaction_Type,
	AVG(Risk_Score) AS AverageRiskScore
FROM Transactions_Clean
GROUP BY Transaction_Type
ORDER BY AverageRiskScore 





-- 27. Which transactions have the highest risk scores?

SELECT TOP 100
	Transaction_ID,
	Customer_ID,
	Transaction_Date,
	Risk_Score
FROM Transactions_Clean
ORDER BY Risk_Score DESC





-- 28. What percentage of transactions are Sharia-compliant?

SELECT 
	Sharia_Compliant,
	COUNT(*) TotalCount
FROM Transactions_Clean
GROUP BY Sharia_Compliant






-- 29. Which contract types are most commonly used?

SELECT 
	Contract_Type,
	COUNT(*) TotalContractTyp
FROM Transactions_Clean
GROUP BY Contract_Type
ORDER BY TotalContractTyp DESC





-- 30. Are fraudulent transactions associated with higher average risk scores?
-- The answer is yes
SELECT 
	Fraud_Flag,
	COUNT(*) AS TotalTransaction,
	AVG(Risk_Score) AS AverageRiskScore
FROM Transactions_Clean
GROUP BY Fraud_Flag
ORDER BY AverageRiskScore






-- 31. What is the monthly transaction trend?

SELECT 
	YEAR(Transaction_Date) AS TransactionYear,
	DATENAME(MONTH,Transaction_Date) AS TransactionMonth,
	COUNT(*) AS TotalTransaction
FROM Transactions_Clean
GROUP BY DATENAME(MONTH,Transaction_Date), YEAR(Transaction_Date) 
ORDER BY TransactionYear, TransactionMonth





-- 32. Which month generated the highest transaction amount?

SELECT
	YEAR(Transaction_Date) AS TransactionYear,
	DATENAME(MONTH, Transaction_Date) AS TransactionMonth,
	SUM(Transaction_Amount) AS TotalAmount
FROM Transactions_Clean
GROUP BY YEAR(Transaction_Date), DATENAME(MONTH, Transaction_Date)
ORDER BY TotalAmount DESC






-- 33. Rank customers according to their total transaction amounts.


SELECT 
	Customer_ID,
	SUM(Transaction_Amount) AS TotalAmount,
	RANK() OVER (ORDER BY SUM(Transaction_Amount) DESC) AS CustomerRank
FROM Transactions_Clean
GROUP BY Customer_ID






-- 34. Find the top three transaction types for each source country.
WITH TransactionTop AS
(
SELECT 
	Source_Country,
	Transaction_Type,
	COUNT(*) AS TotalTransaction,
	ROW_NUMBER() OVER (PARTITION BY Source_Country ORDER BY COUNT(*) DESC) AS Ranking
FROM Transactions_Clean
GROUP BY Source_Country, Transaction_Type
)
SELECT 
	Source_Country,
	Transaction_Type,
	TotalTransaction,
	Ranking
FROM TransactionTop
WHERE Ranking <= 3
ORDER BY Source_Country, Ranking






-- 36. Find customers who have made transactions using more than one transaction type. 

SELECT 
	Customer_ID,
	COUNT(DISTINCT Transaction_Type) AS DifferentTransMethod,
	COUNT(*) AS TotalTransaction
FROM Transactions_Clean
GROUP BY Customer_ID
HAVING COUNT(DISTINCT Transaction_Type) > 1
ORDER BY DifferentTransMethod DESC





-- 37. Find customers who have both fraudulent and non-fraudulent transactions.

SELECT 
	Customer_ID,
	COUNT(*) AS TotalTransaction,
	SUM( CASE WHEN Fraud_Flag = 1 THEN 1 ELSE 0 END) AS FraudlentTransaction,
	SUM( CASE WHEN Fraud_Flag = 0 THEN 1 ELSE 0 END) AS NonFraudlentTransaction
FROM Transactions_Clean
GROUP BY Customer_ID
HAVING 
	SUM( CASE WHEN Fraud_Flag = 1 THEN 1 ELSE 0 END) > 0
	AND
	SUM( CASE WHEN Fraud_Flag = 0 THEN 1 ELSE 0 END) > 0
ORDER BY FraudlentTransaction DESC