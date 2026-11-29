
-- =========================================================================
-- We will do data profiling now and will document the issues in all columns

-- Data Profiling for the Transaction_ID Column

SELECT 
	Transaction_ID,
	COUNT(*) AS Total_Transaction
FROM dbo.Transactions_Raw
GROUP BY Transaction_ID
HAVING COUNT(*) > 1

SELECT
    LEN(Transaction_ID) AS ID_Length,
    COUNT(*) AS Total_Records
FROM dbo.Transactions_Raw
GROUP BY LEN(Transaction_ID)
ORDER BY ID_Length








-- =========================================================================
-- Data Profiling for the Customer_ID Column

SELECT 
	Customer_ID,
	COUNT(*) AS Total_Customer
FROM Transactions_Raw
GROUP BY Customer_ID
HAVING COUNT(*) > 1

SELECT 
	COUNT(*) AS TotalCustomers,
	COUNT(Customer_ID) AS NonNullvalues,
	COUNT(DISTINCT Customer_ID) AS UniqueCustomers
FROM Transactions_Raw


SELECT 
	LEN(Customer_ID) AS IDLength,
	COUNT(*) AS TotalCustomers
FROM Transactions_Raw
GROUP BY LEN(Customer_ID)
ORDER BY IDLength DESC






-- =========================================================================
-- Data Profiling for the Transaction_Type Column

SELECT  
	DISTINCT Transaction_Type
FROM Transactions_Raw

SELECT 
	LEN(Transaction_Type) AS TransLen,
	LEN(TRIM(Transaction_Type)) AS LenAfterTrim,
	LEN(Transaction_Type) - LEN(TRIM(Transaction_Type)) AS Differenc
FROM Transactions_Raw
WHERE LEN(Transaction_Type) - LEN(TRIM(Transaction_Type)) >=1

 






-- =========================================================================
-- Data Profiling for the Transaction_Type Column

SELECT 
	DISTINCT Source_Country
FROM Transactions_Raw

SELECT 
	LEN(Source_Country),
	LEN(TRIM(Source_Country)),
	LEN(Source_Country) - LEN(TRIM(Source_Country))
FROM Transactions_Raw








-- =========================================================================
-- Data Profiling for the Destination_Country Column

SELECT DISTINCT Destination_Country
FROM Transactions_Raw







-- =========================================================================
-- Data Profiling for the Source_City and Destination_City Column

SELECT 
	DISTINCT Source_City
FROM Transactions_Raw

SELECT 
	Source_City,
	COUNT(*)
FROM Transactions_Raw
GROUP BY Source_City
ORDER BY Source_City

SELECT *
FROM Transactions_Raw
WHERE Destination_City IS NULL OR Destination_City = ''

SELECT *
FROM Transactions_Raw
WHERE Destination_City != TRIM(Destination_City)

SELECT 
	Destination_City,
	COUNT(*)
FROM Transactions_Raw
GROUP BY Destination_City
ORDER BY Destination_City


SELECT DISTINCT
    Source_Country,
    Source_City
FROM dbo.Transactions_Raw
ORDER BY Source_Country, Source_City







-- =========================================================================
-- Data Profiling for the Source_Currency and Destination_Currency Column

SELECT 
	DISTINCT Source_Currency
FROM Transactions_Raw

SELECT *
FROM Transactions_Raw

SELECT
    LEN(Source_Currency) AS Currency_Length,
    COUNT(*) AS Total_Records
FROM dbo.Transactions_Raw
GROUP BY LEN(Source_Currency)
ORDER BY Currency_Length


SELECT
    LEN(Destination_Currency) AS Currency_Length,
    COUNT(*) AS Total_Records
FROM dbo.Transactions_Raw
GROUP BY LEN(Destination_Currency)
ORDER BY Currency_Length


SELECT DISTINCT 
	Source_Country,
	Source_Currency
FROM Transactions_Raw
ORDER BY Source_Country, Source_Currency


