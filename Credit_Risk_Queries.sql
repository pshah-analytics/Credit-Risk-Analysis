CREATE DATABASE finance_project;
USE finance_project;

CREATE TABLE loan_default (
    LoanID VARCHAR(20),
    Age INT,
    Income INT,
    LoanAmount INT,
    CreditScore INT,
    MonthsEmployed INT,
    NumCreditLines INT,
    InterestRate DECIMAL(5,2),
    LoanTerm INT,
    DTIRatio DECIMAL(5,2),
    Education VARCHAR(50),
    EmploymentType VARCHAR(50),
    MaritalStatus VARCHAR(50),
    HasMortgage VARCHAR(5),
    HasDependents VARCHAR(5),
    LoanPurpose VARCHAR(50),
    HasCoSigner VARCHAR(5),
    Default_Flag INT
);
TRUNCATE TABLE finance_project.loan_default;
LOAD DATA LOCAL INFILE 'C:/Users/hetsh/OneDrive/Desktop/New folder/Loan_default.csv'
INTO TABLE finance_project.loan_default
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SELECT COUNT(*) FROM finance_project.loan_default;
TRUNCATE TABLE finance_project.loan_default;
LOAD DATA LOCAL INFILE 'C:/Users/hetsh/OneDrive/Desktop/New folder/Loan_default.csv'
INTO TABLE finance_project.loan_default
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
SELECT COUNT(*) FROM finance_project.loan_default;
SELECT 
    CASE 
        WHEN CreditScore < 580 THEN 'Poor (<580)'
        WHEN CreditScore BETWEEN 580 AND 669 THEN 'Fair (580-669)'
        WHEN CreditScore BETWEEN 670 AND 739 THEN 'Good (670-739)'
        WHEN CreditScore BETWEEN 740 AND 799 THEN 'Very Good (740-799)'
        ELSE 'Excellent (800+)'
    END AS Credit_Band,
    COUNT(*) AS Total_Loans,
    SUM(Default_Flag) AS Defaults,
    ROUND(SUM(Default_Flag) / COUNT(*) * 100, 2) AS Default_Rate_Pct
FROM finance_project.loan_default
GROUP BY Credit_Band
ORDER BY Default_Rate_Pct DESC;
SELECT 
    EmploymentType,
    COUNT(*) AS Total_Loans,
    ROUND(AVG(LoanAmount), 0) AS Avg_Loan_Amount,
    ROUND(SUM(Default_Flag) / COUNT(*) * 100, 2) AS Default_Rate_Pct
FROM finance_project.loan_default
GROUP BY EmploymentType
ORDER BY Default_Rate_Pct DESC;
SELECT 
    COUNT(*) AS Total_Loans,
    SUM(LoanAmount) AS Total_Portfolio_Value,
    ROUND(AVG(LoanAmount), 0) AS Avg_Loan_Amount,
    SUM(Default_Flag) AS Total_Defaults,
    ROUND(SUM(Default_Flag) / COUNT(*) * 100, 2) AS Overall_Default_Rate_Pct
FROM finance_project.loan_default;
