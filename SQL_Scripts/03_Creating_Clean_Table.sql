
-- ==================================================================
-- Creating the cleaning table where we will insert our cleaning data


USE Meezan_Intel_Transactions;
GO

CREATE TABLE dbo.Transactions_Clean
(
    Transaction_ID VARCHAR(50),
    Customer_ID VARCHAR(50),
    Transaction_Type VARCHAR(100),
    Source_Country VARCHAR(100),
    Destination_Country VARCHAR(100),
    Source_City VARCHAR(100),
    Destination_City VARCHAR(100),
    Source_Currency VARCHAR(20),
    Destination_Currency VARCHAR(20),

    Exchange_Rate DECIMAL(18,6),
    Transaction_Amount DECIMAL(18,2),
    Converted_Amount DECIMAL(18,2),
    Fee_Charged DECIMAL(18,2),
    Tax_Applied DECIMAL(18,2),
    Total_Deduction DECIMAL(18,2),

    Sharia_Compliant VARCHAR(20),
    Contract_Type VARCHAR(100),

    Transaction_Date DATE,
    Transaction_Time TIME(6),

    Processing_Time_Seconds DECIMAL(10,2),

    Fraud_Flag BIT,
    AML_Flag BIT,
    Risk_Score INT,

    Channel VARCHAR(100),
    Device_Type VARCHAR(100)
);
GO


SELECT *
FROM Transactions_Clean