SELECT DISTINCT 
	Destination_Country,
	Destination_Currency
FROM Transactions_Raw
ORDER BY Destination_Country, Destination_Currency







-- =========================================================================
-- Data Profiling for the Exchange_Rate Column

SELECT *
FROM dbo.Transactions_Raw
WHERE TRY_CONVERT(DECIMAL(18,6), Exchange_Rate) <= 0


SELECT
    MIN(TRY_CONVERT(DECIMAL(18,6), Exchange_Rate)) AS Minimum_Rate,
    MAX(TRY_CONVERT(DECIMAL(18,6), Exchange_Rate)) AS Maximum_Rate,
    AVG(TRY_CONVERT(DECIMAL(18,6), Exchange_Rate)) AS Average_Rate
FROM dbo.Transactions_Raw


SELECT 
	*
FROM Transactions_Raw
WHERE Exchange_Rate!= TRIM(Exchange_Rate)








-- =========================================================================
-- Data Profiling for the Transaction_Amount Column

SELECT *
FROM Transactions_Raw
WHERE Transaction_Amount IS NULL OR Transaction_Amount = ''

SELECT *
FROM Transactions_Raw
WHERE Transaction_Amount != TRIM(Transaction_Amount)

SELECT *
FROM Transactions_Raw
WHERE TRY_CONVERT(DECIMAL(18,6),Transaction_Amount) <= 0

SELECT
    Source_Currency,
    COUNT(*) AS Total_Transactions,
    MIN(TRY_CONVERT(DECIMAL(18,2), Transaction_Amount)) AS Minimum_Amount,
    MAX(TRY_CONVERT(DECIMAL(18,2), Transaction_Amount)) AS Maximum_Amount,
    AVG(TRY_CONVERT(DECIMAL(18,2), Transaction_Amount)) AS Average_Amount
FROM dbo.Transactions_Raw
GROUP BY Source_Currency
ORDER BY Source_Currency





-- =========================================================================
-- Data Profiling for the Converted_Amount Column

SELECT *
FROM Transactions_Raw
WHERE Converted_Amount IS NULL OR Converted_Amount = ''

SELECT *
FROM Transactions_Raw
WHERE Converted_Amount ! = TRIM(Converted_Amount)

SELECT 
	Converted_Amount,
	COUNT(*) AS TotalOccurence
FROM Transactions_Raw
GROUP BY Converted_Amount
ORDER BY TotalOccurence

SELECT 
	CAST(MIN(TRY_CONVERT(DECIMAL(18,6), Converted_Amount)) AS DECIMAL(10,2)) AS MinAmount,
	CAST(MAX(TRY_CONVERT(DECIMAL(18,6), Converted_Amount)) AS DECIMAL(10,2)) AS MaxAmount,
	CAST(AVG(TRY_CONVERT(DECIMAL(18,6), Converted_Amount)) AS DECIMAL(10,2)) AS AVGAmount
FROM Transactions_Raw







-- =========================================================================
-- Data Profiling for the Fee_Charged Column

SELECT *
FROM Transactions_Raw
WHERE Fee_Charged IS NULL OR Fee_Charged = ''

SELECT *
FROM Transactions_Raw
WHERE Fee_Charged != TRIM(Fee_Charged)

SELECT *
FROM Transactions_Raw
WHERE TRY_CONVERT(DECIMAL(18,6), Fee_Charged) <= 0 

SELECT
    MIN(TRY_CONVERT(DECIMAL(18,2), Fee_Charged)) AS Minimum_Fee,
    MAX(TRY_CONVERT(DECIMAL(18,2), Fee_Charged)) AS Maximum_Fee,
    AVG(TRY_CONVERT(DECIMAL(18,2), Fee_Charged)) AS Average_Fee
FROM dbo.Transactions_Raw








-- =========================================================================
-- Data Profiling for the Tax_Applied Column

SELECT *
FROM Transactions_Raw
WHERE Tax_Applied IS NULL OR Tax_Applied = ''

