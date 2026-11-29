
-- ===========================================================================
-- We will do all the data cleaning here and insert the data into clean tables

INSERT INTO dbo.Transactions_Clean
(
	Transaction_ID,
	Customer_ID,
	Transaction_Type,
	Source_Country,
	Destination_Country,
	Source_City,
	Destination_City,
	Source_Currency,
	Destination_Currency,
	Exchange_Rate,
	Transaction_Amount,
	Converted_Amount,
	Fee_Charged,
	Tax_Applied,
	Total_Deduction,
	Sharia_Compliant,
	Contract_Type,
	Transaction_Date,
	Transaction_Time,
	Processing_Time_Seconds,
	Fraud_Flag,
	AML_Flag,
	Risk_Score,
	Channel,
	Device_Type
)
SELECT 
	Transaction_ID,
	Customer_ID,
	CASE WHEN Transaction_Type = 'SWIFT' THEN 'Swift'
		 ELSE Transaction_Type
	END AS Transaction_Type,
	CASE WHEN Source_Country = 'UK' THEN 'United Kingdom'
		 WHEN Source_Country = 'USA' THEN 'United State Of America'
		 WHEN Source_Country = 'UAE' THEN 'United Arab Emirates'
		 ELSE Source_Country
	END AS Source_Country,
	CASE WHEN Destination_Country = 'UK' THEN 'United Kingdom'
		 WHEN Destination_Country = 'USA' THEN 'United States Of America'
		 WHEN Destination_Country = 'UAE' THEN 'United Arab Emirates'
		 ELSE Destination_Country
	END AS Destination_Country,
	Source_City,
	Destination_City,
	Source_Currency,
	Destination_Currency,
	Exchange_Rate,
	Transaction_Amount,
	Converted_Amount,
	Fee_Charged,
	Tax_Applied,
	ROUND(TRY_CONVERT(FLOAT, Total_Deduction), 2) AS Total_Deduction,
	Sharia_Compliant,
	Contract_Type,
	Transaction_Date,
	Transaction_Time,
	Processing_Time_Seconds,
	TRY_CONVERT(BIT, Fraud_Flag) AS Fraud_Flag,
	AML_Flag,
	Risk_Score,
	Channel,
	Device_Type
FROM Transactions_Raw

SELECT *
FROM Transactions_Clean