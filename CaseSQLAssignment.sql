USE CaseAssignmentDB;

--Total amount spent by customeres below 40 Years Old
SELECT 
    CASE 
        WHEN c.age < 20 THEN 'Under 20 Years Old'
        WHEN c.age BETWEEN 20 AND 29 THEN '20 - 29 Years Old'
        WHEN c.age BETWEEN 30 AND 39 THEN '30 - 39 Years Old'
    END AS AgeCategory,
    SUM(t.amount_spent) AS TotalAmountSpent
FROM 
    dbo.CustomerTable c
JOIN 
    dbo.TransactionID t ON c.customer_id = t.customer_id
WHERE 
    c.age < 40 
GROUP BY 
    CASE 
        WHEN c.age < 20 THEN 'Under 20 Years Old'
        WHEN c.age BETWEEN 20 AND 29 THEN '20 - 29 Years Old'
        WHEN c.age BETWEEN 30 AND 39 THEN '30 - 39 Years Old'
    END;

--Create Index

CREATE INDEX idx_transaction_date
ON dbo.TransactionID (transaction_date);



SELECT 
    customer_id,
    SUM(amount_spent) AS TotalSales,
    COUNT(transaction_id) AS NumberOfTransactions
FROM 
    dbo.TransactionID
GROUP BY 
    customer_id;

--Identify bottlenecks
CREATE INDEX idx_customer_id ON dbo.TransactionID (customer_id);