SELECT *
FROM Transactions_Raw
WHERE Tax_Applied != TRIM(Tax_Applied)

SELECT *
FROM Transactions_Raw
WHERE TRY_CONVERT(DECIMAL(18,6), Tax_Applied) <= 0


SELECT
    MIN(TRY_CONVERT(DECIMAL(18,2), Tax_Applied)) AS Minimum_Tax,
    MAX(TRY_CONVERT(DECIMAL(18,2), Tax_Applied)) AS Maximum_Tax,
    AVG(TRY_CONVERT(DECIMAL(18,2), Tax_Applied)) AS Average_Tax
FROM dbo.Transactions_Raw





-- =========================================================================
-- Data Profiling for the Total_Deduction Column

SELECT *
FROM Transactions_Raw
WHERE Total_Deduction IS NULL OR Total_Deduction = ''

SELECT *
FROM Transactions_Raw
WHERE Total_Deduction != TRIM(Total_Deduction)

SELECT *
FROM Transactions_Raw
WHERE TRY_CONVERT(DECIMAL(18,6),Total_Deduction) <= 0


SELECT
    MIN(TRY_CONVERT(DECIMAL(18,2), Total_Deduction)) AS Minimum_Tax,
    MAX(TRY_CONVERT(DECIMAL(18,2), Total_Deduction)) AS Maximum_Tax,
    AVG(TRY_CONVERT(DECIMAL(18,2), Total_Deduction)) AS Average_Tax
FROM dbo.Transactions_Raw

SELECT TOP 30
	Total_Deduction
FROM Transactions_Raw






-- =========================================================================
-- Data Profiling for the Sharia_Compliant Column

SELECT *
FROM Transactions_Raw
WHERE Sharia_Compliant IS NULL


SELECT *
FROM Transactions_Raw
WHERE Sharia_Compliant != TRIM(Sharia_Compliant)

SELECT 
	Sharia_Compliant,
	COUNT(*) AS Total
FROM Transactions_Raw
GROUP BY Sharia_Compliant
ORDER BY Total

SELECT 
	DISTINCT Sharia_Compliant
FROM Transactions_Raw






-- =========================================================================
-- Data Profiling for the Contract_Type Column
SELECT 
	DISTINCT Contract_Type
FROM Transactions_Raw

SELECT 
	*
FROM Transactions_Raw
WHERE Contract_Type IS NULL OR Contract_Type = ''

SELECT 
	*
FROM Transactions_Raw
WHERE Contract_Type != TRIM(Contract_Type)


SELECT 
	Contract_Type,
	COUNT(*)
FROM Transactions_Raw
GROUP BY Contract_Type





-- =========================================================================
-- Data Profiling for the Transaction_Date Column

SELECT 
	Transaction_Date
FROM Transactions_Raw
WHERE Transaction_Date IS NULL OR Transaction_Date = ''

SELECT
	DISTINCT Transaction_Date
FROM Transactions_Raw

SELECT
    MIN(TRY_CONVERT(DATE, Transaction_Date, 23)) AS Earliest_Date,
    MAX(TRY_CONVERT(DATE, Transaction_Date, 23)) AS Latest_Date
FROM dbo.Transactions_Raw






-- =========================================================================
-- Data Profiling for the Processing_Time_Seconds Column

SELECT DISTINCT Processing_Time_Seconds
FROM dbo.Transactions_Raw
ORDER BY Processing_Time_Seconds






-- =========================================================================
-- Data Profiling for the Fraud_Flag Column

SELECT DISTINCT Fraud_Flag
FROM Transactions_Raw

SELECT 
  TRY_CONVERT(BIT, Fraud_Flag)
FROM Transactions_Raw






-- =========================================================================
-- Data Profiling for the Channel Column

SELECT DISTINCT Channel
FROM Transactions_Raw

SELECT *
FROM Transactions_Raw
WHERE Channel IS NULL OR Channel = ''

