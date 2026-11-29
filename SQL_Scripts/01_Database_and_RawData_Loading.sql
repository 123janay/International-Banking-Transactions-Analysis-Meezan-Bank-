

-- Creating the Database

CREATE DATABASE Meezan_Intel_Transactions;
GO

USE Meezan_Intel_Transactions



-- Creating the Raw table


USE Meezan_Intel_Transactions
GO

CREATE TABLE dbo.Transactions_Raw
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
    Exchange_Rate VARCHAR(50),
    Transaction_Amount VARCHAR(50),
    Converted_Amount VARCHAR(50),
    Fee_Charged VARCHAR(50),
    Tax_Applied VARCHAR(50),
    Total_Deduction VARCHAR(50),
    Sharia_Compliant VARCHAR(50),
    Contract_Type VARCHAR(100),
    Transaction_Date VARCHAR(50),
    Transaction_Time VARCHAR(50),
    Processing_Time_Seconds VARCHAR(50),
    Fraud_Flag VARCHAR(20),
    AML_Flag VARCHAR(20),
    Risk_Score VARCHAR(20),
    Channel VARCHAR(100),
    Device_Type VARCHAR(100)
);
GO

SELECT *
FROM Transactions_Raw



-- Importing the data using bulk insert statement

-- Import CSV data

BULK INSERT dbo.Transactions_Raw
FROM 'D:\Data Analysis\Data_Warehouse_Projects\Meezan_Bank_International_Transactions\meezan_international_transactions.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    TABLOCK,
    MAXERRORS = 0
);
GO

SELECT *
FROM Transactions_Raw